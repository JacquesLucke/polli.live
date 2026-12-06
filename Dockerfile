FROM rust:1.100.1-alpine3.24@sha256:18f976945a72e7862f00f6aa3b3c96e4abb0db4316dbb098498b0eb1b936c915 AS build
RUN apk add --no-cache musl-dev
WORKDIR /src
COPY . .
# Produces a fully static binary, because the Rust target on Alpine is musl.
RUN cargo build --release --locked

FROM scratch
COPY --from=build /src/target/release/polli-live /polli-live
USER 65534:65534
EXPOSE 9000
ENTRYPOINT ["/polli-live"]
