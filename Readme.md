# Docker Containers Collection

# Description

In this project, I create Docker containers for various applications.

- **hello_app** — a very simple Python console application  
- **shiny_app** — an application built with the Shiny framework, running as a service  
- **sql_app** — a combination of two containers: one with a database and another with an application that interacts with this database  

Below are useful Docker commands:

# Docker commands

**List of images: **
`docker images`

**Run container:  **
`docker run --rm <name_of_container>`
*Flag --rm automatically remove container once it stops*

## Build one container

**Build: **
`docker build -t <my-hello-app> <dir>`

**From local dir: **
`docker build -t cave-hello-app .`

**Export to file: **

`docker save -o caveimage.tar cave-hello-app`

**Export with compression: **

`docker save cave-hello-app | gzip > caveimage.tar.gz`

**Import: **

`
gunzip caveimage.tar.gz
docker load -i caveimage.tar
`

**Run with port forwarding: **
`docker run -p 8000:8000 shiny-app`

## Grouped containers

***File for building: docker-compose.yml***

`docker compose up`

`docker compose down -v`
`docker compose up`

### Build groupe

`docker compose build`

`docker compose up mariadb` 
`docker compose up app`


`docker compose up -d mariadb`
`docker compose run --rm app`

## Misc system commands
`
docker system df
docker rmi <id>
docker builder prune
docker stats
`


