# 1. Use a lightweight Python image
FROM python:3.9-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy your app files into the container
COPY app.py .
COPY templates/ ./templates/

# 4. Install Flask (the only dependency for this UI)
RUN pip install --no-cache-dir flask

# 5. Tell Docker which port the app runs on
EXPOSE 5000

# 6. The command to run your app
CMD ["python", "app.py"]