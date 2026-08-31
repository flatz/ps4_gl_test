#!/bin/sh

# Set SCE_SDK or PS4_SDK to the PS4 SDK root. On Windows, the path is
# converted to a short 8.3 name so make does not see spaces or parentheses.
sanitize_sdk_path() {
    case "$1" in
        [A-Za-z]?:*)
            if command -v cygpath >/dev/null 2>&1; then
                cygpath -m -s "$1" 2>/dev/null || printf '%s\n' "$1"
            else
                printf '%s\n' "$1" | tr '\\' '/'
            fi
            ;;
        *)
            printf '%s\n' "$1"
            ;;
    esac
}

if [ -n "$SCE_SDK" ]; then
    SCE_SDK="$(sanitize_sdk_path "$SCE_SDK")"
    export SCE_SDK
fi

if [ -n "$PS4_SDK" ]; then
    PS4_SDK="$(sanitize_sdk_path "$PS4_SDK")"
    export PS4_SDK
fi

make clean && make
