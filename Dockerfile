FROM apache/superset:latest

USER root

    # Installer pip dans le venv + psycopg2-binary
RUN /app/.venv/bin/python -m ensurepip \
    && /app/.venv/bin/python -m pip install --upgrade pip \
    && /app/.venv/bin/pip install --no-cache-dir psycopg2-binary

# Essayez ce chemin alternatif pour pip
RUN python -m pip install --no-cache-dir psycopg2-binary

USER superset