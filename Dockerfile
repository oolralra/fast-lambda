#FROM public.ecr.aws/docker/library/python:3.12.4-alpine
FROM public.ecr.aws/lambda/python:3.12
#WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
CMD ["main.handler"]
# 람다에선 핸들러로 대체
# 전체 대역에서 접근가능하도록(--host 0.0.0.0)
