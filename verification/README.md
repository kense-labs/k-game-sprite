# 有限域契约验证

- 实现提交 `5b037c5f3ab5d3c8c71d70367a2cdf38f2b39e8c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 精灵批绘合批器，将精灵列表按纹理与每批上限拆分绘制批次并计算精确四边形顶点与三角形索引数。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 3 个，为假的有 5 个。
- 输入边界为精灵数(0..20)与单批上限(0/4/8)共 24 组精灵批绘验证。
- 契约文件 SHA-256 为 `3a6f890bda576966b37b46176f7affd92f6b29f8eb4ac921ab743cf5f3aea363`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let batches = (req.sprite_count + req.max_per_batch - 1) / req.max_per_batch;` 改为 `    let batches = req.sprite_count / req.max_per_batch;` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
