.PHONY: help up down restart build logs shell db-console rails-console test clean

help: ## このヘルプを表示
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

up: ## Dockerコンテナを起動
	docker compose up -d

down: ## Dockerコンテナを停止
	docker compose down

restart: ## Dockerコンテナを再起動
	docker compose restart

build: ## Dockerイメージをビルドして起動
	docker compose up -d --build

logs: ## ログを表示（Ctrl+Cで終了）
	docker compose logs -f

shell: ## Webコンテナのシェルに接続
	docker compose exec web bash

db-console: ## MySQLコンソールに接続
	docker compose exec db mysql -uroot -p

rails-console: ## Railsコンソールを起動
	docker compose exec web bin/rails console

test: ## テストを実行
	docker compose exec web bin/rails test

db-migrate: ## マイグレーションを実行
	docker compose exec web bin/rails db:migrate

db-seed: ## シードデータを投入
	docker compose exec web bin/rails db:seed

db-reset: ## データベースをリセット
	docker compose exec web bin/rails db:reset

clean: ## コンテナとボリュームを削除
	docker compose down -v

authenticate:
	docker compose exec web bin/rails generate authentication
	make db-migrate

root_page:
	docker compose exec web bin/rails g controller Home index
	sed -i '/Rails.application.routes.draw do/a\
		  root "home#index"
		' config/routes.rb

sign_up:
	docker compose exec web bin/rails g controller SignUps
	sed -i '/^end$/i\
	  resource :sign_up, only: [:show, :create]
	' config/routes.rb