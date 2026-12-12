# k-num-complex

K0165 · 复数运算 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

f32 复数乘法、共轭与模长。用 f64 中间乘积并恢复加法残差，精确模式拒绝精度损失，普通模式允许转换舍入。拒绝非有限输入和超 f32 有限范围结果，失败保留目标。未证明任意平台的融合浮点优化或普通模式全域正确舍入。

## 使用与验证

在消费项目运行 `k add kense-labs/k-num-complex` 和 `k lock`，然后在源码中使用 `import num_complex;`。

[实现](num_complex.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

四个分量分别选五个整数，采用三次整数乘法恒等式为独立判据。另检查实部或虚部含无穷、非数、极大值及最小正次正规值。端到端另测中点舍入、精确模式和共轭乘积。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
