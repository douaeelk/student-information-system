FROM gcc:13
WORKDIR /app
COPY src/main.cpp .
RUN g++ main.cpp -o sis 
CMD ["./sis"]
