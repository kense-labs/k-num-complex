# 有限域契约验证

- 实现提交 `d8084e6e73476cea396d4351d1ddede869267300`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为f32 复数乘法、共轭与模长。用 f64 中间乘积并恢复加法残差，精确模式拒绝精度损失，普通模式允许转换舍入。拒绝非有限输入和超 f32 有限范围结果，失败保留目标。未证明任意平台的融合浮点优化或普通模式全域正确舍入。
- [独立判据及枚举](model.k) 生成 633 个观察值，期望为真的有 625 个，为假的有 8 个。
- 输入边界为四个分量分别选五个整数，采用三次整数乘法恒等式为独立判据。另检查实部或虚部含无穷、非数、极大值及最小正次正规值。端到端另测中点舍入、精确模式和共轭乘积。
- 契约文件 SHA-256 为 `dfe85a7122966873af26238d0c11b21861022be9fadb78fe6b5cf0a13f9a927b`。

## 结果

```text
states: 1265 generated, 633 distinct, 0 left on queue, depth 2
actions (times enabled): Done=632 Evaluate=632
VERDICT: PASS
states: 1267 generated, 634 distinct, 0 left on queue, depth 2
actions (times enabled): Done=633 Evaluate=633
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `combine(x * u, -y * v)` 改为 `combine(x * u, y * v)` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
