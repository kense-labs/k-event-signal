# 有限域契约验证

- 实现提交 `43ba7f8ef5de4156f1d4dbf615dbd4e94d21fbc4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为信号描述符（signalfd）模型，仅读取订阅掩码内且处于待决位图的最低位信号并清除对应待决位。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 37 个，为假的有 27 个。
- 输入边界为订阅掩码 0..7 与待决位图 0..7 组合共 48 组信号读取与清除校验。
- 契约文件 SHA-256 为 `23096884fc4a3bfecd3516751d0481eddf6f3fb861d6eb5a4f9ce4be5b5a9de2`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let deliverable = s.mask & s.pending;` 改为 `    let deliverable = s.pending;` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
