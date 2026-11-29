FROM python:3.15
EXPOSE 5000
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
# RUN pip install --no-cache-dir -r requirements.txt
CMD ["flask", "run", "--host", "0.0.0.0"]