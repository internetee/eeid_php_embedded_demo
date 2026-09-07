# PHP image for the eeID embedded widget demo.
# No Composer dependencies: the whole integration is one server-side POST (curl, bundled with
# the official image) plus a postMessage listener in the browser.
FROM php:8.3-cli

WORKDIR /app
COPY . /app

EXPOSE 8081

CMD ["php", "-S", "0.0.0.0:8081", "-t", "/app"]
