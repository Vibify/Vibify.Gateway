<a href="https://github.com/Vibify"><img src="https://raw.githubusercontent.com/Vibify/.github/master/assets/logo.svg" alt="Vibify" width="88" align="right"></a>

# Vibify.Gateway

[![CI](https://github.com/Vibify/Vibify.Gateway/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/Vibify/Vibify.Gateway/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

The nginx gateway in front of all Vibify services. Part of [Vibify](https://github.com/Vibify), a microservices-based social media platform.

## Routes

| Route | Service |
|---|---|
| `/identity/` | identity-svc |
| `/posts/` | posts-svc |
| `/chats/` | chats-svc |
| `/follows/` | follows-svc |

The configuration is in [nginx/nginx.conf](nginx/nginx.conf). It also handles rate limiting, WebSocket upgrades and problem-details error responses.

## Development

```bash
docker build --tag gateway-svc .
docker run --rm gateway-svc nginx -t
```

To run it with the services behind it, use [Vibify.Infrastructure](https://github.com/Vibify/Vibify.Infrastructure).

## Releasing

Push a `v<version>` tag. CI then publishes the `ghcr.io/vibify/gateway-svc` image.

## Repositories

| Repository | Purpose |
|---|---|
| [Vibify.Common](https://github.com/Vibify/Vibify.Common) | Shared building blocks and test helpers, published as NuGet packages |
| [Vibify.Identity](https://github.com/Vibify/Vibify.Identity) | Users, authentication (JWT and refresh tokens), email confirmation and password reset |
| [Vibify.Posts](https://github.com/Vibify/Vibify.Posts) | Posts, comments and likes |
| [Vibify.Chats](https://github.com/Vibify/Vibify.Chats) | Chats and real-time messaging (SignalR) |
| [Vibify.Follows](https://github.com/Vibify/Vibify.Follows) | Follower relationships and real-time follow notifications (SignalR) |
| [Vibify.Infrastructure](https://github.com/Vibify/Vibify.Infrastructure) | Docker Compose stacks that run the Vibify platform |

## License

This project is licensed under the [MIT License](LICENSE).
