import warnings
from urllib3.exceptions import InsecureRequestWarning
warnings.simplefilter("ignore", InsecureRequestWarning)

from locust import HttpUser, task, between, events
import random

class WordPressCMSUser(HttpUser):
    wait_time = between(1, 3)
    host = "http://cms.p5.local"  # Usa HTTP si no tienes certificados SSL

    def on_start(self):
        self.username = f"usuario{random.randint(1, 10)}"
        self.password = "clave123"
        self.login()

    def login(self):
        # Simula visita para activar cookies
        self.client.get("/wp-login.php", verify=False)
        
        login_data = {
            "log": self.username,
            "pwd": self.password,
            "wp-submit": "Acceder",
            "redirect_to": "/wp-admin/",
            "testcookie": "1"
        }

        self.client.post("/wp-login.php", data=login_data, verify=False)

    @task(2)
    def visitar_entrada_aleatoria(self):
        post_id = random.randint(1, 2)
        with self.client.get(f"/?p={post_id}", verify=False, catch_response=True) as response:
            if response.status_code == 404:
                response.failure(f"Entrada no encontrada: ID {post_id}")
            else:
                response.success()

  


# 📝 Registro en consola de todas las peticiones realizadas (para debug)
@events.request.add_listener
def log_requests(request_type, name, response_time, response_length, response, context, exception, start_time, url, **kwargs):
    status = response.status_code if response else 'ERROR'
    print(f"🔍 [{request_type}] {url} -> {status}")
