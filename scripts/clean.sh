#!/bin/bash

BLUE='\033[0;34m'
NC='\033[0m'

ROOT_DIR="$(dirname "$0")/.."

echo -e "${BLUE}清理所有题目生成文件...${NC}"

find "$ROOT_DIR/problems" -maxdepth 2 -type f \( -name "solution" -o -name "solution_debug" -o -name "actual.txt" \) -print -delete 2>/dev/null

