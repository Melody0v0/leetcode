#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

problem_id=$(python3 -c "import json; print(json.load(open('config.json'))['problem_id'])")
timeout_seconds=$(python3 -c "import json; print(json.load(open('config.json')).get('timeout', 5))")

echo -e "${BLUE}=== 力扣题目运行器 ===${NC}"
echo -e "题目ID: ${YELLOW}$problem_id${NC}"
echo "----------------------------------------"

echo -e "${BLUE}编译中...${NC}"
if make build > /dev/null 2>&1; then
    echo -e "${GREEN}编译成功${NC}"
else
    echo -e "${RED}编译失败${NC}"
    make build
    exit 1
fi

echo "----------------------------------------"

echo -e "${BLUE}运行并对拍...${NC}"
if timeout ${timeout_seconds}s ./solution < input.txt > actual.txt; then
    if diff -u expected.txt actual.txt; then
        echo -e "${GREEN}对拍通过${NC}"
        exit 0
    else
        code=$?
        echo -e "${RED}对拍失败 (diff 退出码: $code)${NC}"
        exit $code
    fi
else
    exit_code=$?
    if [ $exit_code -eq 124 ]; then
        echo -e "${RED}测试超时 (>${timeout_seconds}s)${NC}"
    else
        echo -e "${RED}程序退出码: $exit_code${NC}"
    fi
    exit $exit_code
fi
