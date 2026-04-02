FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        libhts-dev \
        && \
        rm -rf /var/lib/apt/lists/* 

ADD https://github.com/jimmy-penn/grafanc.git#:bin /usr/bin
ADD --unpack=true https://github.com/jimmy-penn/grafanc/raw/refs/heads/master/cpp/data/AncSnpPopAFs.txt.gz /usr/bin/data/AncSnpPopAFs.txt

ENTRYPOINT ["/usr/bin/grafanc"]