# Docker image to use
FROM sloopstash/base:v1.1.1

# Download and extact prometheus
WORKDIR /temp
RUN set -x \
  && wget https://github.com/prometheus/prometheus/releases/download/v2.53.3/prometheus-2.53.3.linux-amd64.tar.gz --quiet \
  && tar -xvzf prometheus-2.53.3.linux-amd64.tar.gz > /dev/null

# complie and install promethus

WORKDIR prometheus-2.53.3.linux-amd64 
RUN set -x \
  && cp prometheus /usr/local/bin \
  && cp promtool /usr/local/bin \

# Create promethus directories

RUN set -x \
  && mkdir /opt/prometheus \
  && mkdir /opt/prometheus/data \
  && mkdir /opt/prometheus/log \
  && mkdir /opt/prometheus/conf \
  && mkdir /opt/prometheus/script \
  && mkdir /opt/prometheus/system \
  && mkdir /opt/prometheus/consoles\
  && mkdir /opt/prometheus/consoles_libraries \
  && touch /opt/prometheus/system/server.pid \
  && touch /opt/prometheus/system/supervisor.ini \
  && ln -s /opt/prometheus/system/supervisor.ini /etc/supervisord.d/prometheus.ini \
  && cp -r consoles/* /opt/prometheus/consoles \
  && cp -r consoles_libraries/* /opt/prometheus/consoles_libraries
  && cd ../ \
  && rm -r prometheus-2.53.3.linux* \
  && history -c

# Set default directory
WORKDIR /opt/prometheus

