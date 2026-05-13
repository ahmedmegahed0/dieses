FROM python:3.10-slim

WORKDIR /app

# تثبيت المتطلبات
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# نسخ ملفات المشروع
COPY . .

# تعيين متغيرات البيئة
ENV JUPYTER_ENABLE_LAB=yes
ENV PYTHONUNBUFFERED=1

# فتح المنفذ
EXPOSE 8888

# تشغيل Jupyter
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
