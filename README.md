# practica-02-daw-rehecha

Empezamos con la creación de una nueva instancia: 
![CreacionInstancia1](images/nuevaInstancia1.png)
![CreacionInstancia2](images/nuevaInstancia2.png)
![CreacionInstancia3](images/nuevaInstancia3.png)

Esta es la nueva instancia:
![CreacionInstancia4](images/nuevaInstancia4.png)

Se crea una nueva dirección elástica (el proceso es exacamente el mismo que en la prñactica anterior).
![direccionElastica](images/direccionElastica.png)

Se conecta por SSH a dicha instancia.
![ssh1](images/ssh1.png)

Se clona el repositorio dentro de SSH.
![ssh2](images/ssh2.png)

Se accede al repositorio SSH (como puede verse, no está "al día" con lo que se ha hecho aquí, así que tendré que actualizarlo):
![ssh3](images/ssh3.png)

NOTA: Se han tenido que comentar los Hosts anteriores dentro de .config porque compartían nombre, lo que generaba un conflicto que impedía conectarse a SSH.
![correccion](images/correccion.png)

Para corregir el desfase, se introduce git pull dentro de la terminal de la "versión" de SSH (esto se hace tras sincronizar los cambios desde la de VSCode, la que he estado editando hasta ahora, claro).
![sincronizacion](images/sincronizacion.png)