# use the official kics image as basis image
FROM checkmarx/kics:v2.2.3-debian@sha256:e63d4b44a36efc4b232631fe759aa94fa16d08e82979f6f87ad87a1d8e457abe

WORKDIR /

ENV GITLAB_ACCESS_TOKEN=GITLAB_ACCESS_TOKEN

# copy the requirements.txt, repo_scanner.py, and templates directory to the container
COPY requirements.txt .
COPY repo_scanner.py .
COPY templates ./templates/.

# install python3, python3-venv, and the required python packages in a virtual environment
RUN set -eux; \
  apt-get update && \
  apt-get install -y --no-install-recommends \
  python3=3.11.2-1+b1 \
  python3-venv=3.11.2-1+b1 && \
  apt-get clean all && \
  rm -rf /var/lib/apt/lists/* && \
  python3 -m venv .venv && \
  . .venv/bin/activate && \
  pip install --no-cache-dir -r requirements.txt

# set the entrypoint to run the repo_scanner.py script when the container starts
ENTRYPOINT ["/.venv/bin/python3", "repo_scanner.py"]
