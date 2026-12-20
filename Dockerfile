FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

RUN apk --update upgrade
RUN apk add --no-cache --update \
    python3 \
  && pip3 install --upgrade pip \
  && pip3 install virtualenv \
  && virtualenv /env

WORKDIR /app
COPY requirements.txt /app/

RUN /env/bin/pip3 install -r requirements.txt

COPY vespa-exporter.py /app/

CMD ["/env/bin/python3", "/app/vespa-exporter.py"]
