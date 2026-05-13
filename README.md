# مشروع تحليل أمراض الكبد (Liver Disease Analysis)

## المتطلبات
- Docker
- Docker Compose

## طريقة التشغيل

### الطريقة 1: استخدام Docker Compose (الأسهل) ⭐

```bash
docker-compose up
```

ثم افتح المتصفح على:
```
http://localhost:8888
```

### الطريقة 2: استخدام Docker مباشرة

**بناء الصورة:**
```bash
docker build -t liver-disease:latest .
```

**تشغيل الحاوية:**
```bash
docker run -p 8888:8888 -v %cd%:/app liver-disease:latest
```

ثم افتح المتصفح على:
```
http://localhost:8888
```

### الطريقة 3: إيقاف المشروع

```bash
docker-compose down
```

أو اضغط `Ctrl+C` في Terminal

## ملاحظات مهمة

- عند التشغيل لأول مرة، قد يطلب منك كلمة سر أو رمز Jupyter - هذا طبيعي
- البيانات والملفات تُحفظ تلقائياً في المشروع
- يمكنك فتح ملف `liverDisese.ipynb` من واجهة Jupyter

## هيكل المشروع

```
social/
├── liverDisese.ipynb      # ملف الـ Notebook الرئيسي
├── requirements.txt        # المكتبات المطلوبة
├── Dockerfile             # إعدادات Docker
├── docker-compose.yml     # إعدادات Docker Compose
└── .dockerignore          # الملفات المستبعدة من Docker
```
