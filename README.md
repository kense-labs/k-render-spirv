# k-render-spirv

K1468 · 着色中间码反射 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K SPIR-V 二进制词流反射解析器，校验 0x07230203 魔数、ID 上界、schema==0 并遍历指令流统计 OpEntryPoint 与 OpVariable。

## 架构与安装

根门面 [`render_spirv.k`](render_spirv.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import render_spirv;`：

```sh
k add kense-labs/k-render-spirv --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](render_spirv.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数、schema、bound 与指令词长完整度共 24 组 SPIR-V 反射验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
