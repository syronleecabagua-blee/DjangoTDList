# 📌 SmartTask - Django Task Management System

## 📖 Project Description

SmartTask is a simple Task Management System developed using the Django web framework and MySQL database. It allows users to create, edit, complete, search, and delete tasks through a modern web interface. The project also includes Docker support for easy deployment and portability.

---

## 🚀 Features

- ✅ Add new tasks
- ✏️ Edit existing tasks
- 🗑️ Delete tasks
- ✔️ Mark tasks as completed
- 🔍 Search tasks
- 📅 Display creation date
- 🌙 Dark Mode
- 💎 Modern Glass UI
- 🐳 Docker Support

---

## 🛠 Technologies Used

- Python 3
- Django 6
- MySQL (WAMP)
- HTML5
- CSS3
- JavaScript
- Bootstrap 5
- Bootstrap Icons
- Docker
- Docker Compose

---

## 📂 Project Structure

SmartTask/
│
├── smarttask/            # Django Project
├── ticktask/             # Django App
├── static/
├── templates/
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── manage.py
└── README.md

---

## ⚙ Installation

### 1. Clone the repository

```bash
git clone <repository-url>
cd SmartTask
```

### 2. Create Virtual Environment

```bash
python -m venv venv
```

### 3. Activate Virtual Environment

Windows

```bash
venv\Scripts\activate
```

Linux / macOS

```bash
source venv/bin/activate
```

### 4. Install Dependencies

```bash
pip install -r requirements.txt
```

---

## 🗄 Configure MySQL

Create a database named

```text
smarttask_db
```

Update your `settings.py` database configuration if necessary.

---

## 📦 Apply Migrations

```bash
python manage.py makemigrations
```

```bash
python manage.py migrate
```

---

## ▶ Run the Project

```bash
python manage.py runserver
```

Open your browser

```
http://127.0.0.1:8000
```

---

# 🐳 Docker

## Build Docker Image

```bash
docker compose build
```

## Run Containers

```bash
docker compose up
```

## Stop Containers

```bash
docker compose down
```

## Run Migrations Inside Docker

```bash
docker compose exec web python manage.py migrate
```

---

## 📷 User Interface

The application includes:

- Glassmorphism Interface
- Responsive Layout
- Search Functionality
- Task Cards
- Dark Mode
- Bootstrap Icons

---

## 👨‍💻 Developed By

Project Name: **SmartTask**

Project Type: Django CRUD Task Management System

Framework: Django

Database: MySQL

Containerization: Docker

---

## 📄 License

This project is developed for educational purposes.