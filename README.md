# k-game-dialogue

K1533 · 对话分支 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 对话分支树选项求值器，验证选项索引范围与所需剧情条件标志位掩码，未达条件时拒绝跳转。

## 架构与安装

根门面 [`game_dialogue.k`](game_dialogue.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import game_dialogue;`：

```sh
k add kense-labs/k-game-dialogue --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](game_dialogue.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：选项索引(-1..3)与玩家剧情标志掩码(0..3)共 16 组对话分支验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
