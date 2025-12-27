#!/bin/bash
docker rm -f staticweb
docker run -dit \
    --name staticweb \
    -p 8888:80 \
    staticweb:1.0
