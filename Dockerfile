FROM alpine:latest
RUN apk add --no-cache ca-certificates unzip wget

# Scarichiamo la versione Linux stabile di PocketBase
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v0.39.5/pocketbase_0.39.5_linux_amd64.zip
RUN unzip pocketbase_0.39.5_linux_amd64.zip -d /pb

# Apriamo la porta standard usata dai server cloud
EXPOSE 8080

# Diciamo a PocketBase di accendersi e accettare connessioni da qualsiasi telefono
CMD ["/pb/pocketbase", "serve", "--http=0.0.0.0:8080"]