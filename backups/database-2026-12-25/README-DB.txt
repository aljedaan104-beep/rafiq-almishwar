قواعد بيانات رفيق المشوار (تصدير 25 ديسمبر 2026)

1) supabase-rafiq.sql
   جداول رفيق في Supabase (rafiq_usage عداد الاستخدام، rafiq_feedback الاقتراحات)
   مع الأعمدة والمفاتيح والسياسات والبيانات. يُشغَّل في SQL Editor لمشروع جديد.
2) supabase-rafiq.json  نفس البيانات بصيغة JSON.
3) gis-cameras.geojson  طبقة الكاميرات في GIS Cloud (الخريطة 3405963، الطبقة 8255667).
4) بيانات المحلات (Overture) موجودة داخل الكود في مجلد data/ov.

ما فيه: المفاتيح السرية (ANTHROPIC_API_KEY, TOMTOM_KEY, GISCLOUD_API_KEY ...)
هذي محفوظة في Cloudflare فقط، ولازم تضيفها يدوياً لو نقلت الخادم.
جداول acc_* و trk_* في نفس المشروع تخص مشاريع ثانية، وما انضافت هنا.
