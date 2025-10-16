#include <bits/stdc++.h>
using namespace std;

// 示例模板：两数之和
class Solution {
public:
    vector<int> twoSum(vector<int>& nums, int target) {
        // TODO: 请在此实现算法逻辑

        return {};
    }
};

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int n;
    if (!(cin >> n)) {
        return 0;
    }

    vector<int> nums(n);
    for (int i = 0; i < n; ++i) {
        cin >> nums[i];
    }

    int target;
    cin >> target;

    Solution solution;
    vector<int> ans = solution.twoSum(nums, target);

    for (size_t i = 0; i < ans.size(); ++i) {
        if (i) {
            cout << ' ';
        }
        cout << ans[i];
    }
    cout << '\n';

    return 0;
}
