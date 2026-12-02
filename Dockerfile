# Dockerfile écrit pour `agents deploy`. Il est construit tel quel par la plateforme.
FROM ghcr.io/astral-sh/uv:0.11-debian-slim

# L'agent vérifie les certificats TLS des serveurs Mistral contre les certificats
# CA du système, que l'image de base n'embarque pas.
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# uv installe la version de Python demandée par le projet ; l'image n'a pas besoin
# de la sienne. Elle est placée hors de /root pour que l'utilisateur du worker
# puisse l'exécuter.
ENV UV_COMPILE_BYTECODE=1 \
    UV_PYTHON_INSTALL_DIR=/opt/python \
    PATH="/app/.venv/bin:$PATH"

WORKDIR /app
COPY . .
RUN uv sync --no-dev \
 && useradd --create-home --shell /usr/sbin/nologin agent \
 && chown -R agent:agent /app

# Le worker n'a pas besoin de root.
USER agent

CMD ["agents", "run-worker"]
