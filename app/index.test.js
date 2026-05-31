const request = require('supertest');
const app = require('./index');

describe('API Endpoints', () => {
  test('GET /health deve retornar status ok', async () => {
    const res = await request(app).get('/health');
    expect(res.statusCode).toBe(200);
    expect(res.body.status).toBe('ok');
    expect(res.body).toHaveProperty('timestamp');
  });

  test('GET /api/hello deve retornar mensagem de boas-vindas', async () => {
    const res = await request(app).get('/api/hello');
    expect(res.statusCode).toBe(200);
    expect(res.body.message).toBe('Hello from DevOps App!');
    expect(res.body.version).toBe('1.0.0');
  });
});
