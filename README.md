# node51_final_project_airbnb

The application for booking rooms in areas.

# 1. Set up 🧑‍🔧

## 1.1 Resource requried 💻

- Docker and mysql image
- Visual studio code
- At least 500 MB disk for image storage

## 1.2 Database info 🧳

### 1.2.1 Technology

- This app uses mysql database containerized in docker image with port `3307:3306`. The port `3307` is recommended, you can change `3307` to other port in property `DATABASE_URL` of the `.env` file.
- ORM for this app is prisma, please check the dependencies to check the version of that [dependency](package.json)

### 1.2.2 Approach

- Database first is the way this app established, tables are created before app models.

- Tables for this app are created by [db.sql](./db/airbnb_db_authorization.sql)

## 1.3 .env 🪙

```properties
PORT=3069
DATABASE_URL=mysql://root:1234@127.0.0.1:3307/db_airbnb
ACCESS_TOKEN_SECRET=ACCESS_TOKEN_SECRET
REFRESH_TOKEN_SECRET=REFRESH_TOKEN_SECRET
ACCESS_TOKEN_EXPIRES=1d
REFRESH_TOKEN_EXPIRES=1d
WEBSOCKET_SECRET=WEBSOCKET_SECRET
DOMAIN_BE=localhost:3069
```

> [!NOTE]
>
> - `YourDataBaseName` MUST match the created one in the [db.sql](./db/airbnb_db_authorization.sql)

> - `ACCESS_TOKEN_EXPIRED_IN` and `REFRESH_TOKEN_EXPIRED_IN` can be `1m` or `1h`, etc. but `1d` is recommend for testing purpose.

## 1.4. Docker setup 🐳

- Mysql image:

```terminal
docker run --name mysql-image-name -e MYSQL_ROOT_PASSWORD=YourDataBasePassword -d -p 3307:3306 mysql
```

> [!NOTE]
> Change the password of this command to your expected password, and keep it secret, you don't want to loose it 😊.

There is also the docker compose file and the docker file for build back-end image, you can use that for build the image and running back-end and database as one time starting docker.

### 1.4.1 Run compose command

```bash
docker compose up -d
```

### 1.4.2 Import db

You can import a db file I created in the [data base export folder](./db/db_airbnb_export.sql) into table plus with the same port as mented in [docker setup](#14-docker-setup-).

### 1.4.3 Start Back-end

Start the back-end again, because it will stop after docker composing finishes, due to missing database.

```bash
docker start docker_container_id
```

### 1.4.4 Check backend working

- You can use docker command to check the back-end state

```bash
docker ps -a
```

and see if the container `con-be_airbnb` is running.

- You can use the api link to check if the back-end is working `http://localhost:3070/api-docs`

## 1.5 BackEnd app 🚀

### 1.5.1 General set up

#### install nodemodules

```bash
npm i
npm i -g @nestjs/cli
```

#### run backend app

```terminal
npm run start:dev
```

> [!NOTE]
> Protected endpoints need authorization to access data, thus please get accessToken first in auth service.

### 1.5.2 Prisma setup

#### init prisma (run once)

> [!NOTE]
> Only run this after setup backend

```terminal
npx prisma init
```

#### pull data from database by prisma

```terminal
npm run prisma
```

> [!NOTE]
> Re-run this if you have any change for tables' columns.

## 1.6 Test (manually)

- You can use export of postman collection in [Add_export_of_Postman_collection](./test/api/final_project_node51.postman_collection.json) for testing api.
- This export including some scripts and global variables for avoiding some rework of login, get tokens

## 1.7 More functionalities

### 1.7.1 Notification

[Notification design](./more_functionalities/push-notification/architecture.md)

### 1.7.2 Rate limiting - throttle

# 2. API description 📜

Please visit the [API document](./documents/endpoints.md)

# 3. Open Api - swagger

Please visit the page: `localhost:3069/api-docs`
