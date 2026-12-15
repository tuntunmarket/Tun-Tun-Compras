import unittest
from unittest.mock import patch
import os
from assistant_server import app

class SecurityTests(unittest.TestCase):
    def setUp(self):
        self.client = app.test_client()
    def test_health(self):
        self.assertEqual(self.client.get('/healthz').status_code, 200)
    def test_disabled(self):
        with patch.dict(os.environ, {"PILOT_ENABLED":"false"}):
            self.assertEqual(self.client.post('/api/chat',json={"sku":"X","question":"test"}).status_code,403)
    def test_missing_token(self):
        with patch.dict(os.environ, {"PILOT_ENABLED":"true","GOOGLE_CLIENT_ID":"test","ALLOWED_EMAILS":"test@example.com"}):
            self.assertEqual(self.client.post('/api/chat',json={}).status_code,403)
    def test_invalid_payload(self):
        with patch('assistant_server.authorized',return_value=True):
            self.assertEqual(self.client.post('/api/chat',json={"sku":[]}).status_code,400)
    def test_no_credentials(self):
        with patch('assistant_server.authorized',return_value=True), patch.dict(os.environ,{"OPENAI_API_KEY":"","OPENAI_MODEL":""}):
            self.assertEqual(self.client.post('/api/chat',json={"sku":"X","question":"test"}).status_code,503)
if __name__ == '__main__':
    unittest.main()
