# syntax=docker/dockerfile:1
# =========================================================================
# ia-lab - Laboratorio de agentes para el ramo ISY1102
# Imagen Ubuntu 24.04 con:
#   - opencode (CLI de agentes de programacion)
#   - addyosmani/agent-skills (skills de calidad/ingenieria)
#   - Node.js 20 (runtime de opencode + para ejemplos de aplicacion)
# -------------------------------------------------------------------------
# Uso (desde Windows/macOS/Linux con Docker Desktop):
#   docker compose up -d --build
#   docker compose exec ia-lab bash
# =========================================================================
FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive

# --- Utilitarios base ---
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates curl git unzip vim less jq \
    && rm -rf /var/lib/apt/lists/*

# --- Node.js 20 LTS (opencode y apps requieren node) ---
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

# --- opencode (instalacion global -> /usr/local/bin/opencode) ---
RUN npm install -g opencode-ai \
    && rm -rf /root/.npm

# --- Repositorio de skills addyosmani/agent-skills ---
ENV AGENT_SKILLS_DIR=/opt/agent-skills
RUN git clone --depth 1 https://github.com/addyosmani/agent-skills.git ${AGENT_SKILLS_DIR} \
    && rm -rf ${AGENT_SKILLS_DIR}/.git

# --- Entrypoint: cablea las skills dentro de opencode (ida y vuelta) ---
COPY entrypoint.sh /usr/local/share/entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/share/entrypoint.sh \
    && chmod +x /usr/local/share/entrypoint.sh

ENTRYPOINT ["/usr/local/share/entrypoint.sh"]
CMD ["bash"]
