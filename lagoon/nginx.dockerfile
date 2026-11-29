ARG CLI_IMAGE
FROM ${CLI_IMAGE} AS cli

FROM uselagoon/nginx-drupal:latest

COPY --from=cli /app /app

COPY location_prepend_installer.conf /etc/nginx/conf.d/drupal/location_prepend_installer.conf
RUN fix-permissions /etc/nginx/conf.d/drupal/*

# Define where the Drupal Root is located
ENV WEBROOT=web
