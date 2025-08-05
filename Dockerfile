FROM debian:trixie
USER root
ENV TZ=Europe/Paris
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone
RUN apt update -y
RUN apt install -y sudo
RUN useradd -m tat
#ADD /sudoers.txt /etc/sudoers
RUN chmod 440 /etc/sudoers
RUN cat /etc/sudoers
RUN touch /usr/lib/node_modules
RUN chmod 777 /usr/lib/node_modules
RUN echo 'tat ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers
# RUN sed -i '0,/^#.wheel.*=.* /s/^#//' /etc/sudoers
# RUN sed -i '/^#.wheel.*NOPASSWD.*/s/^#//' /etc/sudoers
USER tat
RUN mkdir -p /home/tat/workspace/workstations-setup
ENV APP=/home/tat/workspace/workstations-setup
WORKDIR ${APP}
ADD . ${APP}
RUN cd ${APP}
ENV TERM=xterm
