# paimen.jp を Coolify でデプロイする手順

## 前提

- このフォルダ（Coolify）に HP のコードと Dockerfile が入っています。
- ドメイン **paimen.jp** は Xserver で管理しています。

---

## ステップ1: GitHub にリポジトリを作る

1. [GitHub](https://github.com) にログイン
2. **New repository** をクリック
3. リポジトリ名を入力（例: `paimen-website` または `paimen.jp`）
4. **Public** を選択
5. **Create repository** をクリック（README や .gitignore は追加しなくてOK）
6. 作成後に表示される **リポジトリURL** をコピー  
   - 例: `https://github.com/あなたのユーザー名/paimen-website.git`

---

## ステップ2: このフォルダを Git で GitHub にプッシュする

ターミナルで、この **Coolify フォルダ** に移動して実行します。

```bash
cd "/Users/apple/Library/Mobile Documents/com~apple~CloudDocs/Desktop/合同会社paimen/Cursor/Coolify"

# 初回だけ
git init
git add index.html style.css script.js Dockerfile .dockerignore
git commit -m "paimen HP - Coolify用"

# 以下は GitHub のリポジトリURLに置き換えてください
git remote add origin https://github.com/あなたのユーザー名/リポジトリ名.git
git branch -M main
git push -u origin main
```

- **プライベートリポジトリ** にする場合は、Coolify では **Private Repository (with GitHub App)** または **Deploy Key** で接続します。

---

## ステップ3: Coolify でアプリを追加する

1. Coolify のダッシュボードで **Projects** → **New Resource**
2. **Applications** の **Git Based** から選ぶ：
   - **Public Repository** … 上で作ったリポジトリが Public の場合
   - **Private Repository (with GitHub App)** … Private の場合（事前に GitHub App 連携が必要）
3. 設定例：
   - **Repository URL**: `https://github.com/あなたのユーザー名/リポジトリ名.git`
   - **Branch**: `main`
   - **Build Pack**: **Dockerfile** を選択（リポジトリに Dockerfile があるので自動検出される場合もあり）
   - **Server**: デプロイ先のサーバーを選択
4. **Port**: コンテナは **80** で待ち受けているので、Coolify の「Port」を **80** に設定（または Coolify の案内に従う）
5. 保存して **Deploy** を実行

---

## ステップ4: ドメイン paimen.jp を向ける（Xserver）

Coolify でデプロイが成功すると、**アプリのURL**（例: `https://xxxx.coolify.io` やサーバーのIP）が分かります。

### Xserver の DNS 設定

1. Xserver の管理画面にログイン
2. **ドメイン設定** → **DNSレコード設定** を開く
3. **paimen.jp** 用に以下を追加・変更：

| ホスト名 | タイプ | 内容（値） |
|----------|--------|------------|
| （空欄または @） | A | **Coolify のサーバーIP** |
| www      | A または CNAME | 同じIP、または Coolify から案内されたホスト名 |

- Coolify を **VPS（ConoHa・AWS・DigitalOcean など）** で動かしている場合、その VPS の **パブリックIP** を A レコードの「内容」に入れます。
- 反映まで **数分〜最大48時間** かかることがあります。

### Coolify 側でドメインを指定する

1. Coolify で該当アプリを開く
2. **Domain** / **Custom Domain** の設定欄に **paimen.jp** と **www.paimen.jp** を追加
3. SSL（HTTPS）を有効にする（Let's Encrypt など、Coolify の案内に従って設定）

---

## ステップ5: 今後の更新の流れ

1. この **Coolify フォルダ** の `index.html` / `style.css` / `script.js` を編集
2. 同じフォルダで：

   ```bash
   git add .
   git commit -m "HPの更新"
   git push origin main
   ```

3. Coolify で **Redeploy** を実行（Webhook を設定していればプッシュで自動デプロイされる場合もあります）

---

## トラブル時

- **デプロイが失敗する**: Coolify の **Build Logs** を確認。Dockerfile のビルドエラーが出ていないか確認。
- **サイトが表示されない**: アプリの **Port** が **80** になっているか、Coolify の「公開ポート」や「Proxy」の設定を確認。
- **paimen.jp がつながらない**: DNS の反映待ち、または A レコードの IP が Coolify を動かしているサーバーの IP と一致しているか確認。

以上で、Coolify でのデプロイから paimen.jp 運用まで一通りです。
