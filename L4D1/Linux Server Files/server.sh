#!/bin/bash

DEFAULT_DIR="l4d1_server"
DEFAULT_PORT="27016"
DEFAULT_MAP="l4d_airport01_greenhouse"
DEFAULT_MODE="coop"
DEFAULT_TICK="100"
START_PARAMETERS="-console -strictportbind -noassert -game left4dead -port ${DEFAULT_PORT} -tickrate ${DEFAULT_TICK} +log on +map ${DEFAULT_MAP} +exec server +sv_lan 0 +mp_gamemode ${DEFAULT_MODE} -maxplayers 31"

# ============================================================
# screen session lookup (exact match)
# ============================================================

function check_session_name() {
    if [ -z "${DEFAULT_DIR}" ] || [[ "${DEFAULT_DIR}" =~ [[:space:]] ]]; then
        echo -e "\e[31mInvalid DEFAULT_DIR: \e[0m\e[36m'${DEFAULT_DIR}'\e[0m"
        echo -e "\e[31mIt is also used as the screen session name, so it cannot be empty or contain spaces/tabs\e[0m"
        exit 1
    fi
}

function screen_list_sessions() {
    local want_name="${1-}"
    local line pid sname sstate

    while IFS= read -r line; do
        [[ "${line}" =~ ^[[:space:]]*([0-9]+)\.([^[:space:]]+)[[:space:]]*(.*)$ ]] || continue
        pid="${BASH_REMATCH[1]}"
        sname="${BASH_REMATCH[2]}"
        sstate="${BASH_REMATCH[3]}"
        [[ "${sstate}" == *Dead* ]] && continue
        if [ -z "${want_name}" ] || [ "${sname}" = "${want_name}" ]; then
            printf '%s.%s\t%s\n' "${pid}" "${sname}" "${sstate}"
        fi
    done < <(screen -ls 2>/dev/null)
}

function screen_find_sessions() {
    screen_list_sessions "${1-}" | cut -f 1
}

function screen_line_in_list() {
    [[ $'\n'"${1}"$'\n' == *$'\n'"${2}"$'\n'* ]]
}

function screen_find_new_session() {
    local name="${1-}" known="${2-}" current
    while IFS= read -r current; do
        [ -z "${current}" ] && continue
        screen_line_in_list "${known}" "${current}" && continue
        printf '%s\n' "${current}"
        return 0
    done < <(screen_find_sessions "${name}")
    return 1
}

function screen_wait_session_gone() {
    local name="${1-}" timeout="${2-10}" i
    for ((i = 0; i < timeout * 2; i++)); do
        [ -z "$(screen_find_sessions "${name}")" ] && return 0
        sleep 0.5
    done
    [ -z "$(screen_find_sessions "${name}")" ]
}

function start_server() {
    local before_sessions new_session session i

    stop_server

    before_sessions="$(screen_find_sessions "${DEFAULT_DIR}")"
    if [ -n "${before_sessions}" ]; then
        echo -e "\e[33mDetected unclosed session(s) with the same name (excluded from this startup check):\e[0m"
        while IFS= read -r session; do
            [ -n "${session}" ] && echo -e "  \e[33m${session}\e[0m"
        done <<< "${before_sessions}"
    fi

	# cd "${DEFAULT_DIR}"
    screen -dmS "${DEFAULT_DIR}" "./srcds_run" ${START_PARAMETERS}
    sleep 1s
    screen -wipe > /dev/null 2>&1

    new_session=""
    for ((i = 0; i < 6; i++)); do
        new_session="$(screen_find_new_session "${DEFAULT_DIR}" "${before_sessions}")"
        [ -n "${new_session}" ] && break
        sleep 0.5
    done

    if [ -n "${new_session}" ]; then
        sleep 1s
        screen -wipe > /dev/null 2>&1
        screen_find_sessions "${DEFAULT_DIR}" | grep -qxF "${new_session}" || new_session=""
    fi

    if [ -z "${new_session}" ]; then
        echo -e "\e[34m${DEFAULT_DIR}\e[0m \e[31mfailed to start\e[0m"
        echo -e "\e[31mPlease check whether the related parameters are configured correctly\e[0m"
        exit 1
    else
        echo -e "\e[34m${DEFAULT_DIR}\e[0m \e[92mstarted successfully\e[0m \e[34m(session \e[0m\e[92m${new_session}\e[0m\e[34m)\e[0m"
        if [ -n "${before_sessions}" ]; then
            echo -e "\e[34mType\e[0m \e[92mscreen -r ${new_session}\e[0m \e[34mto attach to the console (duplicate leftover session exists; full qualified name required)\e[0m"
        else
            echo -e "\e[34mType\e[0m \e[92mscreen -r ${DEFAULT_DIR}\e[0m \e[34mto attach to the console\e[0m"
        fi
        echo -e "\e[34mPress\e[0m \e[92mCtrl + A + D\e[0m \e[34mto detach from the console\e[0m"
    fi
}

function stop_server() {
    local sessions session leftover

    screen -wipe > /dev/null 2>&1
    sessions="$(screen_find_sessions "${DEFAULT_DIR}")"

    if [ -z "${sessions}" ]; then
        echo -e "\e[33mNo ${DEFAULT_DIR} session found, nothing to stop\e[0m"
        return 0
    fi

    while IFS= read -r session; do
        [ -z "${session}" ] && continue
        echo -e "\e[34mStopping session\e[0m \e[92m${session}\e[0m"
        screen -S "${session}" -X quit
    done <<< "${sessions}"

    if screen_wait_session_gone "${DEFAULT_DIR}" 10; then
        screen -wipe > /dev/null 2>&1
        echo -e "\e[34m${DEFAULT_DIR}\e[0m \e[92mhas been stopped\e[0m"
        return 0
    fi

    echo -e "\e[31m${DEFAULT_DIR} session did not exit within 10 seconds\e[0m"
    leftover="$(screen_find_sessions "${DEFAULT_DIR}")"
    while IFS= read -r session; do
        [ -n "${session}" ] && echo -e "\e[33mLeftover session\e[0m \e[36m${session}\e[0m \e[33m- you can run: screen -S ${session} -X quit\e[0m"
    done <<< "${leftover}"
    return 1
}

function restart_server() {
    start_server
}

function show_help() {
    echo "Usage: $0 [options]"
    echo ""
    echo "Options:"
    echo "  -1, --start            Start the game server"
    echo "  -2, --stop             Stop the game server"
    echo "  -3, --restart          Restart the game server"
    echo "  -h, --help             Show this help message"
    echo ""
    echo "Displays an interactive menu when run without arguments"
}

function main() {
    check_session_name

    if [ "${#}" -gt 0 ]; then
        case "${1}" in
            -1|--start|1|"start_server")
                echo "Action: Starting game server"
                start_server
                ;;
            -2|--stop|2|"stop_server")
                echo "Action: Stopping game server"
                stop_server
                ;;
            -3|--restart|3|"restart"|"restart_server")
                echo "Action: Restarting game server"
                restart_server
                ;;
            -h|--help)
                show_help
                exit 0
                ;;
            *)
                echo "Unknown option: ${1}"
                echo "Use -h or --help to view help information"
                exit 1
                ;;
        esac
        if [ "${#}" -gt 1 ]; then
            echo "Note: Only the first argument '${1}' is executed; remaining arguments are ignored"
        fi
        exit 0
    else
        echo -e "\e[33mPlease enter a number and press Enter to select an action:\e[0m"
        echo -e "\e[92m1\e[0m.\e[34mStart game server\e[0m"
        echo -e "\e[92m2\e[0m.\e[34mStop game server\e[0m"
        echo -e "\e[92m3\e[0m.\e[34mRestart game server\e[0m"
        echo -e "\e[92m0\e[0m.\e[34mExit\e[0m"
        read -p "Your choice: " res
        case "${res}" in
            1)
                start_server
                ;;
            2)
                stop_server
                ;;
            3)
                restart_server
                ;;
            0)
                exit 0
                ;;
            *)
                echo "Unknown option: ${res}"
                exit 1
                ;;
        esac
    fi
}

main "$@"