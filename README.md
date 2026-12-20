# k-audio-convert

K1553 · 采样位宽转换 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 音频采样位宽转换器(u8 <-> s16)，执行无损零点居中映射与饱和限幅并拒绝非法输入样本域。

## 架构与安装

根门面 [`audio_convert.k`](audio_convert.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import audio_convert;`：

```sh
k add kense-labs/k-audio-convert --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](audio_convert.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：转换方向(0=u8->s16, 1=s16->u8, 2=非法)与采样边界值共 24 组位宽转换验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
