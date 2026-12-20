# k-font-variable

K1291 · 可变字体轴 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

可变字体设计轴（wght/wdth）归一化插值器，按 fvar 轴上下界将字重与字宽映射到 [-1000, 1000] 归一化坐标。

## 架构与安装

根门面 [`font_variable.k`](font_variable.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import font_variable;`：

```sh
k add kense-labs/k-font-variable --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](font_variable.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：字重值、字宽值与轴范围边界组合共 48 组可变轴归一化验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
