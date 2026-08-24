# Sử dụng Linux Python bản chuẩn nhẹ và ổn định
FROM python:3.10-slim

# Thiết lập thư mục làm việc bên trong Container
WORKDIR /app

# Cài đặt các thư viện hệ thống cần thiết
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements và cài đặt Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy toàn bộ code dự án vào container
COPY . .

# Cổng mà ứng dụng chạy (Ví dụ: Airflow 8080, FastAPI 8000)
EXPOSE 8080

# Lệnh khởi chạy ứng dụng
CMD ["python", "main.py"]