FROM golang:1.24-alpine as builder
RUN apk add --no-cache git
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN go build -o create-deploy .

FROM gcr.io/distroless/static:nonroot
WORKDIR /
COPY --from=builder /app/create-deploy .
ENTRYPOINT ["/create-deploy"]
