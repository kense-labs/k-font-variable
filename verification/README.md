# 有限域契约验证

- 实现提交 `652c02b09d8b7544de511340247f82c42d19ca89`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为可变字体设计轴（wght/wdth）归一化插值器，按 fvar 轴上下界将字重与字宽映射到 [-1000, 1000] 归一化坐标。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 12 个，为假的有 12 个。
- 输入边界为字重值、字宽值与轴范围边界组合共 48 组可变轴归一化验证。
- 契约文件 SHA-256 为 `b4c1ea7656dbe30303b2153ed660bb5b9a5086710242c109e269d21f311d1915`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if wght < 100 || wght > 900 || wdth < 50 || wdth > 200 {` 改为 `    if wght < 0 || wght > 900 || wdth < 50 || wdth > 200 {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
