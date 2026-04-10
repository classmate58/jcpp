# Use GCC compiler image
FROM gcc:13

WORKDIR /app

# Copy source
COPY hello.cpp .

# Compile
RUN g++ hello.cpp -o hello

# Run
CMD ["./hello"]
