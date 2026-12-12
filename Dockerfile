FROM python:3.14-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PIP_DISABLE_PIP_VERSION_CHECK=1
ENV DEBCONF_NOWARNINGS=yes

COPY requirement.txt /requirement.txt
RUN pip install --no-cache-dir -r /requirement.txt

COPY entrypoint.py /lib/entrypoint.py

ENTRYPOINT ["python", "/lib/entrypoint.py"]
