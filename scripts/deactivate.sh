#!/bin/bash
# コンテナ停止、イメージ以外のリソース（Volume含め）を全削除
docker compose down --volumes --remove-orphans

# (オプション) dbtが生成したローカルのログやキャッシュも消したい場合
rm -rf ./dbt_project/target/ ./dbt_project/dbt_packages/ ./dbt_project/logs/