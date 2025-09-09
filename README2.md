# inception2

VMを使う debian 12.11->12で自動的に選んでくれる
パスワードはどこに保存をするのか
Dockerについて何を聞かれるのか
イメージ名はcontainer_name?

WordpressはDockerでインストールダメ

=========
DockerコンテナのPID 1とは？
Dockerコンテナ内で起動する最初のプロセスは、PID（プロセスID）1になります。

PID 1のプロセスは特別な役割を持っています：

ゾンビプロセス（終了した子プロセスの情報を回収していないもの）を適切に回収（reap）する。

シグナル（例：SIGTERMやSIGINT）を受け取って、適切に処理（プロセス終了など）する。

なぜPID 1が重要なのか？
PID 1がシグナルを正しく処理しないと、docker stop コマンドでコンテナを正常終了できません。

ゾンビプロセスを放置するとコンテナ内のリソースを無駄に消費してしまいます。

Dockerfileでのベストプラクティス
1. シングルプロセスの場合は、メインプロセスを直接PID 1で起動する
ENTRYPOINTやCMDで直接メインプロセス（例：nginxやphp-fpm）を実行する

例：

dockerfile
コピーする
編集する
ENTRYPOINT ["nginx", "-g", "daemon off;"]
シェル経由で起動するとシグナル伝達がうまくいかないことがあるため注意

2. エントリースクリプトを使う場合は、必ず exec でメインプロセスに置き換える
こうすることで、シェルではなくメインプロセスがPID 1になりシグナルが正しく届く

例：

sh
コピーする
編集する
#!/bin/sh
# 初期処理
exec "$@"
3. 複数プロセスを扱う場合は、軽量なinitプロセスを利用する
tini や dumb-init といったシンプルなinitシステムを使う

これらはPID 1としてゾンビ回収やシグナル処理を代行してくれる

4. 無限ループ（while true や tail -f）などでコンテナを動かすのは避ける
これは「起動プロセス」として適切ではない

正しいメインサービスをPID 1として動かすべき

まとめ
ポイント	理由
メインプロセスを直接PID 1で起動	シグナル伝達や正常終了のため
エントリースクリプトはexecで置換	PID 1にメインプロセスをするため
複数プロセスならtiniなどを利用	ゾンビ回収やシグナル処理を補助
無限ループやハック的手法はNG	コンテナ管理が困難になる
=========


パスワード
Docker Secrets にパスワードを設定し、コンテナで安全に使う手順は以下の通りです。
**Inception課題**でもこの方法を使えば、`.env` よりも安全に DB パスワードなどを扱えます。

---

## ✅ 前提

* `docker-compose.yml` を使用している
* Docker Secrets を使うには Linux（もしくは WSL2）環境が必要（macOS の Docker Desktop は一部制限あり）

---

## 🪪 1. パスワードファイルを作成

まず、平文のパスワードを格納するファイルを作成します。

```bash
echo "secure_password_42" > ./secrets/db_password.txt
```

---

## 📁 2. Docker secrets として登録

次のように Docker secrets に登録します。

```bash
docker secret create db_password ./secrets/db_password.txt
```

※ このコマンドで `/run/secrets/db_password` にマウントされるようになります。

---

## ⚙️ 3. `docker-compose.yml` に追加

以下のように、`wordpress` や `mariadb` サービスに `secrets` を追加します。

```yaml
services:
  wordpress:
    ...
    secrets:
      - db_password

  mariadb:
    ...
    secrets:
      - db_password

secrets:
  db_password:
    file: ./secrets/db_password.txt
```

---

## 🧠 4. コンテナ内で読み取る

`entrypoint.sh` などで環境変数に読み込む：

```bash
export WORDPRESS_DB_PASSWORD=$(cat /run/secrets/db_password)
```

`docker-compose.yml` に直接環境変数として設定するなら：

```yaml
environment:
  WORDPRESS_DB_PASSWORD: /run/secrets/db_password
```

WordPress 側の `wp-config.php` では `getenv()` や `file_get_contents()` で読み取ってもよいです：

```php
define( 'DB_PASSWORD', trim(file_get_contents('/run/secrets/db_password')) );
```

---

## ✅ 注意点

* `secrets` は Swarm モード（`docker swarm init`）が必要です。

  * つまり、**`docker stack deploy` を使う構成でなければ secrets は正しく機能しません。**
* `docker-compose` 単体では secrets の読み込みは **volume mount** 的な挙動になります。

  * **安全ではあるが完全な secret 機能ではない** ので注意。

---

## ✅ Inception課題での現実的な対応

* `.env` で環境変数を管理（必須）
* `Docker secrets` を**実際に使わなくても構わない**（ただし記述があれば満点に近い）

---

## 💡補足

開発環境や macOS 上で検証する場合は secrets の代わりに `.env` + 権限制限を使う方が確実です。
本番運用を想定するなら secrets の仕組みを取り入れてみるのは良い経験です。

---

必要なら、Inception課題用に `.env` と secrets を両方使った構成の例も出せます。希望があればお知らせください。
