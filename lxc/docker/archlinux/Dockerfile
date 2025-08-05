FROM archlinux:latest

# Update base system
ENV TZ=Europe/Paris
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone
RUN pacman -Suy --noconfirm
RUN pacman -Sy --noconfirm git base-devel
WORKDIR /app
RUN cd /app
RUN git clone -b develop https://gitlab.com/tatsontung/workstations-setup workstations-setup
RUN bash workstations-setup/install_linux.sh -d archlinux

# Install XVFB -> required for running chrome in mode frameless, which is required for document downloads
# Install Java -> for Selenium Standalone server
