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

- You can use export of postman collection in [Add_export_of_Postman_collection](./tests/api-test/Bang-image-social-media.postman_collection.json) for testing api.
- This export including some scripts and global variables for avoiding some rework of login, get tokens

## 1.7 More functionalities

### 1.7.1 Notification

[Notification design](./more_functionalities/push-notification/architecture.md)

### 1.7.2 Rate limiting - throttle

# 2. API description 📜

## Check server 👋

#### endpoint

```api
GET api/
```

For example: `localhost:3069/api`

#### Parameters

```json
None
```

#### header

`None`

#### body

`None`

#### response

```json
{
  "status": "success",
  "statusCode": 200,
  "message": "Welcome to server message!",
  "data": "Welcome to airbnb clone!"
}
```

## 2.1 Authentication

### 2.1.1 Signup

#### endpoint

```api
POST api/auth/signup
```

#### Parameters

```json
{
  "email": "user5@gmail.com",
  "password": "pass123",
  "name": "user 5",
  "gender": true
}
```

#### header

`None`

#### body

`None`

#### response

```json
{
  "message": "Email user5@gmail.com already exists",
  "error": "Bad Request",
  "statusCode": 400
}
```

### 2.1.2 Login

#### endpoint

```api
POST api/auth/login
```

#### Parameters

`None`

#### header

`None`

#### body

```json
{
  "email": "user4@gmail.com",
  "password": "pass123"
}
```

#### response

```json
{
  "status": "success",
  "statusCode": 201,
  "message": "Login successfully!!!",
  "data": {
    "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQsImlhdCI6MTc2MDAxNzAzOSwiZXhwIjoxNzYwMTAzNDM5fQ.wC0ubpMMUQEGaUvayh7DnpDBEH30rSvTEEktKKEnwUY",
    "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQsImlhdCI6MTc2MDAxNzAzOSwiZXhwIjoxNzYwMTAzNDM5fQ.ZVLedxI-_02Khc4OCgt2YyyvyOdpGv3of3kdFSPesTc"
  }
}
```

You can use tokens for access protected endpoints.

> [!TIP]
> For reusing tokens, you can use postman script to asign global variable to access protected endpoints.

```javascript
const data = pm.response.json();

pm.globals.set('accessToken', data.data.accessToken);
pm.globals.set('refreshToken', data.data.refreshToken);
```

### 2.1.3 Refesh token

#### endpoint

```api
POST api/auth/refresh-token
```

#### Parameters

`None`

#### header

`None`

#### body

```json
{
  "accessToken": "{{accessToken}}",
  "refreshToken": "{{refreshToken}}"
}
```

#### response

```json
{
  "status": "success",
  "statusCode": 201,
  "message": "Refresh tokens successfully!!!",
  "data": {
    "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQsImlhdCI6MTc2MDAxNzMwMywiZXhwIjoxNzYwMTAzNzAzfQ.gdX7SYwZ-JjZS3Zi04gi3FYhFvkea3iZyTtwqGrjmMc",
    "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQsImlhdCI6MTc2MDAxNzMwMywiZXhwIjoxNzYwMTAzNzAzfQ.hQC-klepxYaDkKmzpmdkcF3IGdHCUChQ6ONYEPeAA6Q"
  }
}
```

> [!TIP]
> You can use the global variables from tokens to reuse them in the body of the refresh token endpoint.

## 2.2 Room

### 2.2.1 Get all rooms

#### endpoint

```api
GET api/phong-thue/
```

#### Parameters

`None`

#### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

#### body

`None`

#### response

```json
{
    "status": "success",
    "statusCode": 200,
    "message": "Get all rooms successfully!",
    "data": [
        {
            "id": 1,
            "ten_phong": "Căn hộ HCM 1",
            "chu_so_huu": 5,
            "khach": 2,
            "phong_ngu": 1,
            "giuong": 1,
            "phong_tam": 1,
            "mo_ta": "Căn hộ tiện nghi trung tâm HCM",
            "gia_tien": 600000,
            "may_giat": true,
            "ban_ui": true,
            "tivi": true,
            "dieu_hoa": true,
            "wifi": true,
            "bep": true,
            "do_xe": false,
            "ho_boi": false,
            "ma_vi_tri": 1
        },
        {
            "id": 2,
            "ten_phong": "Căn hộ HCM 2",
            "chu_so_huu": 5,
            "khach": 4,
            "phong_ngu": 2,
            "giuong": 2,
            "phong_tam": 1,
            "mo_ta": "Căn hộ rộng rãi, gần chợ Bến Thành",
            "gia_tien": 900000,
            "may_giat": true,
            "ban_ui": true,
            "tivi": true,
            "dieu_hoa": true,
            "wifi": true,
            "bep": true,
            "do_xe": true,
            "ho_boi": false,
            "ma_vi_tri": 1
        },
        ...
    ]
}
```

> [!TIP]
> You will get "Permission denied" response from backend. This is due to the fact that the system is applied the permission - role implement. For accessing protected resources, you can workaround by manually change the role of logged-in user to 1 via table plus application. Then comback to other endpoints to check the role functionalities later.

### 2.2.2 Get all rooms with pagination and filters

#### endpoint

```api
GET api/phong-thue/
```

#### Parameters

**_Query_**
| Parameter | Description | Example |
| --------- | ---------------------------------------- | -------------------------------------- |
| page | (int) page number (for pagination) | 2 |
| pageSize | (int) number of items (images) in a page | 4 |
| filtersStringJson | (json) filter to apply for frontend | {"ten_phong": "1"} |

#### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

#### body

`None`

#### response

```json
{
  "status": "success",
  "statusCode": 200,
  "message": "Get all rooms with pagination successfully!",
  "data": {
    "page": 2,
    "pageSize": 2,
    "totalItem": 6,
    "totalPage": 3,
    "items": [
      ...
    ]
  }
}
```

_<span style="color: blue;">"page", "pageSize", "totalItem", "totalPage"</span>_ are parameters for align pagination on front-end site.
