# 有限域契约验证

- 实现提交 `3a2ec73742b219826e147c876398cfbf0f4a8f52`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为源码验证锚点校验器，检查目标锚点片段在源码中是否精确出现一次且位于期望行范围内，防止多匹配或漂移。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 3 个，为假的有 13 个。
- 输入边界为锚点出现次数（0/1/2）、行号上下界与空片段共 24 组锚点验证。
- 契约文件 SHA-256 为 `eac2e731aa4a02dded4da47880874bcb8504325bb80d6a8de5c659ee52407e3b`。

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

在临时副本把 `    if count != 1 {` 改为 `    if count == 0 {` 后，第 13 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
