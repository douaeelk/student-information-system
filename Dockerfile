FROM gcc:13
RUN apt-get update && apt-get install -y libpqxx-dev libpq-dev
WORKDIR /app
COPY src/main.cpp .
RUN g++ main.cpp -o sis -lpqxx -lpq
CMD ["./sis"]
