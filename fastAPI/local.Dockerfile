# syntax=docker/dockerfile:1

# ================================================================
# Build stage
# ================================================================
FROM python:3.13-slim-bookworm as builder

RUN pip install --prefix=/install 'fastapi[standard]'


# ================================================================
# Runtime stage
# ================================================================
FROM python:3.13-slim-bookworm as runtime

ARG CONTAINER_USER=appuser

RUN useradd -m $CONTAINER_USER

WORKDIR /usr/src/app

COPY --from=builder --chown=$CONTAINER_USER:$CONTAINER_USER /install /home/$CONTAINER_USER/.local

RUN apt-get update -y && apt-get install --no-install-recommends -y \ 
  git \
  # for git
  openssh-client \
  # for Git editor
  vim \
  # for handle Linux signals
  dumb-init

USER $CONTAINER_USER

ENTRYPOINT ["/usr/bin/dumb-init", "--"]

CMD [ "python" ]