#!/usr/bin/env sh

# Synopsis:
# Copy a new version of test-util.ss over every copy in the test fixtures.

# Example:
# ./bin/deploy-test-util.sh ../scheme/exercises/shared/test-util.ss

die() {
    echo "${1:-internal error}" >&2
    exit 1
}

if [ -z "$1" ]; then
    die "Missing path to new test-util.ss file!"
elif [ -f "$1" ]; then
    new="$1"
else
    die "'${1}' is not a file!"
fi

find tests -depth -name "test-util.ss" | while read -r old; do
    cp "$new" "$old"
done
