# One image for both notebooks. Third-party tools are downloaded at build time
# from their official sources instead of being vendored in this repository.
FROM python:3.12-slim
ENV DEBIAN_FRONTEND=noninteractive TZ=Europe/Berlin PIP_NO_CACHE_DIR=1
RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential git curl unzip graphviz default-jre-headless tzdata \
 && rm -rf /var/lib/apt/lists/*
# Brown clustering (Percy Liang, https://github.com/percyliang/brown-cluster)
RUN git clone --depth 1 https://github.com/percyliang/brown-cluster /opt/brown-cluster && make -C /opt/brown-cluster
# MALLET 2.0.8 (UMass Amherst, CPL/EPL), http://mallet.cs.umass.edu
RUN curl -fsSL https://mallet.cs.umass.edu/dist/mallet-2.0.8.zip -o /tmp/m.zip \
 && unzip -q /tmp/m.zip -d /opt && rm /tmp/m.zip
ENV MALLET_HOME=/opt/mallet-2.0.8 BROWN_CLUSTER=/opt/brown-cluster/wcluster
COPY requirements.txt /tmp/requirements.txt
RUN pip install -r /tmp/requirements.txt && python -m nltk.downloader -d /usr/share/nltk_data stopwords wordnet punkt
RUN useradd -m -u 1000 app
COPY --chown=app:app . /work
WORKDIR /work
USER app
EXPOSE 8888
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--notebook-dir=/work/notebooks"]
