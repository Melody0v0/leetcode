PROBLEM_ID := $(shell python3 -c "import json; print(json.load(open('config.json'))['problem_id'])")
CXX := g++
CXXFLAGS := $(shell python3 -c "import json; print(' '.join(json.load(open('config.json'))['compile_flags']))")
TARGET := solution
SOURCE := solution.cpp

all: run

build:
	@echo "编译题目: $(PROBLEM_ID)"
	$(CXX) $(CXXFLAGS) $(SOURCE) -o $(TARGET)
	@echo "编译完成"

run: build
	@echo "运行并对拍..."
	@./$(TARGET) < input.txt > actual.txt || { code=$$?; echo "可执行程序返回码: $$code"; exit $$code; }
	@diff -u expected.txt actual.txt && echo "对拍通过" || { code=$$?; echo "对拍失败 (diff 退出码: $$code)"; exit $$code; }

debug:
	@echo "编译调试版本: $(PROBLEM_ID)"
	$(CXX) -std=c++17 -g -O0 -DDEBUG $(SOURCE) -o $(TARGET)_debug
	@echo "调试版本编译完成"

clean:
	rm -f $(TARGET) $(TARGET)_debug actual.txt
	@echo "清理完成"

profile: build
	@echo "运行性能分析..."
	time ./$(TARGET) < input.txt > /dev/null

.PHONY: all build run debug clean profile

