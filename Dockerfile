# 第一阶段：编译阶段
FROM golang:1.20-alpine AS builder

# 设置工作目录
WORKDIR /app

# 复制 go.mod 和 go.sum 文件
COPY go.mod .

# 下载依赖
RUN go mod download

# 复制源代码
COPY . .

# 编译二进制文件，使用静态链接
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o main .

# 第二阶段：运行阶段
FROM alpine:latest

# 设置工作目录
WORKDIR /app

# 从编译阶段复制二进制文件
COPY --from=builder /app/main .

# 暴露端口
EXPOSE 8081

# 运行二进制文件
CMD ["./main"]