FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        libhts-dev \
        && \
        rm -rf /var/lib/apt/lists/* 

ADD https://github.com/jimmy-penn/grafanc.git#:bin /usr/bin
ADD AncSnpPopAFs.txt /usr/bin/data/AncSnpPopAFs.txt

ENTRYPOINT ["/usr/bin/grafanc"]