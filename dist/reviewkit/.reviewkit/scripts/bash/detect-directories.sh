#!/bin/bash
# detect-directories.sh
# Detects major directories for convention extraction
# Usage: ./detect-directories.sh [root_path]

set -e

ROOT_PATH="${1:-.}"
MIN_FILES=10

# Known major directory names
MAJOR_DIRS="src lib app components utils services api models views controllers hooks stores reducers actions types interfaces schemas helpers common shared modules features pages layouts assets styles"

# Known exclusion patterns
EXCLUDE_DIRS="node_modules vendor .git dist build out coverage .next .nuxt .cache __pycache__ .pytest_cache .mypy_cache target bin obj .gradle .idea .vscode"

# Function to count files in a directory
count_files() {
    local dir="$1"
    find "$dir" -maxdepth 3 -type f \( -name "*.js" -o -name "*.ts" -o -name "*.jsx" -o -name "*.tsx" -o -name "*.py" -o -name "*.java" -o -name "*.go" -o -name "*.rs" -o -name "*.rb" -o -name "*.php" -o -name "*.swift" -o -name "*.kt" -o -name "*.scala" -o -name "*.cs" \) 2>/dev/null | wc -l | tr -d ' '
}

# Function to check if directory should be excluded
is_excluded() {
    local dirname="$1"
    for exclude in $EXCLUDE_DIRS; do
        if [ "$dirname" = "$exclude" ]; then
            return 0
        fi
    done
    return 1
}

# Function to check if directory is a known major directory
is_major() {
    local dirname="$1"
    for major in $MAJOR_DIRS; do
        if [ "$dirname" = "$major" ]; then
            return 0
        fi
    done
    return 1
}

# Main detection logic
detect_major_directories() {
    local result=()

    # Scan root-level directories
    for dir in "$ROOT_PATH"/*/; do
        [ -d "$dir" ] || continue

        dirname=$(basename "$dir")

        # Skip excluded directories
        if is_excluded "$dirname"; then
            continue
        fi

        # Check if it's a known major directory name
        if is_major "$dirname"; then
            result+=("$dirname")
            continue
        fi

        # Check file count threshold
        file_count=$(count_files "$dir")
        if [ "$file_count" -ge "$MIN_FILES" ]; then
            result+=("$dirname")
        fi
    done

    # Also check common nested paths
    for nested in "src/components" "src/utils" "src/services" "src/hooks" "src/api" "src/models" "src/views" "src/controllers" "lib/components" "app/components"; do
        if [ -d "$ROOT_PATH/$nested" ]; then
            file_count=$(count_files "$ROOT_PATH/$nested")
            if [ "$file_count" -ge "$MIN_FILES" ]; then
                result+=("$nested")
            fi
        fi
    done

    # Output unique directories
    printf '%s\n' "${result[@]}" | sort -u
}

# Run detection
detect_major_directories
