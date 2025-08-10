flunet-bit
===

[公式](https://fluentbit.io/)で提供されるパッケージおよびDockerイメージでは Raspberry Pi5(Debian 12) に
`jemalloc` の問題や `Arm64` リポジトリが存在しないなど実行不能なため、オリジナルビルドの `fluent bit` を用意する。

### 参考文献
- [公式ドキュメント](https://docs.fluentbit.io/manual)

## 実行

### ビルド
```
% docker build . -t marmotte/fluent-bit
```

### 実行引数
#### ボリューム
- 設定ファイル: `/etc/fluent-bit/fluent-bit.conf`
- ログディレクトリ(オプション): `/logs`

### 通常起動
```
% docker run -it --rm -v $(pwd)/fluent-bit.conf:/etc/fluent-bit/fluent-bit.conf -v $(pwd)/logs:/logs --network host marmotte/fluent-bit
```

### Forwardプラグイン テスト用クライアント
```
% docker run -it --rm -v $(pwd)/fluent-bit-client.conf:/etc/fluent-bit/fluent-bit.conf --network host marmotte/fluent-bit
```
