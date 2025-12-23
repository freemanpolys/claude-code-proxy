FROM ghcr.io/astral-sh/uv:bookworm-slim

# Install build dependencies required for compiling Python packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    ca-certificates \
    pkg-config \
    libssl-dev \
    && curl https://sh.rustup.rs -sSf | sh -s -- -y \
    && rm -rf /var/lib/apt/lists/*

# Add Rust to PATH
ENV PATH="/root/.cargo/bin:${PATH}"

# Copy the project into the image
ADD . /app

# Sync the project into a new environment using Python 3.13 (which is well-supported)
WORKDIR /app
RUN uv sync --locked --python 3.13

CMD ["uv", "run", "start_proxy.py"]
