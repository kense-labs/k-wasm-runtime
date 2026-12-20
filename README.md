# k-wasm-runtime

K1043 · 嵌入式执行引擎 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

嵌入式 WASM 执行引擎实例化器，检查导入满足度、线性内存页上限与初始燃料预算。

## 架构与安装

根门面 [`wasm_runtime.k`](wasm_runtime.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import wasm_runtime;`：

```sh
k add kense-labs/k-wasm-runtime --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](wasm_runtime.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：需求导入数、提供导入数、内存页数与预算上限共 48 组实例化验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
