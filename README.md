# k-cache-request

K0697 · 请求作用域缓存 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

请求作用域缓存，严格按 request_id 隔离条目，跨请求切换自动清空旧作用域防止跨租户串读。

## 架构与安装

根门面 [`cache_request.k`](cache_request.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_request;`：

```sh
k add kense-labs/k-cache-request --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_request.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：活跃请求号 1..2、新请求号 0..2 与键 1..2 共 24 组请求缓存隔离验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
