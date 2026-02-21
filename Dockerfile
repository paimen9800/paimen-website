# 静的サイト（paimen.jp）を nginx で配信
FROM nginx:alpine

# デフォルトの nginx 設定を削除
RUN rm -rf /usr/share/nginx/html/*

# サイトファイルをコピー
COPY index.html style.css script.js /usr/share/nginx/html/

# ポート80で待ち受け
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
