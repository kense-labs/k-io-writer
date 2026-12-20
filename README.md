# k-io-writer

K0003 · 合并写入 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

合并小块写入并在目标空间足够时一次刷新；短目标不消费缓冲。

## 架构与安装

公开接口与实现位于 [`io_writer.k`](io_writer.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import io_writer;`：

```sh
k add kense-labs/k-io-writer --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](io_writer.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0..9 字节缓冲与 0..9 字节目标容量的交叉积。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
