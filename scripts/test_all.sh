#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

ROOT_DIR="$(dirname "$0")/.."
PROBLEM_DIR="$ROOT_DIR/problems"

if [ ! -d "$PROBLEM_DIR" ]; then
    echo -e "${YELLOW}没有找到题目目录: $PROBLEM_DIR${NC}"
    exit 0
fi

overall=0
passed=0

for dir in "$PROBLEM_DIR"/*; do
    [ -d "$dir" ] || continue
    ((overall++))
    echo "========================================"
    echo -e "${BLUE}题目: $(basename "$dir")${NC}"
    (cd "$dir" && ./run.sh)
    if [ $? -eq 0 ]; then
        ((passed++))
    fi
done

echo "========================================"
echo -e "${BLUE}测试完成: ${passed}/${overall}${NC}"

if [ "$overall" -gt 0 ] && [ "$passed" -ne "$overall" ]; then
    exit 1
fi

