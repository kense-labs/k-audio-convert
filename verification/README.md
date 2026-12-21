# 有限域契约验证

- 实现提交 `73d25723f5c92fa826ebd9c1a8b950cf4f224268`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 音频采样位宽转换器(u8 <-> s16)，执行无损零点居中映射与饱和限幅并拒绝非法输入样本域。
- [独立判据及枚举](model.k) 生成 9 个观察值，期望为真的有 5 个，为假的有 4 个。
- 输入边界为转换方向(0=u8->s16, 1=s16->u8, 2=非法)与采样边界值共 24 组位宽转换验证。
- 契约文件 SHA-256 为 `ba77d942878c2288258ee3d8b22637ad0c93c1900b63e0c627bcd4ac38652390`。

## 结果

```text
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.mode == 0 {` 改为 `    if req.mode == 9 {` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
