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

Se ha creado un nuevo archivo .env dentro del repositorio en SSH.
![ssh4](images/ssh4.png)

Por último, se ejecutan los comandos sudo bash install_lamp.sh y sudo bash deploy.sh dentro de la carpeta scripts, en la "versión" de SSH.
![ssh5](images/ssh5.png)
![ssh6](images/ssh6.png)

Antes de ejecutar estos comandos se ha tenido que cambiar el tipo de instancia (de t3.micro a t3.small) porque literalmente el repo no cargaba dentro de ssh
![tipoInstancia](images/tipoInstancia.png)

También se ha tenido que hacer una pequeña modificación dentro de deploy.sh para que el comando sudo bash deploy.sh (poner un espacio entre .git y /tmp para que la línea 14 del archivo quedara justa así: 
git clone https://github.com/josejuansanchez/iaw-practica-lamp.git /tmp/iaw-practica-lamp
)

Con todo esto hecho y los comandos ya ejecutados, se comprueba que se puede entrar a la dirección http://54.237.14.161 sin problemas.
![sitioWeb](images/sitioWeb.png)

Otra corrección más: se han tenido que usar los comandos git config --global user.name  y  git config --global user.email para siquiera hacer un commit desde SSH
![git](images/git.png)