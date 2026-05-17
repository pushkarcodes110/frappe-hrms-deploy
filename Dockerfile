FROM frappe/erpnext:v15.44.0

USER root

RUN apt-get update && apt-get install -y git

USER frappe

COPY apps.json /opt/frappe/apps.json

RUN bench get-app hrms --branch version-15