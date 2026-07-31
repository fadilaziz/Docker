
#-----------------------------------------
# IMAGE
#-----------------------------------------

# Menambah image dari docker hub
docker image pull image:tag

# Menampilkan image yang ada
docker image ls

# Menghapus image 
docker image rm nama-image 

# Menghapus image (termasuk container dan network)
docker image rm -f nama-image

#-----------------------------------------
# CONTAINER
#-----------------------------------------

# Membuat container 
docker container create --name nama-container image:tag 

# Cek container yang sedang berjalan
docker container ls 
docker ps ls

# Cek semua container yang sedang berjalan dan berhenti
docker container ls -a 
docker ps ls -a 

# Menjalankan container yang sudah dibuat
docker container start nama-container
docker start nama-container

# Menhentikan container yang berjalan 
docker container stop nama-container 
dcoker stop nama-container 

# Menghapus container 
docker container rm nama-container
docker rm nama-container

# Menampilkan log Container (yang sudah ada)
docker container logs

# Menampilkan container log (relatime)
docker container logs -f 

# Sistem monitoring container yang berjalan 
docker container stats

#-----------------------------------------
# CONTAINER RESOURCE LIMIT 
# (Membatasi Penggunaan Resource Container)
#-----------------------------------------

# Mengatur memory pada container
# b (byts) k (kilo) m (mega) g (giga)
# contoh:
--memory "512m"
 
# Mengatur CPU pada container 
# contoh : 
--cpus 0.5 # Setengah core 

# Contoh penggunaan secara keseluruhan : 
docker container create --name smallnginx --memory 100m --cpus 0.5 --publish  8080:80 nginx:latest 


#-----------------------------------------
# Bind Mount (Membuat folder di host menjadi folder di dalam container)
#-----------------------------------------

# parameter bind mount : 
# 1.type : tipe mount, bind dan volume 
# 2.source : lokasi file atau folder sistem host 
# 3.destination : lokasi file atau folder di dalam container 
# 4.readonly : jika ada, maka file atau folder hanya bisa dibaca di container, (tidak bisa ditulis)

# Bind
# Contoh untuk mongoDB (username & password ada di variabel environment): 
docker container create --name postgresdb --publish 27017:27017 --mount "type=bind,source=./mongo-data,destination=/data/db" --env MONGO_INITDB_ROOT_USERNAME=fadilaziz --env MONGO_INITDB_ROOT_PASSWORD=harusdaftar mongo:latest

# Volume 
# (Volume berada di dalam sistem host, namun tidak dapat diakses langsung di folder project)

# Contoh :
docker container create --name nama-container --publish --mount "type=volume,source=nama-volume,destination=/data/db" nama-image

# Backup Volume
# 1. Matikan terlebihdahulu container yang menggunakan volume yang akan di backup
# 2. Buat satu container backup dengan image nginx (temporary container)

# mount pertama adalah bind mount (dari folder di host ke container) dan mount kedua adalah data volume yang akan di backup ke host    
docker container create --name nginxbackup --mount "type=bind,source=/home/personal/Documents/Backup Data/Qodr Belajar/Mandiri/Docker/command-documentation/backup,destination=/backup" --mount "type=volume,source=mongodata,destination=/data" nginx:latest 
# 3.  





