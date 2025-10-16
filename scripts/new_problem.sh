#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

show_help() {
    echo "用法: $0 <problem_id> <problem_name> [function_name]"
    echo ""
    echo "参数:"
    echo "  problem_id     题目ID (如: 0001, 0042)"
    echo "  problem_name   题目名称 (如: two-sum, trapping-rain-water)"
    echo "  function_name  函数名 (可选，默认根据题目名生成)"
    echo ""
    echo "示例:"
    echo "  $0 0001 two-sum twoSum"
    echo "  $0 0042 trapping-rain-water"
}

camel_case() {
    local input="$1"
    IFS='-' read -ra parts <<< "$input"
    local result=""
    for word in "${parts[@]}"; do
        first=${word:0:1}
        rest=${word:1}
        result+="${first^^}${rest}"
    done
    result="${result:0:1,,}${result:1}"
    if [ -z "$result" ]; then
        echo "twoSum"
    else
        echo "$result"
    fi
}

replace_placeholders() {
    local file="$1"
    local problem_id="$2"
    local problem_name="$3"
    local function_name="$4"

    sed -i "s/PROBLEM_ID/$problem_id/g" "$file"
    sed -i "s/PROBLEM_NAME/$problem_name/g" "$file"
    sed -i "s/FUNCTION_NAME/$function_name/g" "$file"
}

create_problem() {
    if [ $# -lt 2 ]; then
        show_help
        exit 1
    fi

    local problem_id="$1"
    local problem_name="$2"
    local function_name="${3:-$(camel_case "$problem_name")}" 

    local template_dir="$(dirname "$0")/../template"
    local problem_dir="$(dirname "$0")/../problems/${problem_id}_${problem_name}"

    if [ -d "$problem_dir" ]; then
        echo -e "${RED}错误: 题目目录已存在: $problem_dir${NC}"
        exit 1
    fi

    echo -e "${BLUE}创建新题目环境...${NC}"
    echo "题目ID: $problem_id"
    echo "题目名称: $problem_name"
    echo "函数名: $function_name"
    echo "目录: $problem_dir"
    echo ""

    mkdir -p "$problem_dir"
    cp -r "$template_dir"/* "$problem_dir/"

    chmod +x "$problem_dir/run.sh"
    chmod +x "$problem_dir/test.sh"

    for file in "$problem_dir"/*; do
        if [ -f "$file" ]; then
            replace_placeholders "$file" "$problem_id" "$problem_name" "$function_name"
        fi
    done

    echo -e "${GREEN}题目环境创建完成!${NC}"
    echo ""
    echo "接下来的步骤:"
    echo "1. cd $problem_dir"
    echo "2. 编辑 solution.cpp 实现解题逻辑（读取 stdin，输出 stdout）"
    echo "3. 编辑 input.txt 与 expected.txt"
    echo "4. 运行 ./run.sh 进行对拍"
    echo ""
    echo -e "${YELLOW}提示: 如需调整编译或超时参数，请编辑 config.json${NC}"
}

case "$1" in
    -h|--help)
        show_help
        ;;
    *)
        create_problem "$@"
        ;;
esac

