FROM ruby:2.7.8-bullseye

WORKDIR /app

RUN apt-get update \
    && apt-get install --yes --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*

RUN gem install bundler -v 1.17.3 --no-document

COPY Gemfile Gemfile.lock ./
RUN bundle _1.17.3_ install --jobs 4 --retry 3

COPY . .

EXPOSE 4567

CMD ["bundle", "_1.17.3_", "exec", "middleman", "server", "--bind-address=0.0.0.0", "--port=4567"]
