FROM odoo:18

USER root

# System dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    python3-dev \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Python dependencies
COPY requirements.txt /tmp/requirements.txt
RUN pip3 install --no-cache-dir -r /tmp/requirements.txt

# Odoo configuration
COPY ./odoo.conf /etc/odoo/odoo.conf

# Custom addons
COPY ./custom_addons /mnt/extra-addons/custom_addons

# Permissions
RUN mkdir -p /var/lib/odoo /var/log/odoo \
    && chown -R odoo:odoo /var/lib/odoo /var/log/odoo /mnt/extra-addons /etc/odoo

USER odoo
