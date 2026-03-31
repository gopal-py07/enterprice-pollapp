from django.test import TestCase
from django.urls import reverse


class HealthEndpointTests(TestCase):
    def test_liveness_endpoint_returns_200(self):
        response = self.client.get(reverse("health_live"))
        self.assertEqual(response.status_code, 200)

    def test_readiness_endpoint_returns_200(self):
        response = self.client.get(reverse("health_ready"))
        self.assertEqual(response.status_code, 200)
