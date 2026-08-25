#!/usr/bin/env bash
# happybday - Linux System Birthday Celebration
# Shows animated ASCII cake on system installation anniversary

happybday_check() {
    local install_full
    install_full=$(stat -c %y / 2>/dev/null | cut -d' ' -f1)
    
    if [[ -z "$install_full" || "$install_full" == "-" ]]; then
        install_full=$(stat -c %y /etc/machine-id 2>/dev/null | cut -d' ' -f1)
    fi
    
    if [[ -z "$install_full" || "$install_full" == "-" ]]; then
        install_full=$(stat -c %y /lost+found 2>/dev/null | cut -d' ' -f1)
    fi
    
    [[ -z "$install_full" ]] && return 1
    
    local install_date="${install_full#*-}"
    local install_year="${install_full%%-*}"
    local today=$(date +%m-%d)
    local current_year=$(date +%Y)
    local age=$((current_year - install_year))
    
    if [[ "$install_date" == "$today" && "$age" -ge 1 ]]; then
        happybday_show_cake "$age"
    fi
}

happybday_show_cake() {
    local age=$1
    local frames=14
    local delay=0.18
    
    local R=$'\e[0m'
    local Y=$'\e[1;33m'       # Yellow
    local O=$'\e[0;33m'       # Orange  
    local M=$'\e[1;35m'       # Magenta/Pink
    local W=$'\e[1;37m'       # White
    local C=$'\e[1;36m'       # Cyan
    local G=$'\e[1;32m'       # Green
    
    printf '\e[?25l'
    trap 'printf "\e[?25h"; return' INT TERM
    
    local year_word="years"
    [[ "$age" -eq 1 ]] && year_word="year"

    # Print cake body once (static part)
    echo ""
    printf "        ${O}(${R}   ${Y}(${R}   ${O}(${R}   ${Y}(${R}   ${O}(${R}\n"  # placeholder flames line
    echo "        ${W}|   |   |   |   |${R}"
    echo "    ${M}.~~~~~~~~~~~~~~~~~~~~~~~~~.${R}"
    echo "    ${M}|${C} * * * * * * * * * * * ${M}|${R}"
    echo "    ${M}|${R}                         ${M}|${R}"
    echo "    ${M}|${W}     HAPPY BIRTHDAY!     ${M}|${R}"
    echo "    ${M}|${W}       Linux System      ${M}|${R}"
    echo "    ${M}|${R}                         ${M}|${R}"
    printf "    ${M}|${G}    %2d ${year_word} old today!  ${M}|${R}\n" "$age"
    echo "    ${M}|${C} * * * * * * * * * * * ${M}|${R}"
    echo "    ${M}\`~~~~~~~~~~~~~~~~~~~~~~~~~'${R}"
    echo ""

    # Now animate only the flames
    for ((i=1; i<=frames; i++)); do
        # Move cursor to flames line (12 lines up from current position)
        printf '\e[12A'
        
        # Flame animation
        if (( i % 2 == 0 )); then
            f1=")" f2="(" f3=")" f4="(" f5=")"
        else
            f1="(" f2=")" f3="(" f4=")" f5="("
        fi
        
        # Flame colors alternate
        if (( i % 3 == 0 )); then
            printf "        ${Y}${f1}${R}   ${O}${f2}${R}   ${Y}${f3}${R}   ${O}${f4}${R}   ${Y}${f5}${R}\n"
        else
            printf "        ${O}${f1}${R}   ${Y}${f2}${R}   ${O}${f3}${R}   ${Y}${f4}${R}   ${O}${f5}${R}\n"
        fi
        
        # Move cursor back down to bottom
        printf '\e[11B'
        
        sleep "$delay"
    done
    
    printf '\e[?25h'
    trap - INT TERM
}

happybday_check
