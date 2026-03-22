FROM pytorch/pytorch:2.4.1-cuda11.8-cudnn9-devel
RUN apt-get update
RUN ["apt-get", "install", "--yes", "--no-install-recommends","cmake","build-essential","libboost-all-dev","python3-pip","libspdlog-dev"]
RUN python3 -m pip install --upgrade --no-cache-dir pip setuptools wheel 
COPY ./. /MAPF/codes/ 
WORKDIR /MAPF/codes/ 
RUN python3 -m pip install -r pip.txt
RUN rm -rdf /MAPF/codes/build 
RUN chmod u+x compile.sh 
RUN ./compile.sh 

