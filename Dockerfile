FROM python:3.12


WORKDIR /app

RUN pip install uv


COPY . .


RUN uv sync


CMD ["uv", "run", "fastapi", "run", "main.py", "--port", "80"]