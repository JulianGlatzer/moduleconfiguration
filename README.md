# Module Database Docker Environment (Minimal Instructions)

This project provides a MySQL database in Docker, preloaded with example modules and power supplies.  
You can query nested JSON using the provided shell script.

---

## 1. Install Docker

Follow the official instructions for your platform:  
[https://docs.docker.com/get-docker/](https://docs.docker.com/get-docker/)

---

## 2. Start the Database

Open a terminal, navigate to the project folder, and run:

```bash
docker-compose up -d
```

This will start MySQL and initialize the database with example data.

## 3. Get Module Configuration

Run the shell script with a `module_id` to get JSON output:

```bash
chmod +x get_module.sh   # if not already executable
./get_module.sh 100
```

Example output:

```json
{"module_id":100,"name":"Engine Control Module","powersupply":{"powersupply_id":1,"voltage":12,"amperage":5}}
```


