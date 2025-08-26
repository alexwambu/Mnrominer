FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    wget curl git build-essential cmake libuv1-dev libssl-dev libhwloc-dev

# Download and build xmrig
RUN git clone https://github.com/xmrig/xmrig.git /xmrig && \
    mkdir /xmrig/build && cd /xmrig/build && \
    cmake .. -DXMRIG_DEPS=scripts/deps && make -j$(nproc)

# Copy config file
COPY config.json /xmrig/config.json

WORKDIR /xmrig
CMD ["./build/xmrig", "--config=config.json"]
