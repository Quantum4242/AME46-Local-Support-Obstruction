# AME46-Local-Support-Obstruction

**AME(4,6) 中一种候选支撑结构的精确投影权重排除证书**

> **范围声明：** 本项目不证明全局下界 `s_min >= 44`。它只排除一个明确列出的十二点残余支撑模式，以及该模式下满足指定三十个 classical officers 投影条件的配置。本文不声称完成了所有四十二项支撑结构的分类。

## 核心结果

考虑

```text
S_B = {
  0000, 0001, 0110, 0111, 1020, 1021,
  1210, 1211, 2120, 2121, 2200, 2201
}
```

对六组坐标对 `ij`，记 `R_ij` 为 `S_B` 在该坐标对上的投影，`A_ij = {0,...,5}² \\ R_ij`。每组 `R_ij` 都有6个元素，每组 `A_ij` 都有30个元素。

项目在其中五组坐标对上构造整数权重，其总和 `W(x)` 对所有六组投影均避开相应 `R_ij` 的四元组非负；但将各组权重在所有可用二坐标标签上求和，结果恰为

\[
\sum_{ij}\sum_{u\in A_{ij}}w_{ij}(u)=-3.
\]

因此，不存在三十个四元组，使得它们在六组坐标对上的投影分别双射到对应的可用集合。

在 AME(4,6) 场景中，模长为 `1/6` 的系数会耗尽三种酉重排矩阵中对应行和列的范数。因此，如果十二个剩余支撑点恰好为 `S_B`，并且存在三十个 classical officers，那么它们的六组二坐标投影必须构成上述六个双射。定理排除的正是这一**特定配置**。

## 精确复核结果

| 项目 | 结果 |
|---|---:|
| 残余支撑点数 | 12 |
| 六组禁用投影集合大小 | 各为6 |
| 六组可用投影集合大小 | 各为30 |
| 可容许四元组数量 | 606 |
| `W=0` 的可容许四元组 | 486 |
| `W=1` 的可容许四元组 | 120 |
| 非零整数权重项 | 27 |
| 六组可用投影权重总和 | `-3` |

Python 复核只使用标准库和整数运算，不涉及浮点数。Lean 源码已包含，但尚需 GitHub Actions 实际编译成功后才能称为“Lean 形式化验证通过”。

## 运行 Python 精确证书

要求 Python 3.10 或更新版本，无第三方依赖：

```bash
python scripts/verify_certificate.py
```

脚本会重新计算全部投影、枚举全部 `6^4` 个四元组、检查权重分布和总权重，并生成 `results/certificate.json`。

## 运行 Lean 形式化

使用 Lean 4.36.0 和 Mathlib v4.36.0：

```bash
cd formalization
lake update
lake exe cache get
lake build
```

核心文件：`formalization/AME46/TypeB.lean`。它形式化定义支撑模式、六组投影、整数权重、有限非负性证书、总权重 `-3`，并证明不存在满足六组投影双射条件的三十元组系统。

源码末尾包含关键定理的 `#print axioms` 检查。**Lean 形式化验证已通过**：使用 Lean 4.36.0 和 Mathlib v4.36.0，GitHub Actions 的 [Lean 构建与公理审计](https://github.com/Quantum4242/AME46-Local-Support-Obstruction/actions/runs/46867499040) 成功。Lake 报告 18,254 个构建任务全部成功；axiom-audit 审计了 `AME46` 下的 123 个声明，全部依赖均属于允许列表 `propext, Classical.choice, Quot.sound`。有限证书使用 `decide +kernel`，不使用 `native_decide`，审计未发现未获允许的公理。Python 整数证书的 [CI 复核也已通过](https://github.com/Quantum4242/AME46-Local-Support-Obstruction/actions/runs/46867499133)。

## 论文

- 英文：`paper/main-en.tex`、`paper/main-en.pdf`
- 中文：`paper/main-zh.tex`、`paper/main-zh.pdf`

两份论文均保留可编辑 LaTeX 公式，署名字段为空。

## 结果范围

本文没有证明 `t=30` 分支中任意十二点残余支撑都与 `S_B` 等价，也没有排除其他残余结构。因此它没有改进全局已知区间

\[
38\leq s_{\min}\leq60.
\]

此前 Type-A 错误证书和未完成的全局分类均未作为成果纳入本发布包。

## 参考文献

1. D. Goyeneche 等，*Absolutely maximally entangled states, combinatorial designs, and multiunitary matrices*, Phys. Rev. A **92** (2015), 032316。
2. P. Pandya，*Euler's thirty-six officers need not all be entangled: real AME(4,6), families and classification*, arXiv:2610.16673v2 (2026)。
3. S. A. Rather 等，*Thirty-six entangled officers of Euler: quantum solution to a classically impossible problem*, Phys. Rev. Lett. **128** (2022), 080507。

## 许可

- Python、Lean 和工作流代码：MIT，见 `LICENSE-CODE`。
- 论文文本：CC BY 4.0，见 `LICENSE-PAPER`。
