FROM rust:latest as rust-dev
RUN apt-get update && apt-get install -y \
	git  \
	curl \
	build-essential \
	&& rm -rf /var/lib/apt/lists/*

RUN cargo install rustlings --force
RUN curl -L https://github.com/exercism/cli/releases/download/v3.4.0/exercism-3.4.0-linux-x86_64.tar.gz \
    -o exercism.tar.gz && \
    tar -xzf exercism.tar.gz && \
    mv exercism /usr/local/bin/ && \
    rm exercism.tar.gz

WORKDIR /workspace

RUN rustup component add clippy
RUN rustlings init
RUN mkdir -p exercism-exercices projects
CMD ["/bin/bash"]
