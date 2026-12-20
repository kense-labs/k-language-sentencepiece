# k-language-sentencepiece

K1744 · 子词模型 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SentencePiece 风格空白标记与定宽 UTF-8 安全子词切分器，保留全部原文偏移且不切断多字节 UTF-8 字符。

## 架构与安装

根门面 [`language_sentencepiece.k`](language_sentencepiece.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import language_sentencepiece;`：

```sh
k add kense-labs/k-language-sentencepiece --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](language_sentencepiece.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：最大片字节数、中英混合与空串输入共 24 组状态，验证覆盖总字节数严格守恒。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
