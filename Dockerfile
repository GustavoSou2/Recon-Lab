FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    curl \
    wget \
    git \
    vim \
    jq \
    unzip \
    python3 \
    python3-pip \
    golang-go \
    gcc \
    make \
    tmux \
    fzf \
    ripgrep \
    dnsutils \
    net-tools \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

ENV GOPATH=/root/go
ENV PATH=$PATH:/root/go/bin

RUN go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
RUN go install github.com/owasp-amass/amass/v4/...@master
RUN go install github.com/tomnomnom/assetfinder@latest

RUN go install github.com/lc/gau/v2/cmd/gau@latest
RUN go install github.com/tomnomnom/waybackurls@latest
RUN go install github.com/projectdiscovery/katana/cmd/katana@latest
RUN go install github.com/hakluke/hakrawler@latest

RUN go install github.com/projectdiscovery/httpx/cmd/httpx@latest

RUN go install github.com/tomnomnom/gf@latest
RUN go install github.com/tomnomnom/qsreplace@latest
RUN go install github.com/tomnomnom/unfurl@latest

RUN go install github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest
RUN go install github.com/ffuf/ffuf/v2@latest
RUN go install github.com/hahwul/dalfox/v2@latest

RUN pip3 install sqlmap

WORKDIR /workspace

CMD ["/bin/bash"]