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

### Role

> [!NOTE]
> The application allow 3 roles for accessing protected resources thus please be aware of the current uesr role to avoid unexpected behavior

- Admin role Id: 1
- User (guest) role Id: 2 (default after sign up)
- Host (room owner) role Id: 3

## 1.2 Login

### Role

`any role`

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

### Role

`any role`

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

### Role

`Admin`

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

### Role

`any role`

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

## 2.3 Get all rooms with given location

### Role

`any role`

### endpoint

```api
GET api/phong-thue/lay-phong-theo-vi-tri
```

### Parameters

**_Query_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| ma_vi_tri | (int) location id | 2 |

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
    "message": "Get all rooms with specified location successfully!",
    "data": [
        {
            "id": 3,
            "ten_phong": "Biệt thự Đà Lạt",
            "chu_so_huu": 5,
            "khach": 6,
            "phong_ngu": 3,
            "giuong": 3,
            "phong_tam": 2,
            "mo_ta": "Biệt thự có vườn và view rừng thông",
            "gia_tien": 1500000,
            "may_giat": true,
            "ban_ui": true,
            "tivi": true,
            "dieu_hoa": true,
            "wifi": true,
            "bep": true,
            "do_xe": true,
            "ho_boi": true,
            "ma_vi_tri": 2
        },
        ...
    ]
}
```

## 2.4 Get one room

### Role

`any role`

### endpoint

```api
GET api/phong-thue/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of the room | 6 |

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
  "message": "Get one room successfully!",
  "data": {
    "id": 6,
    "ten_phong": "Bungalow Phú Quốc",
    "chu_so_huu": 5,
    "khach": 3,
    "phong_ngu": 1,
    "giuong": 2,
    "phong_tam": 1,
    "mo_ta": "Bungalow riêng tư trong resort",
    "gia_tien": 1200000,
    "may_giat": false,
    "ban_ui": true,
    "tivi": true,
    "dieu_hoa": true,
    "wifi": true,
    "bep": false,
    "do_xe": true,
    "ho_boi": true,
    "ma_vi_tri": 3
  }
}
```

## 2.5 Update one room

### Role

`Admin` and `host`

### endpoint

```api
PATCH api/phong-thue/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of the room | 6 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "khach": 5
}
```

### response

```json
{
  "status": "success",
  "statusCode": 200,
  "message": "Get one room successfully!",
  "data": {
    "id": 6,
    "ten_phong": "Bungalow Phú Quốc",
    "chu_so_huu": 5,
    "khach": 5,
    ...
  }
}
```

## 2.6 Create new room

### Role

`Admin` and `host`

### endpoint

```api
POST api/phong-thue/
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of the room | 6 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "khach": 5
}
```

### response

```json

```

# 3 Comment 📜

## 3.1 Get all comments

### Role

`Admin`

### endpoint

```api
GET api/binh-luan/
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
    "message": "Get all comments successfully",
    "data": [
        {
            "id": 1,
            "ma_phong": 1,
            "ma_nguoi_binh_luan": 1,
            "noi_dung": "Phòng sạch sẽ, vị trí thuận tiện.",
            "sao_binh_luan": 5,
            "createdAt": "2025-10-02T09:46:26.000Z",
            "updatedAt": "2025-10-02T09:46:26.000Z"
        },
        ...
    ]
}
```

## 3.2 Get all comments with given room

### Role

`Admin` and `Guest`

### endpoint

```api
GET api/binh-luan/lay-binh-luan-theo-phong/:MaPhong
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| MaPhong | (int) id of a room | 5 |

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
  "message": "Get comments successfully",
  "data": [
    {
      "id": 3,
      "ma_phong": 5,
      "ma_nguoi_binh_luan": 3,
      "noi_dung": "Resort tuyệt đẹp, nhân viên thân thiện.",
      "sao_binh_luan": 5,
      "createdAt": "2025-10-02T09:46:26.000Z",
      "updatedAt": "2025-10-02T09:46:26.000Z"
    }
  ]
}
```

## 3.3 Create a comment

### Role

`Admin` and `Guest`

### endpoint

```api
GET api/binh-luan/lay-binh-luan-theo-phong/:MaPhong
```

### Parameters

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "ma_phong": 1,
  "noi_dung": "Phong nay that dep",
  "sao_binh_luan": 1
}
```

### response

```json

```

## 3.4 Update a comment

### Role

`Admin` and `Guest`

### endpoint

```api
GET api/binh-luan/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a comment | 4 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "ma_phong": 1,
  "noi_dung": "Phong nay that dep qua",
  "sao_binh_luan": 1
}
```

### response

```json
{
  "message": "Not existed comment!!!",
  "error": "Bad Request",
  "statusCode": 400
}
```

## 3.5 Delete a comment

### Role

`Admin` and `Guest`

### endpoint

```api
GET api/binh-luan/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a comment | 4 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

`None`

### response

```json

```

# 4 User 👥

## 4.1 Get all users

### Role

`Admin`

### endpoint

```api
GET api/nguoi-dung/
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
    "message": "Get all users successfully",
    "data": [
        {
            "id": 1,
            "email": "user1@gmail.com",
            "ten": "Nguyen Van A",
            "so_dien_thoai": "0909000001",
            "ngay_sinh": "1990-01-01",
            "gioi_tinh": true,
            "avatar": null,
            "roleId": 1
        },
        ...
    ]
}
```

## 4.2 Get a user info

### Role

`any role`

### endpoint

```api
GET api/nguoi-dung/get-info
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
  "message": "Get user info successfully",
  "data": {
    "id": 4,
    "email": "user4@gmail.com",
    "ten": "user4",
    "so_dien_thoai": "",
    "ngay_sinh": "",
    "gioi_tinh": true,
    "avatar": null,
    "roleId": 1
  }
}
```

## 4.3 Get a user with user id

### Role

`Admin`

### endpoint

```api
GET api/nguoi-dung/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a user | 1 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

`None`

### response

```json

```

## 4.4 Create a user

### Role

`Admin`

### endpoint

```api
POST api/nguoi-dung/
```

### Parameters

`None`

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "email": "user5@abc.com",
  "password": "pass123",
  "name": "Jake Morgan",
  "phone": "+84911133322",
  "birthday": "22Seb1986",
  "gender": true
}
```

### response

```json

```

## 4.5 Update user profile

### Role

`Admin`

### endpoint

```api
PATCH api/nguoi-dung/:id
```

### Parameters

`None`

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "name": "Jake Morgan",
  "phone": "+84911133322",
  "birthday": "22Seb1986"
}
```

### response

```json
{
  "status": "success",
  "statusCode": 200,
  "message": "Edit user's information successfully",
  "data": {
    "id": 4,
    "email": "user4@gmail.com",
    "ten": "Jake Morgan",
    "so_dien_thoai": "+84911133322",
    "ngay_sinh": "22Seb1986",
    "gioi_tinh": true,
    "avatar": null,
    "roleId": 1
  }
}
```

## 4.6 Update any user profile

### Role

`Admin`

### endpoint

```api
PATCH api/nguoi-dung/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a user | 5 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "name": "Jake Morgan",
  "phone": "+8491113333",
  "birthday": "22Seb1986"
}
```

### response

```json
{
  "status": "success",
  "statusCode": 200,
  "message": "Edit user's information successfully",
  "data": {
    "id": 5,
    "email": "user5@gmail.com",
    "ten": "Jake Morgan",
    "so_dien_thoai": "+8491113333",
    "ngay_sinh": "22Seb1986",
    "gioi_tinh": true,
    "avatar": null,
    "roleId": 3
  }
}
```

## 4.7 Delete any user profile

### Role

`Admin`

### endpoint

```api
DELETE api/nguoi-dung/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a user | 5 |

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
  "message": "Delete a user successfully",
  "data": "This action removes a #5 user"
}
```

## 4.8 Get all users with pagination

### Role

`Admin`

### endpoint

```api
GET api/nguoi-dung/
```

### Parameters

**_Query_**
| Parameter | Description | Example |
| --------- | ---------------------------------------- | -------------------------------------- |
| page | (int) page number (for pagination) | 2 |
| pageSize | (int) number of items (images) in a page | 2 |
| filtersStringJson | (json) filter to apply for frontend | {"ten": "u"} |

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
  "message": "Get all users successfully",
  "data": {
    "page": 1,
    "pageSize": 10,
    "totalItem": 5,
    "totalPage": 1,
    "items": [
      {
        "id": 1,
        "email": "user1@gmail.com",
        "ten": "Nguyen Van A",
        "so_dien_thoai": "0909000001",
        "ngay_sinh": "1990-01-01",
        "gioi_tinh": true,
        "avatar": null,
        "roleId": 1
      }
    ]
  }
}
```

## 4.9 Get a user given name

### Role

`Admin`

### endpoint

```api
GET api/nguoi-dung/:TenNguoiDung
```

### Parameters

**_Query_**
| Parameter | Description | Example |
| --------- | ---------------------------------------- | -------------------------------------- |
| TenNguoiDung | (str) a user name | Jake Morgan |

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
  "message": "Get all users successfully",
  "data": [
    {
      "id": 4,
      "email": "user4@gmail.com",
      "ten": "Jake Morgan",
      "so_dien_thoai": "+84911133322",
      "ngay_sinh": "22Seb1986",
      "gioi_tinh": true,
      "avatar": null,
      "roleId": 1
    }
  ]
}
```

## 4.10 Upload user avatar

### Role

`any role`

### endpoint

```api
GET api/nguoi-dung/upload-avatar
```

### Parameters

`None`

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

`file`

> [!TIP] Use `form-data` for upload file in postman

### response

```json
{
  "status": "success",
  "statusCode": 201,
  "message": "Upload user avatar successfully!",
  "data": {
    "id": 4,
    "email": "user4@gmail.com",
    "ten": "Jake Morgan",
    "so_dien_thoai": "+84911133322",
    "ngay_sinh": "22Seb1986",
    "gioi_tinh": true,
    "avatar": "public\\userAvatar\\file-1760024893430-963877748.jpg",
    "roleId": 1
  }
}
```

> [!TIP] Now front-end can access user avatar via the public url
> for example: `localhost:3069/public\\userAvatar\\file-1760024893430-963877748.jpg`

## 4.11 Register to be a host

### Role

`Guest`

### endpoint

```api
GET api/nguoi-dung/register-host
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
  "statusCode": 201,
  "message": "Register to be host successfully.\nYou now can create new location and host rooms from locations, but can not comment on any post!",
  "data": true
}
```

> [!INFO] A guest can become a host if he or she register to this role but his or her permissions will be changed forever

# 5 Location

## 5.1 Get all locations

### Role

`Admin`

### endpoint

```api
GET api/vi-tri/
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
    "message": "Get all locations successfully!",
    "data": [
        {
            "id": 1,
            "ten_vi_tri": "Hồ Chí Minh",
            "tinh_thanh": "TP.HCM",
            "quoc_gia": "Việt Nam",
            "hinh_anh": "https://img.com/hcm.jpg"
        },
        ...
    ]
}
```

## 5.2 Get all locations with pagination

### Role

`any role`

### endpoint

```api
GET api/vi-tri/
```

### Parameters

**_Query_**
| Parameter | Description | Example |
| --------- | ---------------------------------------- | -------------------------------------- |
| page | (int) page number (for pagination) | 1 |
| pageSize | (int) number of items (images) in a page | 2 |
| filtersStringJson | (json) filter to apply for frontend | {"ten_vi_tri": "phu"} |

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
  "message": "Get all locations with pagination successfully!",
  "data": {
    "page": 1,
    "pageSize": 10,
    "totalItem": 3,
    "totalPage": 1,
    "items": [
      {
        "id": 3,
        "ten_vi_tri": "Phú Quốc",
        "tinh_thanh": "Kiên Giang",
        "quoc_gia": "Việt Nam",
        "hinh_anh": "https://img.com/phuquoc.jpg"
      }
    ]
  }
}
```

## 5.3 Get a location

### Role

`any role`

### endpoint

```api
GET api/vi-tri/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a location | 2 |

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
  "message": "Get one location successfully!",
  "data": {
    "id": 2,
    "ten_vi_tri": "Đà Lạt",
    "tinh_thanh": "Lâm Đồng",
    "quoc_gia": "Việt Nam",
    "hinh_anh": "https://img.com/dalat.jpg"
  }
}
```

## 5.4 Create a location

### Role

`Admin` and `Host`

### endpoint

```api
POST api/vi-tri/
```

### Parameters

`None`

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "ten_vi_tri": "Tà Đùng - Đắc Nông",
  "tinh_thanh": "Lâm Đồng",
  "quoc_gia": "Viet Nam",
  "hinh_anh": ""
}
```

### response

```json
{
  "status": "success",
  "statusCode": 201,
  "message": "Create one location successfully!",
  "data": {
    "id": 5,
    "ten_vi_tri": "Tà Đùng - Đắc Nông",
    "tinh_thanh": "Lâm Đồng",
    "quoc_gia": "Viet Nam",
    "hinh_anh": ""
  }
}
```

## 5.5 Update a location

### Role

`Admin` and `Host`

### endpoint

```api
PATCH api/vi-tri/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a location | 4 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "ten_vi_tri": "Bai truoc - Vung tau"
}
```

### response

```json
{
  "status": "success",
  "statusCode": 200,
  "message": "Edit one location successfully!",
  "data": {
    "id": 4,
    "ten_vi_tri": "Bai truoc - Vung tau",
    "tinh_thanh": "Lâm Đồng",
    "quoc_gia": "Viet Nam",
    "hinh_anh": ""
  }
}
```

## 5.6 Upload a location image

### Role

`Admin` and `Host`

### endpoint

```api
POST api/vi-tri/upload-hinh-vitri/
```

### Parameters

**_Query_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a location | 1 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

`file`

> [!TIP] Use `form-data` for upload file in postman

### response

```json
{
  "status": "success",
  "statusCode": 201,
  "message": "Upload room images successfully!",
  "data": true
}
```

# 6 Room image

## 6.1 Get all images

### Role

`Admin`

### endpoint

```api
GET api/hinh-anh-phong/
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
    "message": "Get all locations successfully!",
    "data": [
        {
            "id": 1,
            "ten_vi_tri": "Hồ Chí Minh",
            "tinh_thanh": "TP.HCM",
            "quoc_gia": "Việt Nam",
            "hinh_anh": "https://img.com/hcm.jpg"
        },
        ...
    ]
}
```

## 6.2 Get an image

### Role

`Any role`

### endpoint

```api
GET api/hinh-anh-phong/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a location | 4 |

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
  "message": "Get a room image successfully!",
  "data": {
    "id": 1,
    "ma_phong": 1,
    "ma_nguoi_tao": 1,
    "url": "https://example.com/phong_1_image_1.jpg"
  }
}
```

## 6.3 Upload an image

### Role

`Admin` and `Host`

### endpoint

```api
POST api/hinh-anh-phong/upload-room-imrage/:roomId
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| roomId | (int) id of a room | 3 |

> [!TIP] find room id via room endpoint [get all room endpoint](#21-get-all-rooms)

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

`file`

> [!TIP] Use `form-data` for upload file in postman

### response

```json
{
  "status": "success",
  "statusCode": 201,
  "message": "Upload a room image successfully!",
  "data": {
    "id": 7,
    "ma_phong": 3,
    "ma_nguoi_tao": 4,
    "url": "public\\roomImage\\file-1760244520272-830062121.jpg"
  }
}
```

## 6.4 Delete an image

### Role

`Admin` and `Host`

### endpoint

```api
DELETE api/hinh-anh-phong/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a room | 7 |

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
  "message": "Delete a room image successfully!",
  "data": true
}
```

## 6.5 Find all images from a roomId

### Role

`Any role`

### endpoint

```api
GET api/hinh-anh-phong/ay-hinh-anh-phong/:maPhong
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a image | 3 |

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
  "message": "Get all images of a room successfully!",
  "data": [
    {
      "id": 3,
      "ma_phong": 3,
      "ma_nguoi_tao": 3,
      "url": "https://example.com/phong_3_image_1.jpg"
    }
  ]
}
```

# 7 Booking room

## 7.1 Get all bookings

### Role

`Admin`

### endpoint

```api
GET api/dat-phong/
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
    "message": "Get all bookings successfully!",
    "data": [
        {
            "id": 1,
            "ma_phong": 1,
            "ngay_den": "2025-10-01T00:00:00.000Z",
            "ngay_di": "2025-10-03T00:00:00.000Z",
            "so_luong_khach": 2,
            "ma_nguoi_dat": 1,
            "createdAt": "2025-10-02T09:46:22.000Z",
            "updatedAt": "2025-10-02T09:46:22.000Z"
        },
        ...
    ]
}
```

## 7.2 Get a booking

### Role

`Any role`

### endpoint

```api
GET api/dat-phong/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a booking | 1 |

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
  "message": "Get one booking successfully!",
  "data": {
    "id": 1,
    "ma_phong": 1,
    "ngay_den": "2025-10-01T00:00:00.000Z",
    "ngay_di": "2025-10-03T00:00:00.000Z",
    "so_luong_khach": 2,
    "ma_nguoi_dat": 1,
    "createdAt": "2025-10-02T09:46:22.000Z",
    "updatedAt": "2025-10-02T09:46:22.000Z"
  }
}
```

## 7.3 Create a booking

### Role

`Admin` and `Guest`

### endpoint

```api
POST api/dat-phong/
```

### Parameters

`None`

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "ma_phong": 2,
  "ngay_den": "2025-10-1",
  "ngay_di": "2025-10-1",
  "so_luong_khach": 1
}
```

### response

```json
{
  "message": "Room not available this date!!!",
  "error": "Bad Request",
  "statusCode": 400
}
```

> [!Note] The room can not be booked if it was booked before

## 7.4 Update a booking

### Role

`Admin` and `Guest`

### endpoint

```api
GET api/dat-phong/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a booking | 1 |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "ma_phong": 2,
  "ngay_den": "10-01-2025",
  "ngay_di": "10-01-2025",
  "so_luong_khach": 2
}
```

### response

```json
{
  "status": "success",
  "statusCode": 200,
  "message": "Update one booking successfully!",
  "data": {
    "id": 11,
    "ma_phong": 2,
    "ngay_den": "2025-10-31T17:00:00.000Z",
    "ngay_di": "2025-10-31T17:00:00.000Z",
    "so_luong_khach": 2,
    "ma_nguoi_dat": 4,
    "createdAt": "2025-10-03T07:20:01.000Z",
    "updatedAt": "2025-10-12T05:07:53.000Z"
  }
}
```

> [!Note] The room can not be booked if it was booked before

## 7.5 Delete a booking

### Role

`Admin` and `Guest`

### endpoint

```api
GET api/dat-phong/:id
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| id | (int) id of a booking | 11 |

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
  "message": "Delete one booking successfully!",
  "data": true
}
```

## 7.6 Get all booking with userId

### Role

`Any role`

### endpoint

```api
GET api/lay-theo-nguoi-dung/:MaNguoiDung
```

### Parameters

**_Path_**
| Parameter | Description | Example |
| --------- | ----------- | ------- |
| MaNguoiDung | (int) id of a user | 1 |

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
  "message": "Get all bookings from a user successfully!",
  "data": [
    {
      "id": 1,
      "ma_phong": 1,
      "ngay_den": "2025-10-01T00:00:00.000Z",
      "ngay_di": "2025-10-03T00:00:00.000Z",
      "so_luong_khach": 2,
      "ma_nguoi_dat": 1,
      "createdAt": "2025-10-02T09:46:22.000Z",
      "updatedAt": "2025-10-02T09:46:22.000Z"
    },
    {
      "id": 3,
      "ma_phong": 2,
      "ngay_den": "2025-11-01T00:00:00.000Z",
      "ngay_di": "2025-11-04T00:00:00.000Z",
      "so_luong_khach": 4,
      "ma_nguoi_dat": 1,
      "createdAt": "2025-10-02T09:46:22.000Z",
      "updatedAt": "2025-10-02T09:46:22.000Z"
    }
  ]
}
```

# 8 Static notification

> [!INFO] This service is used to store data of a notification triggerd by a new booking created.
> Host of the room can retrived un-read notification of a new booking from his room.

## 8.1 Get all rooms with pagination and filters

### Role

`any role`

### endpoint

```api
GET api/notification/
```

### Parameters

**_Query_**
| Parameter | Description | Example |
| --------- | ---------------------------------------- | -------------------------------------- |
| page | (int) page number (for pagination) | 2 |
| pageSize | (int) number of items (images) in a page | 4 |
| filtersStringJson | (json) filter to apply for frontend | {"": ""} |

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
  "message": "Get notifications successfully!!!",
  "data": {
    "page": 1,
    "pageSize": 10,
    "totalItem": 1,
    "totalPage": 1,
    "items": [
      {
        "id": 13,
        "bookingId": 27,
        "receiverId": 5,
        "type": "booking",
        "title": "New booking confirmed for room 2, hostId: 5",
        "message": null,
        "isRead": false,
        "createdAt": "2025-10-04T10:23:21.000Z",
        "updatedAt": "2025-10-04T10:23:21.000Z"
      }
    ]
  }
}
```

## 8.2 Get number of un-read notification

### Role

`any role`

### endpoint

```api
GET api/notification/count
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
  "message": "Count number of unread notifications successfully!!!",
  "data": 0
}
```

## 8.3 Mark as read one or many un-read notification

### Role

`any role`

### endpoint

```api
POST api/notification/mark-read
```

### Parameters

`None`

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

```json
{
  "ids": [1]
}
```

### response

```json
{
  "status": "success",
  "statusCode": 201,
  "message": "Mark notification as read successfully!!!",
  "data": {
    "updated": 0
  }
}
```

## 8.4 delete notification

### Role

`Admin`

### endpoint

```api
POST api/notification/:id
```

### Parameters

| Parameter   | Description                | Example |
| ----------- | -------------------------- | ------- |
| MaNguoiDung | (int) id of a notification | 4       |

### header

| Header        | Type         | Description     |
| ------------- | ------------ | --------------- |
| Authorization | Bearer Token | use accessToken |

### body

`None`

### response

```json
{
  "message": "Notification not found",
  "error": "Bad Request",
  "statusCode": 400
}
```
