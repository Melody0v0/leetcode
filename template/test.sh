#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

PROBLEM_ID=$(python3 -c "import json; print(json.load(open('config.json'))['problem_id'])")

show_help() {
    echo "用法: $0 [选项]"
    echo ""
    echo "选项:"
    echo "  run          编译并对拍 (默认)"
    echo "  debug        调试模式"
    echo "  profile      性能分析"
    echo "  valgrind     内存检查"
    echo "  clean        清理文件"
    echo "  -h, --help   显示帮助"
}

run_tests() {
    echo -e "${BLUE}=== 运行并对拍: $PROBLEM_ID ===${NC}"
    make run
}

debug_mode() {
    echo -e "${YELLOW}=== 调试模式: $PROBLEM_ID ===${NC}"
    make debug
    echo -e "${YELLOW}提示: 使用 'gdb ./solution_debug < input.txt' 进行调试${NC}"
}

profile_mode() {
    echo -e "${BLUE}=== 性能分析: $PROBLEM_ID ===${NC}"
    make profile
}

valgrind_check() {
    echo -e "${BLUE}=== 内存检查: $PROBLEM_ID ===${NC}"
    make build
    valgrind --leak-check=full --show-leak-kinds=all ./solution < input.txt > /dev/null
}

clean_files() {
    echo -e "${YELLOW}=== 清理文件: $PROBLEM_ID ===${NC}"
    make clean
}

case "${1:-run}" in
    run)
        run_tests
        ;;
    debug)
        debug_mode
        ;;
    profile)
        profile_mode
        ;;
    valgrind)
        valgrind_check
        ;;
    clean)
        clean_files
        ;;
    -h|--help)
        show_help
        ;;
    *)
        echo -e "${RED}未知选项: $1${NC}"
        show_help
        exit 1
        ;;
esac

