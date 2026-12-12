# 请求作用域缓存接口草案

建议导入名为 `cache_request`。以下为讨论用伪签名，未承诺 K ABI。

```text
cache_request(input, options) -> Result
request_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 键及带时间戳访问序列，首个夹具使用「为请求作用域缓存构造最小有效键及带时间戳访问序列，调用 cache_request。对照组覆盖固定容量下重复访问三个键」 |
| 成功 | 返回缓存命中与淘汰结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。容量耗尽不得无界增长 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
