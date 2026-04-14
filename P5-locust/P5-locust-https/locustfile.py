import warnings
from urllib3.exceptions import InsecureRequestWarning
warnings.simplefilter("ignore", InsecureRequestWarning)

from locust import HttpUser, task, between
from bs4 import BeautifulSoup
import random
import string

def random_string(length=6):
    return ''.join(random.choices(string.ascii_letters + string.digits, k=length))

class CMSReservasUser(HttpUser):
    wait_time = between(1, 3)

    def on_start(self):
        self.username = f"usuario{random.randint(1, 10)}"
        self.password = "clave123"
        self.csrf_token = ""
        self.login()

    def login(self):
        with self.client.get("/login.php", catch_response=True, verify=False) as response:
            soup = BeautifulSoup(response.text, "html.parser")
            token = soup.find("input", {"name": "csrf_token"})
            self.csrf_token = token["value"] if token else ""

        login_data = {
            "usuario": self.username,
            "clave": self.password,
            "csrf_token": self.csrf_token
        }

        with self.client.post("/login.php", data=login_data, catch_response=True, verify=False) as response:
            if "Cerrar sesión" in response.text or "Bienvenido" in response.text:
                response.success()
            else:
                response.failure("Login fallido")

    @task(2)
    def ver_inicio(self):
        self.client.get("/index.php", verify=False)

    @task(3)
    def ver_listado_salas(self):
        self.client.get("/salas.php", verify=False)


    @task(1)
    def comentar_sala(self):
        sala_id = random.randint(1, 10)
        comentario_data = {
            "sala_id": sala_id,
            "comentario": f"Comentario automático {random_string()}",
            "csrf_token": self.csrf_token or "fake"
        }
        with self.client.post("/comentarios_insertar.php", data=comentario_data, catch_response=True, verify=False) as response:
            if "Comentario añadido" in response.text or response.status_code == 200:
                response.success()
            else:
                response.failure("Fallo al comentar")

    @task(1)
    def buscar_sala(self):
        keyword = random.choice(["aula", "laboratorio", "proyecto"])
        with self.client.get(f"/buscar.php?q={keyword}", catch_response=True, verify=False) as response:
            if response.status_code == 200:
                response.success()
            else:
                response.failure("Fallo en búsqueda")
	
    @task(1)
    def testear_index(self):
        with self.client.get("/index.php", verify=False, catch_response=True) as response:
            if response.status_code == 200:
                response.success()
            else:
                response.failure("Fallo al cargar /index.php")

    @task(1)
    def testear_salas(self):
        with self.client.get("/salas.php", verify=False, catch_response=True) as response:
            if response.status_code == 200:
                response.success()
            else:
                response.failure("Fallo al cargar /salas.php")

    @task(1)
    def testear_reservas(self):
        with self.client.get("/reservas.php", verify=False, catch_response=True) as response:
            if response.status_code == 200:
                response.success()
            else:
                response.failure("Fallo al cargar /reservas.php")

    @task(1)
    def testear_perfil(self):
        with self.client.get("/perfil.php", verify=False, catch_response=True) as response:
            if response.status_code == 200:
                response.success()
            else:
                response.failure("Fallo al cargar /perfil.php")

    @task(1)
    def testear_usuarios(self):
        with self.client.get("/usuarios.php", verify=False, catch_response=True) as response:
            if response.status_code == 200:
                response.success()
            else:
                response.failure("Fallo al cargar /usuarios.php")

 