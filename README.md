# <img src="https://raw.githubusercontent.com/Vibify/.github/master/assets/logo.svg" alt="" width="40" align="top"> Vibify.Gateway

[![CI](https://github.com/Vibify/Vibify.Gateway/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/Vibify/Vibify.Gateway/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

The nginx gateway in front of all Vibify services, and the Docker Compose file that runs the whole platform. Part of [Vibify](https://github.com/Vibify), a microservices-based social media platform.

## Run

1. Give Docker at least 12 GB of memory.
2. Create `docker/.env` from the template and fill in your values. You need accounts at [SendGrid](https://sendgrid.com/), [Cloudinary](https://cloudinary.com/) and [Anthropic](https://platform.claude.com/):

   ```bash
   cp docker/.env.example docker/.env
   ```

3. Start the platform:

   ```bash
   docker compose -f docker/docker-compose.yml up --build
   ```

| Endpoint | Address |
|---|---|
| Gateway | http://localhost |
| Grafana (logs, traces, metrics) | http://localhost:3000 |
| MongoDB, Redis, Kafka | localhost:27017, localhost:6379, localhost:9094 |

It builds the gateway and runs the published images of the four services. The databases, Kafka and Grafana come from [the shared file in Vibify.Common](https://github.com/Vibify/Vibify.Common/blob/master/docker/docker-compose.yml). Set `IDENTITY_VERSION`, `POSTS_VERSION`, `CHATS_VERSION` or `FOLLOWS_VERSION` in `docker/.env` to run another version of a service.

Never change `KAFKA_CLUSTER_ID` after the first start, because the stored Kafka data belongs to that cluster.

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

## Releasing

Push a `v<version>` tag. CI then publishes the `ghcr.io/vibify/gateway-svc` image.

## Repositories

| Repository | Purpose |
|---|---|
| [Vibify.Common](https://github.com/Vibify/Vibify.Common) | Shared building blocks and test helpers, published as NuGet packages, and the shared Docker Compose file |
| [Vibify.Identity](https://github.com/Vibify/Vibify.Identity) | Users, authentication (JWT and refresh tokens), email confirmation and password reset |
| [Vibify.Posts](https://github.com/Vibify/Vibify.Posts) | Posts, comments and likes |
| [Vibify.Chats](https://github.com/Vibify/Vibify.Chats) | Chats and real-time messaging (SignalR) |
| [Vibify.Follows](https://github.com/Vibify/Vibify.Follows) | Follower relationships and real-time follow notifications (SignalR) |

## License

This project is licensed under the [MIT License](LICENSE).
