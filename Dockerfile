FROM frappe/erpnext:v15.44.0

USER root

RUN apt-get update && apt-get install -y git

USER frappe

WORKDIR /home/frappe/frappe-bench

RUN bench get-app --resolve-deps hrms --branch version-15
