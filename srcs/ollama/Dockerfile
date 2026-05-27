FROM  ollama/ollama:0.24.0

WORKDIR /app

COPY ./conf .

RUN chmod +x ./entrypoint.sh

EXPOSE 11434

ENTRYPOINT [ "/app/entrypoint.sh" ]