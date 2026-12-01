ARG ARCH="amd64"
ARG OS="linux"
# We pin the SHA to the default args, may need to revisit this in the future
FROM quay.io/prometheus/busybox-${OS}-${ARCH}:latest@sha256:a851e9241d003db87121bcca8f940a2f88b367d2969955c517a883173360e887

ARG ARCH="amd64"
ARG OS="linux"
COPY ./bin/databricks-exporter /bin/databricks-exporter

EXPOSE      9975
USER        nobody
ENTRYPOINT  [ "/bin/databricks-exporter" ]
