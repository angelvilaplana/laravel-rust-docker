FROM bezuidenhout/laravel-rust:laravel-0.7.0-rust-1.100.1

ARG USER_ID=1000
ARG GROUP_ID=1000

USER root

RUN rustup component add rustfmt clippy

RUN groupmod --non-unique --gid "${GROUP_ID}" appuser \
    && usermod --non-unique --uid "${USER_ID}" --gid "${GROUP_ID}" appuser \
    && find /home/appuser /laravel /usr/local/cargo/registry \
        \( ! -uid "${USER_ID}" -o ! -gid "${GROUP_ID}" \) \
        -exec chown --no-dereference "${USER_ID}:${GROUP_ID}" {} +

USER appuser
