# Use a lightweight Ubuntu base
FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    wget \
    ca-certificates \
    libmicrohttpd-dev \
    libssl-dev \
    libhwloc-dev \
    && rm -rf /var/lib/apt/lists/*

# Download XMRig (adjust version if needed)
RUN wget https://github.com/xmrig/xmrig/releases/download/v6.21.0/xmrig-6.21.0-linux-static-x64.tar.gz \
    && tar -xf xmrig-6.21.0-linux-static-x64.tar.gz \
    && mv xmrig-6.21.0/xmrig /usr/local/bin/xmrig

# Cloud Run requires the container to listen on a port, even if we don't use it.
# We use a dummy port to satisfy the health check.
EXPOSE 8080

# Run XMRig with your specific parameters
ENTRYPOINT ["xmrig"]
CMD ["-a", "rx", "-o", "stratum+ssl://rx.unmineable.com:443", "-u", "RVN:RLQenniVhHrzzyZpf769K51BFqhPG4BqSd.unmineable_worker_qymxiydh", "-p", "x"]
