# k-io-writer

K 语言的合并写入库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

合并小块写入并在目标空间足够时一次刷新；短目标不消费缓冲。

## 使用

```k
import io_writer from "kense-labs/k-io-writer@main";
```

[实际接口](io_writer.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0..9 字节缓冲与 0..9 字节目标容量的交叉积。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
