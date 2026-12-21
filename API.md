# 合并写入接口草案

建议导入名为 `io_writer`。以下为讨论用伪签名，未承诺 K ABI。

```text
append_byte(w, b) -> bool
append_bytes(w, src) -> bool
flush_all(w, dst) -> i64
flush_partial(w, dst) -> i64
buffered(w) -> i64
available(w) -> i64
is_empty(w) -> bool
clear(w)
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 流分片，首个夹具使用「为合并写入构造最小有效流分片，调用 flush_all。对照组覆盖空分片、逐字节分片与整段输入」 |
| 成功 | 返回已消费长度与剩余字节，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。容量不足时不覆盖未消费字节 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
