FROM --platform=$BUILDPLATFORM golang:1.26-alpine@sha256:d8fb4fff81351d1107e8cf6e1e542e556dcb78bb55e70631c65813e4a4e685dd AS build
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -ldflags="-s -w" -o /out/x360-dashboard ./cmd/x360-dashboard

FROM alpine:3.22@sha256:49340b346798875b5592e5d420241f2f9cfba5f47e62ebb1446a1b34734e898f
RUN addgroup -S app && adduser -S -G app app
COPY --from=build /out/x360-dashboard /usr/local/bin/x360-dashboard
USER app
EXPOSE 10043/tcp
ENTRYPOINT ["/usr/local/bin/x360-dashboard"]
