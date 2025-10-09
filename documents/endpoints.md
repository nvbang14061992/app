# Check server 👋

### endpoint

```api
GET api/
```

For example: `localhost:3069/api`

### Parameters

```json
None
```

### header

`None`

### body

`None`

### response

```json
{
  "status": "success",
  "statusCode": 200,
  "message": "Welcome to server message!",
  "data": "Welcome to airbnb clone!"
}
```

# 1 Authentication 🔐

## 1.1 Signup

### endpoint

```api
POST api/auth/signup
```

### Parameters

```json
{
  "email": "user5@gmail.com",
  "password": "pass123",
  "name": "user 5",
  "gender": true
}
```

### header

`None`

### body

`None`

### response

```json
{
  "message": "Email user5@gmail.com already exists",
  "error": "Bad Request",
  "statusCode": 400
}
```

## 1.2 Login

### endpoint

```api
POST api/auth/login
```

### Parameters

`None`

### header

`None`

### body

```json
{
  "email": "user4@gmail.com",
  "password": "pass123"
}
```

### response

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

## 1.3 Refesh token

### endpoint

```api
POST api/auth/refresh-token
```

### Parameters

`None`

### header

`None`

### body

```json
{
  "accessToken": "{{accessToken}}",
  "refreshToken": "{{refreshToken}}"
}
```

### response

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

# 2 Room 🏨

## 2.1 Get all rooms

### endpoint

```api
GET api/phong-thue/
```

### Parameters

`None`

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

`None`

### response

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
> You will get "Permission denied" response from backend. This is due to the fact that the system is applied the permission - role implement. For accessing protected resources, you can workaround by manually change the role of logged-in user to 1, Admin role, via table plus application. Then comback to other endpoints to check the role functionalities later.

## 2.2 Get all rooms with pagination and filters

### endpoint

```api
GET api/phong-thue/
```

### Parameters

**_Query_**
| Parameter | Description | Example |
| --------- | ---------------------------------------- | -------------------------------------- |
| page | (int) page number (for pagination) | 2 |
| pageSize | (int) number of items (images) in a page | 4 |
| filtersStringJson | (json) filter to apply for frontend | {"ten_phong": "1"} |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

`None`

### response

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
