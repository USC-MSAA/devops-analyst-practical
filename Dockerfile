# devops_practical_dockerfile
FROM python:3.13.3-slim-bookworm  
ARG BUILD_NUMBER
ENV BUILD_NUMBER=$BUILD_NUMBER

USER root

COPY requirements.txt . 

# Fix version of pip
RUN pip install --upgrade pip
# Install Python packages for this assignment
# at top level of directory
RUN pip install --no-cache-dir -r requirements.txt

COPY scripts /scripts/
RUN  chmod -R +x /scripts

# Students will bind mount this directory
WORKDIR /app/ 

# Jupyter port
EXPOSE 7777

CMD ["/bin/bash", "-c", "/scripts/system/start.sh"]