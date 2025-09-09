# inception2
PDF:https://cdn.intra.42.fr/pdf/pdf/164722/en.subject.pdf

volumes:
  mariadb_data:
    driver: local
    driver_opts:
      type: none
      o: bind
      device: /Users/hnagashi/data/mariadb_data

  wordpress_data:
    driver: local
    driver_opts:
      type: none
      o: bind
      device: /Users/hnagashi/data/wordpress_data

  certs:
    driver: local
    driver_opts:
      type: none
      o: bind
      device: /Users/hnagashi/data/certs
本当はhome/hnagashi/dataにしたい

https://qiita.com/ryhara/items/0581c03e82bd84c54a6f#2--dockerfile%E3%81%AE%E8%A8%98%E8%BF%B0



________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________



要件

https://cdn.intra.42.fr/pdf/pdf/164722/en.subject.pdf

Chapter II
第2章

---

Introduction
はじめに

---

This project aims to broaden your knowledge of system administration through the use
of Docker technology.
このプロジェクトは、Docker技術を用いることでシステム管理の知識を広げることを目的としています。
<!--OK-->
---

You will virtualize several Docker images by creating them in your
new personal virtual machine.
あなたは、新しい個人用仮想マシン上で複数のDockerイメージを作成し、それらを仮想化します。
<!--校舎でやる-->



Chapter III
第3章

---

General guidelines
一般的な指針

---

• This project must be completed on a Virtual Machine.
• このプロジェクトは仮想マシン上で完了させる必要があります。
<!--校舎でやる-->
---

• All the files required for the configuration of your project must be placed in a srcs folder.
• プロジェクトの設定に必要なすべてのファイルは、srcsフォルダに配置しなければなりません。
<!--パスワード関係は？？-->
---

• A Makefile is also required and must be located at the root of your directory. It must set up your entire application (i.e., it has to build the Docker images using docker-compose.yml).
• Makefileも必須で、ディレクトリのルートに配置する必要があります。Makefileはアプリケーション全体のセットアップを行うもので（つまり、docker-compose.ymlを使ってDockerイメージをビルドする必要があります）。
<!--OK-->
---

• This subject requires putting into practice concepts that, depending on your background, you may not have learned yet. Therefore, we advise you to read extensive documentation related to Docker usage, as well as any other resources you find helpful to complete this assignment.
• この課題では、あなたのバックグラウンドによってはまだ学んでいないかもしれない概念を実践する必要があります。したがって、Dockerの使い方に関する広範なドキュメントや、この課題を完了するのに役立つその他の資料を読むことをお勧めします。
<!--必要な知識を確認-->


Chapter IV
第4章

---

Mandatory part
必須パート

---

This project involves setting up a small infrastructure composed of different services under specific rules. The whole project has to be done in a virtual machine. You must use Docker Compose.
このプロジェクトは、特定のルールに従った複数のサービスで構成される小さなインフラを構築することを含みます。プロジェクト全体は仮想マシン上で行う必要があります。Docker Composeを使用しなければなりません。
<!--校舎で-->
---

Each Docker image must have the same name as its corresponding service.
各Dockerイメージは、それに対応するサービスと同じ名前でなければなりません。
<!--イメージ名の設定とは？？container_name?-->
---

Each service has to run in a dedicated container.
各サービスは専用のコンテナで実行される必要があります。
<!--OK-->
---

For performance reasons, the containers must be built from either the penultimate stable version of Alpine or Debian. The choice is yours.
パフォーマンス上の理由から、コンテナはAlpineまたはDebianの安定版（最新のひとつ前のバージョン）からビルドしなければなりません。どちらを選ぶかはあなた次第です。
<!-- debian 12を使う(12.11になっいるはず)OK -->
---

You also have to write your own Dockerfiles, one per service. The Dockerfiles must be called in your docker-compose.yml by your Makefile.
サービスごとにDockerfileを作成する必要があります。これらのDockerfileはMakefileからdocker-compose.ymlを通じて呼び出されなければなりません。
<!-- OK -->
---

This means you must build the Docker images for your project yourself. It is then forbidden to pull ready-made Docker images or use services such as DockerHub (Alpine/Debian being excluded from this rule).
つまり、Dockerイメージは自分でビルドしなければなりません。完成されたDockerイメージをpullしたり、DockerHubなどのサービスを利用することは禁止されています（ただしAlpineやDebianはこのルールの例外です）。
<!-- OK -->
---

You then have to set up:
以下をセットアップしなければなりません：
<!-- OK -->
---

• A Docker container that contains NGINX with TLSv1.2 or TLSv1.3 only.
• TLSv1.2またはTLSv1.3のみをサポートするNGINXを含むDockerコンテナ。
<!-- OK -->
---

• A Docker container that contains WordPress with php-fpm (it must be installed and configured) only, without nginx.
• nginxなしで、php-fpmをインストール・設定したWordPressを含むDockerコンテナ。
<!-- コンテナをそれぞれ分割をしているように(バージョンに指定なし) -->
---

• A Docker container that contains only MariaDB, without nginx.
• nginxなしでMariaDBだけを含むDockerコンテナ。
<!-- コンテナをそれぞれ分割をしているように -->
---

• A volume that contains your WordPress database.
• WordPressのデータベース用ボリューム。
<!-- mariaDBを使って -->
---

• A second volume that contains your WordPress website files.
• WordPressのウェブサイトファイル用の2つ目のボリューム。
<!-- OK -->
---

• A docker-network that establishes the connection between your containers.
• コンテナ間の接続を確立するdockerネットワーク。

---

Your containers must restart automatically in case of a crash.
コンテナはクラッシュ時に自動で再起動しなければなりません。
<!-- restart: unless-stopped
restart: alwaysかも -->
---

A Docker container is not a virtual machine. Thus, it is not recommended to use any hacky patches based on ’tail -f’ and similar methods when trying to run it. Read about how daemons work and whether it’s a good idea to use them or not.
Dockerコンテナは仮想マシンではありません。したがって、’tail -f’などのハッキーなパッチを使って実行しようとするのは推奨されません。デーモンがどのように動作するか、またそれを使うことが適切かどうかをよく学んでください。

Of course, using network: host or --link or links: is forbidden.
もちろん、`network: host` や `--link`、`links:` の使用は禁止されています。
<!-- OK -->
---

The network line must be present in your docker-compose.yml file.
`docker-compose.yml` ファイルには必ずネットワーク設定の行が含まれていなければなりません。

---

Your containers must not be started with a command running an infinite loop. Thus, this also applies to any command used as entrypoint, or used in entrypoint scripts. The following are a few prohibited hacky patches: tail -f, bash, sleep infinity, while true.
コンテナは無限ループを実行するコマンドで起動してはいけません。これはentrypointとして使うコマンドやentrypointスクリプト内のコマンドにも適用されます。禁止されているハック的な方法の例は、`tail -f`、`bash`、`sleep infinity`、`while true`などです。

---

Read about PID 1 and the best practices for writing Dockerfiles.
PID 1の動作とDockerfile作成のベストプラクティスについて必ず学んでください。
<!-- RGB(255,0,0)
PID1ゾンビプロセスを消去できる、PID 1になるように無限ループをしないようにすること 
-->
---

In your WordPress database, there must be two users, one of them being the administrator. The administrator’s username must not contain ’admin’, ’Admin’, ’administrator’, or ’Administrator’ (e.g., admin, administrator, Administrator, admin-123, etc.).
WordPressのデータベースにはユーザーが2人必要で、そのうち1人は管理者でなければなりません。管理者のユーザー名には、`admin`、`Admin`、`administrator`、`Administrator`などの文字列を含めてはいけません（例：`admin`、`administrator`、`Administrator`、`admin-123`など）。

---

Your volumes will be available in the /home/login/data folder of the host machine using Docker. Of course, you have to replace the login with yours.
ボリュームはホストマシンの `/home/login/data` フォルダで利用可能です。`login` はあなたのログイン名に置き換えてください。
<!-- RGB(255,0,0)あとで全て変更 -->
---

To simplify the process, you must configure your domain name to point to your local IP address.
作業を簡単にするために、ドメイン名があなたのローカルIPアドレスを指すように設定してください。
<!-- 下を参考に -->
---

This domain name must be login.42.fr. Again, you must use your own login.
このドメイン名は `login.42.fr` でなければなりません。ここでもあなた自身のログイン名を使う必要があります。
<!-- hnagashi.42.fr -->
---

For example, if your login is ’wil’, wil.42.fr will redirect to the IP address pointing to Wil’s website.
たとえばログイン名が `wil` なら、`wil.42.fr` はWilのウェブサイトのIPアドレスにリダイレクトされます。
<!-- hnagashi.42.fr -->
---

The latest tag is prohibited.
`latest` タグの使用は禁止です。
<!-- OK -->
---

Passwords must not be present in your Dockerfiles.
パスワードをDockerfileに直接書いてはいけません。

---

The use of environment variables is mandatory.
環境変数の使用は必須です。
<!-- パスワードやアカウント名は直接書き込まずに.envなどの変数を活用する
そのときにどこまで環境変数にするのかな -->
---

It is also strongly recommended to use a .env file to store environment variables and to use the Docker secrets to store any confidential information.
環境変数は `.env` ファイルに保存し、機密情報はDocker Secretsで管理することが強く推奨されています。
<!-- RGB(255,0,0)要検証 -->
---

Your NGINX container must be the sole entry point into your infrastructure, accessible only via port 443, using the TLSv1.2 or TLSv1.3 protocol.
NGINXコンテナはインフラ全体の唯一の入口であり、TLSv1.2またはTLSv1.3プロトコルを使ってポート443のみでアクセス可能でなければなりません。


以下は、期待される結果の例となる図です：
![alt text](image.png)

Below is an example of the expected directory structure:
以下は期待されるディレクトリ構成の例です：

$> ls -alR
total XX
drwxrwxr-x 3 wil wil 4096 avril 42 20:42 .
drwxrwxrwt 17 wil wil 4096 avril 42 20:42 ..
-rw-rw-r-- 1 wil wil XXXX avril 42 20:42 Makefile
drwxrwxr-x 3 wil wil 4096 avril 42 20:42 secrets
drwxrwxr-x 3 wil wil 4096 avril 42 20:42 srcs
./secrets:
total XX
drwxrwxr-x 2 wil wil 4096 avril 42 20:42 .
drwxrwxr-x 6 wil wil 4096 avril 42 20:42 ..
-rw-r--r-- 1 wil wil XXXX avril 42 20:42 credentials.txt
-rw-r--r-- 1 wil wil XXXX avril 42 20:42 db_password.txt
-rw-r--r-- 1 wil wil XXXX avril 42 20:42 db_root_password.txt
./srcs:
total XX
drwxrwxr-x 3 wil wil 4096 avril 42 20:42 .
drwxrwxr-x 3 wil wil 4096 avril 42 20:42 ..
-rw-rw-r-- 1 wil wil XXXX avril 42 20:42 docker-compose.yml
-rw-rw-r-- 1 wil wil XXXX avril 42 20:42 .env
drwxrwxr-x 5 wil wil 4096 avril 42 20:42 requirements
./srcs/requirements:
total XX
drwxrwxr-x 5 wil wil 4096 avril 42 20:42 .
drwxrwxr-x 3 wil wil 4096 avril 42 20:42 ..
drwxrwxr-x 4 wil wil 4096 avril 42 20:42 bonus
drwxrwxr-x 4 wil wil 4096 avril 42 20:42 mariadb
drwxrwxr-x 4 wil wil 4096 avril 42 20:42 nginx
drwxrwxr-x 4 wil wil 4096 avril 42 20:42 tools
drwxrwxr-x 4 wil wil 4096 avril 42 20:42 wordpress
./srcs/requirements/mariadb:
total XX
drwxrwxr-x 4 wil wil 4096 avril 42 20:45 .
drwxrwxr-x 5 wil wil 4096 avril 42 20:42 ..
drwxrwxr-x 2 wil wil 4096 avril 42 20:42 conf
-rw-rw-r-- 1 wil wil XXXX avril 42 20:42 Dockerfile
-rw-rw-r-- 1 wil wil XXXX avril 42 20:42 .dockerignore
drwxrwxr-x 2 wil wil 4096 avril 42 20:42 tools
[...]
./srcs/requirements/nginx:
total XX
drwxrwxr-x 4 wil wil 4096 avril 42 20:42 .
drwxrwxr-x 5 wil wil 4096 avril 42 20:42 ..
drwxrwxr-x 2 wil wil 4096 avril 42 20:42 conf
-rw-rw-r-- 1 wil wil XXXX avril 42 20:42 Dockerfile
-rw-rw-r-- 1 wil wil XXXX avril 42 20:42 .dockerignore
drwxrwxr-x 2 wil wil 4096 avril 42 20:42 tools
[...]
$> cat srcs/.env
DOMAIN_NAME=wil.42.fr
# MYSQL SETUP
MYSQL_USER=XXXXXXXXXXXX
[...]
$>

For obvious security reasons, any credentials, API keys, passwords, etc., must be saved locally in various ways / files and ignored by git.
公開してはいけない情報（認証情報、APIキー、パスワードなど）は、必ずローカルの別々の場所やファイルに保存し、git管理から除外してください。
Publicly stored credentials will lead you directly to a failure of the project.
公開状態の認証情報は、プロジェクトの失敗を招きます。

You can store your variables (as a domain name) in an environment variable file like .env
変数（たとえばドメイン名）を .env のような環境変数ファイルに保存できます


Chapter V
Bonus part
この章はボーナスパートについて説明しています。

For this project, the bonus part is intended to be simple.
このプロジェクトにおけるボーナスパートはシンプルに設計されています。

A Dockerfile must be written for each additional service. Thus, each service will run inside its own container and will have, if necessary, its dedicated volume.
追加のサービスごとにDockerfileを作成する必要があります。したがって、各サービスは独自のコンテナ内で動作し、必要に応じて専用のボリュームを持ちます。

Bonus list:
ボーナスのリスト：

• Set up redis cache for your WordPress website in order to properly manage the cache.
WordPressサイトのキャッシュを適切に管理するためにRedisキャッシュを設定する。

• Set up a FTP server container pointing to the volume of your WordPress website.
WordPressのウェブサイトのボリュームを指すFTPサーバーコンテナを設定する。

• Create a simple static website in the language of your choice except PHP (yes, PHP is excluded). For example, a showcase site or a site for presenting your resume.
PHP以外の言語でシンプルな静的ウェブサイトを作成する（PHPは禁止です）。例として、ポートフォリオサイトや履歴書紹介サイトなど。

• Set up Adminer.
Adminerを設定する。

• Set up a service of your choice that you think is useful. During the defense, you will have to justify your choice.
あなたが有用だと思うサービスを設定する。プレゼンテーションの際にその選択理由を説明する必要があります。

To complete the bonus part, you have the possibility to set up extra services. In this case, you may open more ports to suit your needs.
ボーナスパートを完了するために、追加サービスの設定が可能です。その場合、必要に応じてポートを追加で開けます。

The bonus part will only be assessed if the mandatory part is completed perfectly. Perfect means the mandatory part has been fully completed and functions without any malfunctions. If you have not passed ALL the mandatory requirements, your bonus part will not be evaluated at all.
ボーナスパートは、必須パートが完全に完了した場合のみ評価されます。完全とは、必須パートがすべて完了し、正常に動作していることを意味します。必須要件をすべて満たしていない場合、ボーナスパートは一切評価されません。


Chapter VI
Submission and peer-evaluation
第6章
提出と相互評価

Submit your assignment to your Git repository as usual.
課題はいつも通りGitリポジトリに提出してください。

Only the work inside your repository will be evaluated during the defense.
発表時に評価されるのはリポジトリ内の作業内容のみです。

Do not hesitate to double-check the names of your folders and files to ensure they are correct.
フォルダやファイルの名前が正しいかどうか、必ず再確認してください。






