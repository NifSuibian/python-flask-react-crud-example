FROM python:3.8-slim
WORKDIR /srv
RUN pip install --no-cache-dir flask==1.0.2 Werkzeug==0.16.1 Jinja2==2.11.3 itsdangerous==1.1.0 MarkupSafe==2.0.1 marshmallow==2.16.3 pymongo==3.7.2 flask-cors==3.0.7 flask-oidc==1.4.0
COPY . .
RUN rm -f __init__.py
RUN printf 'from app.http.api.endpoints import app\napp.run(host="0.0.0.0", port=4433, debug=False, use_reloader=False)\n' > /srv/run_app.py
EXPOSE 4433
CMD ["python", "/srv/run_app.py"]
