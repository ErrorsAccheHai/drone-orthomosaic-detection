FROM python:3.10

WORKDIR /app

# System deps
RUN apt-get update && apt-get install -y \
    git \
    libgl1 \
    && rm -rf /var/lib/apt/lists/*

# Copy your project
COPY . /app

# Install python deps
# Install CPU-only PyTorch first
RUN pip install --no-cache-dir torch torchvision --index-url https://download.pytorch.org/whl/cpu

# Then install remaining packages from normal PyPI
RUN pip install --no-cache-dir ultralytics opencv-python


# Default command
CMD ["bash"]
