FROM python:3.8-slim
WORKDIR /app
RUN pip install --no-cache-dir \
    flask==1.0.2 \
    Werkzeug==0.16.1 \
    Jinja2==2.11.3 \
    itsdangerous==1.1.0 \
    MarkupSafe==2.0.1 \
    marshmallow==2.16.3 \
    pymongo==3.7.2 \
    flask-cors==3.0.7 \
    flask-oidc==1.4.0
COPY . .
ENV PYTHONPATH=/app
ENV FLASK_APP=app.http.api.endpoints
ENV MONGO_URL=mongodb://mongo_user:mongo_secret@mongo:27017/
EXPOSE 4433
CMD ["flask", "run", "--host=0.0.0.0", "--port=4433"]
