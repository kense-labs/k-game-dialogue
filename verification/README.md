# 有限域契约验证

- 实现提交 `93e49057745c61c0ce8609232efedc88c1ae49aa`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 对话分支树选项求值器，验证选项索引范围与所需剧情条件标志位掩码，未达条件时拒绝跳转。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 7 个，为假的有 9 个。
- 输入边界为选项索引(-1..3)与玩家剧情标志掩码(0..3)共 16 组对话分支验证。
- 契约文件 SHA-256 为 `89b3e3d1c9558c5ac831a27ba05f0d4cdabd28bf73f31fd9bebac0141bb3521f`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if (req.player_flags & need_mask) != need_mask {` 改为 `    if false {` 后，第 4 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
