FROM alpine:3.10@sha256:451eee8bedcb2f029756dc3e9d73bab0e7943c1ac55cff3a4861c52a0fdd3e98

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
