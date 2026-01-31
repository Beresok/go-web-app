FROM public.ecr.aws/docker/library/golang:1.25-alpine3.22 as builder
WORKDIR /work
COPY go.mod .
#COPY go.sum .

RUN go mod download
COPY . .
#RUN go build -o migration ./database/migrations/main.go
RUN go build -o app main.go

FROM public.ecr.aws/docker/library/alpine:3.22
WORKDIR /app

#COPY --from=builder /work/database ./
#COPY --from=builder /work/migration ./migrations
#COPY --from=builder /work/app .
COPY --from=builder /work/ .
#COPY --from=builder /work/tmp/templates ./tmp/templates

EXPOSE ${APP_PORT}

CMD ["./app"]