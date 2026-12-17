FROM gcc:13
RUN apt-get update && apt-get install -y make libpqxx-dev libpq-dev
WORKDIR /app
COPY Makefile .
COPY src/main.cpp src/student_validation.hpp src/
RUN make
CMD ["./sis"]
