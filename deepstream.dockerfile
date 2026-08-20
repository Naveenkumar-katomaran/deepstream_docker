FROM nvcr.io/nvidia/deepstream:8.0-triton-multiarch
ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /opt/setup

COPY requirements.txt .
COPY install.sh .
COPY user_additional_install.sh .
COPY user_deepstream_python_apps_install.sh .
COPY pyds-1.2.3-cp312-cp312-linux_x86_64.whl .

RUN chmod +x install.sh \
    user_additional_install.sh \
    user_deepstream_python_apps_install.sh

RUN bash install.sh && \
    bash user_additional_install.sh && \
    bash user_deepstream_python_apps_install.sh --build-bindings -r master

RUN python3 -m pip install \
    --break-system-packages \
    --no-cache-dir \
    -r requirements.txt

RUN python3 -m pip install \
    --break-system-packages \
    --force-reinstall \
    pyds-1.2.3-cp312-cp312-linux_x86_64.whl

RUN python3 -m pip cache purge || true

WORKDIR /workspace

CMD ["/bin/bash"]