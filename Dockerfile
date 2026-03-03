FROM python:3.11-slim-bookworm

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1 \
    PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    build-essential \
    gfortran \
    libgeos-dev \
    liblapack-dev \
    libopenblas-dev \
    libproj-dev \
    pkg-config \
    proj-bin \
    proj-data \
    python3-grib \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --upgrade pip setuptools wheel && \
    pip install \
    cdsapi==0.7.5 \
    cartopy==0.22.0 \
    h5py==3.10.0 \
    matplotlib==3.8.4 \
    netCDF4==1.6.5 \
    numpy==1.26.4 \
    openpyxl==3.1.5 \
    pandas==2.2.3 \
    pyamg==5.2.1 \
    scikit-learn==1.4.2 \
    scipy==1.12.0

COPY Fuse_MultiSat_Wind /opt/Fuse_MultiSat_Wind
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh && \
    mkdir -p \
        /tmp/Fuse_MultiSat_Wind/XML \
        /opt/python-3.10.13/bin \
        /DPS/code \
        /DPS/data \
        /DPS/output \
        /mnt/data2/DPS/WorkDir/EXE && \
    ln -sf /usr/local/bin/python /opt/python-3.10.13/bin/python && \
    ln -sf /opt/Fuse_MultiSat_Wind /DPS/code/Fuse_MultiSat_Wind && \
    ln -sf /opt/Fuse_MultiSat_Wind /mnt/data2/DPS/WorkDir/EXE/Fuse_MultiSat_Wind

ENV PYTHONPATH="/usr/lib/python3/dist-packages:/opt/Fuse_MultiSat_Wind:/opt/Fuse_MultiSat_Wind/SWD2DVar"

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
