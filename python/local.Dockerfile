FROM python:3.13-slim-bookworm

WORKDIR /usr/src/app

RUN useradd -m appuser

RUN apt-get update -y && apt-get install --no-install-recommends -y \ 
  git \
  # for git
  openssh-client \
  # for Git editor
  vim \
  # for handle Linux signals
  dumb-init

USER appuser

ENTRYPOINT ["/usr/bin/dumb-init", "--"]

CMD [ "python" ]