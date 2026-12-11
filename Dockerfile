FROM python:3.8-alpine3.16

# set work directory
WORKDIR /usr/src/activity

RUN apk add --no-cache gcc musl-dev jpeg-dev zlib-dev libffi-dev \
    cairo-dev pango-dev gdk-pixbuf postgresql-dev python3-dev

# Set environment varibles
ENV PYTHONDONTWRITEBYTECODE 1 #Prevents Python from writing pyc files to disc
ENV PYTHONUNBUFFERED 1 #Prevents Python from buffering stdout and stderr


# Install dependencies
RUN pip install --upgrade "pip<25" "setuptools<69" "wheel"
COPY ./requirements.txt /usr/src/activity/requirements.txt
# Fix of https://github.com/pyca/cryptography/issues/5771
# starting cryptography>=3.5, Rust is required to build it (or a later version of PIP for wheel download)
# Updating cryptography requries Rust installation
# In cryptography < 3.5, which we use, it can be disabled using the below env var
ENV CRYPTOGRAPHY_DONT_BUILD_RUST=1
RUN pip install cffi==1.14.6 && pip install -r requirements.txt

# Copy project.
COPY . /usr/src/activity/

ENTRYPOINT ["sh", "start.sh"]
