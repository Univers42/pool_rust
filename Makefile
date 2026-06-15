run:
	docker-compose run --rm rust-learn bash -c "rustc projects/hello_world/hello_world.rs -o projects/hello_world/hello_world && projects/hello_world/hello_world"

shell:
	docker-compose run --rm rust-learn bash
