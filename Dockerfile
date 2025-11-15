FROM ubuntu:latest
WORKDIR /app
COPY netdiag.sh /app/netdiag.sh
RUN apt-get update
RUN apt-get install -y iputils-ping
RUN apt-get install -y curl
RUN apt-get install -y traceroute
RUN apt-get install -y netcat-traditional
RUN apt-get install -y nmap
RUN rm -rf /var/lib/apt/lists/*

RUN chmod +x /app/netdiag.sh
ENTRYPOINT ["/app/netdiag.sh"]
