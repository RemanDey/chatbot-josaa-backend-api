FROM python:3.11-slim

# Set working directory
WORKDIR /code

# Copy requirements first to leverage Docker caching
COPY ./requirements.txt /code/requirements.txt

# Install dependencies (forcing CPU-only torch to save space/build time)
RUN pip install --no-cache-dir --upgrade -r /code/requirements.txt

# Copy the rest of the application code
COPY . .

# Expose the port Hugging Face expects
EXPOSE 7860

# Run Uvicorn pointing to Hugging Face's expected host and port
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "7860"]