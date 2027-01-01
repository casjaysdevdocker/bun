## 👋 Welcome to bun 🚀

This image provides the Bun JavaScript and TypeScript runtime. Mount your project at
`/app`; the container installs dependencies and starts its `dev` script, or runs a
TypeScript entrypoint when no `dev` script exists.

## Install my system scripts

```shell
sudo bash -c "$(curl -q -LSsf "https://github.com/systemmgr/installer/raw/main/install.sh")"
sudo systemmgr --config && sudo systemmgr install scripts
```

## Automatic install/update

```shell
dockermgr update bun
```

## Install and run container

```shell
dockerHome="/srv/$USER/docker/casjaysdevdocker/bun/latest/volumes"
mkdir -p "$dockerHome/app" "$dockerHome/data" "$dockerHome/config"
docker run -d \
  --restart always \
  --privileged \
  --name casjaysdevdocker-bun-latest \
  --hostname bun \
  -e TZ="${TIMEZONE:-America/New_York}" \
  -v "$dockerHome/app:/app:z" \
  -v "$dockerHome/data:/data:z" \
  -v "$dockerHome/config:/config:z" \
  casjaysdevdocker/bun:latest
```

Place a `package.json` and app source files in the mounted `app` directory. The image
runs `bun install`, then `bun run dev` when the package defines a `dev` script. Without
that script, it runs the first available `src/index.ts`, `index.ts`, `app.ts`, or
`server.ts` entrypoint.

## via docker-compose

```yaml
services:
  bun:
    image: casjaysdevdocker/bun:latest
    container_name: casjaysdevdocker-bun
    environment:
      TZ: America/New_York
      HOSTNAME: bun
    volumes:
      - "/srv/$USER/docker/casjaysdevdocker/bun/latest/volumes/app:/app:z"
      - "/srv/$USER/docker/casjaysdevdocker/bun/latest/volumes/data:/data:z"
      - "/srv/$USER/docker/casjaysdevdocker/bun/latest/volumes/config:/config:z"
    restart: always
```

## Get source files

```shell
dockermgr download src casjaysdevdocker/bun
```

OR

```shell
git clone "https://github.com/casjaysdevdocker/bun" "$HOME/Projects/github/casjaysdevdocker/bun"
```

## Build container

```shell
cd "$HOME/Projects/github/casjaysdevdocker/bun"
buildx
```

## Authors

🤖 casjay: [Github](https://github.com/casjay) 🤖
⛵ casjaysdevdocker: [Github](https://github.com/casjaysdevdocker) [Docker](https://hub.docker.com/u/casjaysdevdocker) ⛵
