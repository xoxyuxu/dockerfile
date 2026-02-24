

## Windows版Ollamaアプリについて

### Windows版アプリを使う

理由は以下の通りです:

**Windows版Ollamaアプリの利点:**

- **自動起動**: Windowsサービスとして動作し、バックグラウンドで常時実行
- **管理が簡単**: GUIで状態確認、モデル管理が可能
- **パフォーマンス**: ネイティブWindows向けに最適化
- **トレイアイコン**: タスクトレイから簡単に制御可能
- **アップデートが容易**: インストーラーで簡単に更新

**WSL/Docker版との比較:**

- WSL経由だとオーバーヘッドが発生する可能性
- GPUアクセスがWindows版の方が直接的
- ネットワーク設定が複雑化しない


### 構成: Windows版Ollama + Continue

```
1. Windows版Ollamaアプリをインストール
   └─ モデルは自動的に C:\Users\<ユーザー名>\.ollama に保存

2. VSCodeのContinue拡張機能から接続
   └─ http://localhost:11434 で自動認識

3. DeepWikiもWindows版Ollamaを利用
   └─ Docker Composeのollama serviceは不要
```

### 具体的な設定手順

#### Step 1: Windows版Ollamaの確認・利用

```bash
# コマンドプロンプトまたはPowerShellで確認
ollama --version

# モデルのダウンロード
ollama pull qwen2.5-coder:7b
ollama pull nomic-embed-text

# サービス状態確認
ollama list

# サーバーが起動しているか確認
curl http://localhost:11434
```

#### Step 2: DeepWikiのdocker-compose.yml修正


```yaml
services:
  deepwiki:
    image: ghcr.io/asyncfuncai/deepwiki-open:latest
    container_name: deepwiki
    ports:
      - "8001:8001"
      - "3000:3000"
    environment:
      - PORT=8001
      - NODE_ENV=production
      - SERVER_BASE_URL=http://localhost:8001
      # Windows版Ollamaに接続
      - OLLAMA_BASE_URL=http://host.docker.internal:11434
    volumes:
      - $HOME/.adalflow:/root/.adalflow
      - ./embedder.json:/app/api/config/embedder.json
    extra_hosts:
      - "host.docker.internal:host-gateway"

# ollama serviceは削除（Windows版を使うため）
```

**重要なポイント:**

- `host.docker.internal` を使ってDocker内からWindows上のOllamaに接続
- `extra_hosts` で `host.docker.internal` を有効化

#### Step 3: VSCodeのContinue設定

Windows版Ollamaならデフォルトで動作します:

```json
{
  "models": [
    {
      "title": "Qwen2.5 Coder 7B",
      "provider": "ollama",
      "model": "qwen2.5-coder:7b",
      "apiBase": "http://localhost:11434"
    }
  ]
}
```

### 競合について

**モデルデータの重複:**
- Windows版: `C:\Users\<ユーザー名>\.ollama`
- Docker版: `$HOME/.ollama` (別のパス)

### トラブルシューティング

#### DeepWikiがOllamaに接続できない場合

```bash
# 1. Windows版Ollamaが起動しているか確認
ollama list

# 2. Dockerコンテナ内から接続テスト
docker exec -it deepwiki curl http://host.docker.internal:11434

# 3. Windowsファイアウォールで11434ポートを許可
# Windows Defender ファイアウォール > 詳細設定 > 受信規則
# 新しい規則: ポート 11434, TCP, 許可
```

#### Continue拡張機能が接続できない場合

```bash
# Ollamaサーバーのログ確認（PowerShellで）
# タスクトレイのOllamaアイコン > Show Logs

# または環境変数で詳細ログ有効化
$env:OLLAMA_DEBUG=1
ollama serve
```

### まとめ

**推奨アプローチ:**
1. ✅ **Windows版Ollamaアプリを使う** (既にインストール済みならそのまま利用)
2. ✅ DeepWikiのDocker Composeからollama serviceを削除
3. ✅ `host.docker.internal` でWindows版Ollamaに接続
4. ✅ VSCodeのContinueはデフォルト設定で動作

これで、重複なく、シンプルで管理しやすい構成になります。Windows版アプリを消す必要はまったくありません！
