
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y software-properties-common lsb-release wget curl git build-essential libssl-dev libffi-dev ca-certificates openssl unzip libgl1 && \
    add-apt-repository ppa:deadsnakes/ppa && \
    apt-get update && \
    apt-get install -y python3.7 python3.7-venv python3.7-dev python3-pip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*


RUN python3.7 -m pip install --upgrade pip --trusted-host pypi.org --trusted-host files.pythonhosted.org

RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.7 1
RUN update-alternatives --install /usr/bin/python python /usr/bin/python3.7 1

WORKDIR /app

RUN git clone https://github.com/3dpose/3D-Multi-Person-Pose.git .

RUN python3 -m venv venv

RUN /bin/bash -c "source venv/bin/activate && pip install --upgrade pip"

RUN sed -i 's/opencv==4.0.0.1/opencv-python==4.3.0.38/g' requirements.txt

RUN pip install torch==1.7.1+cu110 torchvision==0.8.2+cu110 torchaudio==0.7.2 -f https://download.pytorch.org/whl/torch_stable.html

RUN pip install -r requirements.txt

WORKDIR /app/lib/fastgaus
RUN python setup.py build_ext --inplace

WORKDIR /app

ENV MUPOTS_DIR="http://gvv.mpi-inf.mpg.de/projects/SingleShotMultiPerson"