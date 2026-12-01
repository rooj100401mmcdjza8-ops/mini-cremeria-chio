#!/usr/bin/env bash
# Salir si ocurre algún error
set -o errexit

pip install -r requirements.txt

python manage.py collectstatic --no-input
python manage.py migrate
# Crear superusuario automáticamente si se definió la variable CREATE_SUPERUSER
if [[ $CREATE_SUPERUSER ]];
then
  python manage.py createsuperuser --no-input
fi