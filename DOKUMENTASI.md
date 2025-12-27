# Dokumentasi Menjalankan Docker Images (Case 1-5)


## Case 1: Apache Web Server dengan PHP

**Komponen:** Alpine 3.9, Apache2, PHP7, Supervisor | **Port:** 9999:80

### Langkah Menjalankan

#### 1. Build Docker Image
Navigasi ke direktori platform:
```bash
cd case1/platform
bash build.sh
```

**Perintah yang dijalankan:**
```bash
docker build -t mywebserver:1.0 .
```

#### 2. Run Container
Navigasi ke direktori runcontainer:
```bash
cd ../runcontainer
bash run-mywebserver.sh
```

**Perintah yang dijalankan:**
```bash
docker rm -f mywebserver
docker run \
    -dit \
    --name mywebserver \
    -p 9999:80 \
    -v $(pwd)/html:/var/www/localhost/htdocs/ \
    mywebserver:1.0
```

### Screenshot
![Build & Run](screenshots/case1/01-build.png)
![Browser](screenshots/case1/04-browser.png)
---

## Case 2: Linux Desktop dengan VNC

**Komponen:** Alpine 3.18, Openbox, Firefox, noVNC | **Port:** 12111:5910, 11111:11111 | **User:** user1/user1qwerty

### Langkah Menjalankan

#### 1. Build Docker Image
Navigasi ke direktori platform:
```bash
cd case2/platform
bash build.sh
```

**Perintah yang dijalankan:**
```bash
BUILDKIT=1 docker build -t mylinux:1.0 .
```

#### 2. Run Container
Navigasi ke direktori runcontainer:
```bash
cd ../runcontainer
bash run-mylinux.sh
```

**Perintah yang dijalankan:**
```bash
docker rm -f mylinux
docker run \
    -dit \
    --name mylinux \
    -p 12111:5910 \
    -p 11111:11111 \
    mylinux:1.0
```

#### 3. Verifikasi
- Buka browser dan akses: `http://localhost:11111`
- Klik "Connect" untuk terhubung ke desktop
- Cek status container: `docker ps | grep mylinux`

### Screenshot
![Build & Run](screenshots/case2/01-build.png)
![noVNC Desktop](screenshots/case2/05-desktop.png)

---

## Case 3: Nginx Web Server (Build dari Case 1)

**Komponen:** Nginx 1.15.12-alpine | **Port:** 9999:80 | **Build context:** case1/

### Langkah Menjalankan

#### 1. Build Docker Image
Navigasi ke direktori case3:
```bash
cd case3
bash build.sh
```

**Perintah yang dijalankan:**
```bash
docker build -t mywebserver:2.0 -f Dockerfile case1/
```

**Catatan**: Build context menggunakan direktori case1/

#### 2. Run Container
Jalankan script run-server.sh:
```bash
bash run-server.sh
```

**Perintah yang dijalankan:**
```bash
docker rm -f webserver2
docker run -dit \
    --name webserver2 \
    -p 9999:80 \
    mywebserver:2.0
```

#### 3. Verifikasi
- Buka browser dan akses: `http://localhost:9999`
- Cek status container: `docker ps | grep webserver2`
- Cek logs: `docker logs webserver2`

### Screenshot
![Build & Run](screenshots/case3/01-build.png)
![Browser](screenshots/case3/04-browser.png)

---

## Case 4: Nginx dengan PHP-FPM

**Komponen:** Nginx 1.15.12-alpine, PHP7-FPM, Supervisor | **Port:** 9999:80

### Langkah Menjalankan

#### 1. Build Docker Image
Navigasi ke direktori case4:
```bash
cd case4
bash build.sh
```

**Perintah yang dijalankan:**
```bash
docker build -t mywebserver:2.1 -f Dockerfile .
```

#### 2. Run Container
Jalankan script run-server.sh:
```bash
bash run-server.sh
```

**Perintah yang dijalankan:**
```bash
docker rm -f webserver2
docker run -dit \
    --name webserver2 \
    -p 9999:80 \
    mywebserver:2.1
```

#### 3. Verifikasi
- Buka browser dan akses: `http://localhost:9999`
- Test PHP dengan akses: `http://localhost:9999/test.php`
- Cek status container: `docker ps | grep webserver2`
- Cek logs: `docker logs webserver2`

### Screenshot
![Build & Run](screenshots/case4/01-build.png)
![Browser](screenshots/case3/04-browser-home.png)
![PHP Test](screenshots/case4/05-php-test.png)


---

## Case 5: Simple Static Website

**Komponen:** Nginx Alpine, Static HTML | **Port:** 8888:80

### Langkah Menjalankan

#### 1. Build Docker Image
Navigasi ke direktori case5:
```bash
cd case5
bash build.sh
```

**Perintah yang dijalankan:**
```bash
docker build -t staticweb:1.0 .
```

#### 2. Run Container
Jalankan script run-server.sh:
```bash
bash run-server.sh
```

**Perintah yang dijalankan:**
```bash
docker rm -f staticweb
docker run -dit \
    --name staticweb \
    -p 8888:80 \
    staticweb:1.0
```

#### 3. Verifikasi
- Buka browser dan akses: `http://localhost:8888`
- Cek status container: `docker ps | grep staticweb`

### Screenshot
![Build & Run](screenshots/case5/01-build.png)
![Browser](screenshots/case5/02-browser.png)

---
