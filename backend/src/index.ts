import express from 'express';

const app = express();
app.disable('x-powered-by');
app.use(express.json({ limit: '256kb' }));

app.get('/healthz', (_req, res) => {
  res.status(200).json({ status: 'ok', service: 'iraqi-api' });
});

app.get('/api/v1', (_req, res) => {
  res.status(200).json({
    service: 'iraqi-api',
    version: '0.1.0',
    message: 'مرحباً بك في واجهة عراقي التأسيسية',
    phase: 0,
  });
});

// لا تضف عمليات حسابات أو رسائل أو رفع ملفات هنا قبل إضافة
// Firebase ID token verification, App Check verification,
// validation, authorization and rate limiting.
const port = Number(process.env.PORT ?? 8080);
app.listen(port, '0.0.0.0', () => {
  console.log(`iraqi-api listening on ${port}`);
});
