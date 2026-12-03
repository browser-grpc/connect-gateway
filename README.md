# Connect over DataChannels — gateway

What this is: the runnable **gateway** between Connect
clients on WebRTC DataChannels and an existing Connect
HTTP backend (connect-go/connect-es). It is not a client
library — applications use the generated `connect-dc`
transports/shims to talk through it, or `dc-connect` for
the protocol implementation in-process. Decision guide:
[CONNECT.md](CONNECT.md) ("Which Connect package do I need?").

This repository is a generated export (version v0.51.0);
the gateway sources live in `apps/connect-gateway/` in the
source repo; this export carries the gateway crate at its root.


## Support

If this project saves you time, Bitcoin tips help keep it maintained — gratefully accepted at [bc1qxmuahw98un4e5j84we4yptxncsy83c4pcx3dln](bitcoin:bc1qxmuahw98un4e5j84we4yptxncsy83c4pcx3dln).

## Run

```sh
docker build -f docker/connect-gateway.Dockerfile -t connect-gateway .
docker run --rm connect-gateway --tcp 0.0.0.0:50211 --backend http://backend:8080
```

## Tests

```sh
docker build -f docker/connect-gateway-ci.Dockerfile -t connect-gateway-ci .
docker run --rm connect-gateway-ci
```

That builds the connect-go Eliza oracle fixture in-image
and runs the binary e2e (unary + error mapping, server-
streaming, conversational bidi) against it. GitHub Actions
runs the same image on every push.
