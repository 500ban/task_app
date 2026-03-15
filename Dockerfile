FROM ruby:4.0.1-slim

RUN apt-get update -qq && apt-get install -y \
    build-essential \
    default-libmysqlclient-dev \
    libyaml-dev \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# 非rootユーザーを作成
RUN groupadd --system --gid 1000 rails \
    && useradd --system --uid 1000 --gid rails --create-home rails

WORKDIR /rails

# 依存関係をrootでインストール（書き込み権限が必要なため）
COPY Gemfile Gemfile.lock* ./
RUN bundle install

# アプリケーションファイルをコピーし、オーナーを変更
COPY --chown=rails:rails . .

# 以降の処理・実行を非rootユーザーで行う
USER rails

EXPOSE 3000
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]
