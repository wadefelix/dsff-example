#!/bin/bash
APP_NAME="dsff_example" # Name of the application
# APP_ROOT=/app # Django project directory
USER=root # the user to run as
GROUP=root # the group to run as
NUM_WORKERS=1 # how many worker processes should Gunicorn spawn
DJANGO_SETTINGS_MODULE=dsff.settings # which settings file should Django use
DJANGO_WSGI_MODULE=dsff.wsgi # WSGI module name
DJANGO_ASGI_MODULE=dsff.asgi # ASGI module name


export PYTHONPATH=$APP_ROOT:$PYTHONPATH


python manage.py migrate
python manage.py runserver 0.0.0.0:80

# daphne ${DJANGO_ASGI_MODULE}:application -b 0.0.0.0 -p 80
