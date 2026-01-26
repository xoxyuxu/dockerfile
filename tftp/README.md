# tftp

## 目的

tftpd-hpaを使って、tftpd server機能を提供する。

## ストレージ
ホストの `/src/tftp` をbind mountしてファイルを公開する。


## WSL環境

`%USERPROFILE%\.wslconfig` を編集して、ネットワーク設定をミラーモードにする。

```plain
[wsl2]
networkingMode=mirrored
```

windowsのイーサネットデバイスの詳細設定から、
IPv4に適当なIPアドレスを付与しておく。

ターゲットデバイスから、該当IPに対するリクエストを、コンテナが受け付ける。
アドレスを減らす場合は、CMDを上書きして listen IP を固定するとよい。


