# Pull the official Debian-based FreshRSS 1.31.0 image instead of Alpine
FROM freshrss/freshrss:1.31.0
# Set the container clock timezone to UTC
ENV TZ=UTC
# Run background feed updates at minutes 3 and 33 past every hour instead of leaving cron disabled
ENV CRON_MIN=3,33
# Make the web server inside the container listen on all interfaces on port 10000 for Render
ENV LISTEN=0.0.0.0:10000
# Document that the container listens on port 10000
EXPOSE 10000
