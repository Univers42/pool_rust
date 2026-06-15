# Useful commands for docker

```bash
docker-compose build			# build images
docker-compose build --no-cache	# force full rebuild (ignore cache)

docker-compose up				# start services (stays running)
docker-compose up -d			# same but in background (detached)
docker-compose down				# stop and remove containers
docker-compose run --rm <service> <cmd>	# one-off command

docker-compose ps				# show running containers
docker ps						# all running containers (system-wide)
docker ps -a					# including stopped containers
docker images					# list all images

docker-compose down -v			#stop + remove containers AND named volumes
docker system prune				# remove all stopped containers, dangling images, unused networks
docker system prune -a			# same + removes ALL usused imagse (more aggressive)
docker volume prune				# remove unused volume only
docker image prune				#  remove dangling images only
docker-compose logs				# view logs
docker-compose logs -f			# follow logs live
docker exec -it <container> bash	# open shell in a running container

```

## The rule of thumb
- Stale containers -> docker-compose down
- Stale build cache -> docker-compose build --no-cache
- Stale volumes -> docker-compose down -v
- Full nuclear reset -> docker system prune -a


Docker Compose already handle the cascade of build/remove because it automatically namespaces everything under our project only ever touch this project's resources.
```bash
# Remove containers + network (keeps volumes/images)
docker-compose down
# Remove containers + network + names volumes (cargo/rustup cache)
docker-compose down --rmi all
# Remove containers + network + images built by this compose file
docker-compose down --rmi all
# Full reset: containers + volumes + images
docker-compose down -v --rmi all
```

The typical workflow is:
# soft reset (keeps caches, rebuild image)
docker-compose down && docker-compose build
# hard reset (wipe caches, full rebuild)
docker-compose down -v && docker-compose build --no-cache

the `--no-cache` on build + `-v` on down together give use a completely clean slate for this project only.