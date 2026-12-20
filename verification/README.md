# 有限域契约验证

- 实现提交 `3f340e31d7dca4d314cfd47953bf81c24734209b`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K PBD 布料质点距离约束求解器，按逆质量权重分配两侧质点位移修正，固定锚点(w=0)绝不位移。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 4 个，为假的有 4 个。
- 输入边界为两侧逆质量权重(0/1)、拉伸距离与刚度共 24 组布料约束验证。
- 契约文件 SHA-256 为 `256897df5d7ee024a7a19ba09e1a26beee13481de780245335a8b00d5be9fe47`。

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

在临时副本把 `    let d0 = (delta * req.inv_m0) / wsum;` 改为 `    let d0 = delta / 2;` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
