# Use Ubuntu as base image
FROM ubuntu:22.04

# Avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies and add deadsnakes PPA for Python 3.9
RUN apt-get update && \
    apt-get install -y software-properties-common lsb-release wget curl git build-essential libssl-dev libffi-dev ca-certificates openssl && \
    add-apt-repository ppa:deadsnakes/ppa && \
    apt-get update && \
    apt-get install -y python3.9 python3.9-venv python3.9-dev python3-pip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Upgrade pip safely
RUN python3.9 -m pip install --upgrade pip --trusted-host pypi.org --trusted-host files.pythonhosted.org

# Set Python 3.9 as default
RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.9 1
RUN update-alternatives --install /usr/bin/python python /usr/bin/python3.9 1

# Set working directory
WORKDIR /app

# Clone the repository
RUN git clone https://github.com/3dpose/3D-Multi-Person-Pose.git .

# Create a virtual environment
RUN python3 -m venv venv

# Activate virtual environment and upgrade pip inside it
RUN /bin/bash -c "source venv/bin/activate && pip install --upgrade pip"

# Patch outdated OpenCV dependency
RUN sed -i 's/opencv==4.0.0.1/opencv-python==4.3.0.38/g' requirements.txt

# Install CPU-only PyTorch
RUN pip install \
    torch==1.7.1+cpu \
    torchvision==0.8.2+cpu \
    torchaudio==0.7.2 \
    -f https://download.pytorch.org/whl/torch_stable.html

# Install remaining dependencies
RUN pip install -r requirements.txt

# Build Fast Gaussian Map extension
WORKDIR /app/lib/fastgaus
RUN python setup.py build_ext --inplace

# Return to project root
WORKDIR /app

ENV MUPOTS_DIR="http://gvv.mpi-inf.mpg.de/projects/SingleShotMultiPerson"