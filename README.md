# Legion Gym

## Miembros del grupo L3-ABS-2

1. Gallego Cal, Guillermo
1. Sanchez Gonzalez, Alejandro
1. Khattabi El Inani, Ilias
1. Ruiz Ojeda, Jose Manuel

## Índice
- [1. Introducción al problema](#1-introducción-al-problema)
- [2. Glosario de términos](#2-glosario-de-términos)
- [3. Visión general del sistema](#3-visión-general-del-sistema)
- [4. Catálogo de requisitos](#4-catálogo-de-requisitos)
- [5. Modelo conceptual](#5-modelo-conceptual)
- [6. Matrices de trazabilidad](#6-matrices-de-trazabilidad)
- [7. Modelo relacional en 3FN](#7-modelo-relacional-en-3fn)
- [8. Scripts](#8-scripts)
- [Referencias y bibliografía](#referencias-y-bibliografía)

## 1. Introducción al problema

### 1.1. Contexto y situación actual

Hoy en día, el mundo del gimnasio y el deporte de fuerza ha crecido muchísimo, ya que cada vez más gente busca entrenar en serio y cuidar su físico. Sin embargo, al analizar el sector nos encontramos con que hay muchísima competencia, pero casi toda cae en uno de estos dos extremos:

* **Los gimnasios comerciales o *low-cost*:** Compiten tirando los precios, pero a cambio están siempre masificados en hora punta, les falta maquinaria específica para entrenar pesado de verdad y apenas hay seguimiento por parte de los monitores.
* **Los centros pequeños o especializados (boxes o gimnasios de barrio):** Aunque a veces tienen buen material para una disciplina concreta, se quedan cortos si buscas variedad y, sobre todo, suelen llevar toda la gestión a la antigua (con fichas de papel, hojas de Excel sueltas o grupos de WhatsApp), lo que acaba siendo un caos tanto para el dueño como para el que va a entrenar.

Viendo este problema, nuestro proyecto consiste en abrir **Legion Gym**, con el objetivo de montar el centro deportivo más completo de la zona y desmarcarnos de la competencia. La idea es juntar en una misma instalación, bien dividida por salas y zonas específicas, las cuatro grandes ramas del entrenamiento actual:

1. **Zona de Culturismo y Musculación:** Equipada con máquinas seleccionadas por su biomecánica y peso libre para trabajar de forma completa todos los grupos musculares (pecho, espalda, pierna y brazo).
2. **Zona de *Powerlifting*:** Preparada para el entrenamiento de fuerza con jaulas de potencia (*racks*), plataformas de peso muerto, bancos reglamentarios y discos calibrados.
3. **Zona de Calistenia y *Street Workout*:** Una estructura completa con barras de dominadas, paralelas y anillas pensada tanto para básicos y repeticiones como para ejercicios de tensión y lastre.
4. **Box de *CrossFit* y Entrenamiento Funcional:** Salas amplias orientadas a entrenamientos de alta intensidad y clases colectivas dirigidas por entrenadores.

<img width="1200" height="675" alt="foto gym" src="https://github.com/user-attachments/assets/d1e63ce4-f145-4db0-8282-0c4c64b955a2" />

Para que un gimnasio tan grande y con tantas disciplinas funcione sin volverse un descontrol, no basta con tener las mejores instalaciones físicas; necesitamos acompañarlo desde el primer día de un Sistema de Información propio que automatice toda la gestión.

### 1.2. Problemas que queremos resolver

Cuando un centro deportivo ofrece tantas opciones (clases dirigidas, distintas salas, entrenadores especializados y varios tipos de cuotas), intentar llevar el control de forma manual o con programas básicos que no están conectados entre sí genera problemas diarios muy claros:

* **Salas llenas y falta de espacio (*Overbooking*):** En disciplinas como *CrossFit*, calistenia o entrenamientos guiados de fuerza, el espacio y el material (barras, jaulas, máquinas) son limitados. Si no se controla automáticamente cuánta gente reserva en función de la capacidad máxima de cada sala, se juntan demasiadas personas a la vez, se entrena mal y se pierde calidad frente a la competencia.
* **Descontrol con las matrículas y los pagos:** Al manejar distintos planes de membresía de forma manual, es muy fácil que se pasen por alto matrículas que ya han caducado, que no quede claro quién tiene pagos pendientes o que por error administrativo se le duplique la matrícula activa a un mismo socio.
* **Descoordinación en horarios y entrenadores:** Cuadrar a mano qué entrenador da cada clase según su especialidad, en qué sala y a qué hora suele provocar solapamientos. Además, los entrenadores llegan a dar su clase a ciegas, sin saber cuánta gente se ha apuntado hasta que entran por la puerta.
* **Pérdida de tiempo para el socio en recepción:** Tener que ir al mostrador o preguntar en recepción solo para saber cuándo te caduca el mes, ver los horarios de las clases o reservar plaza hace que se formen colas innecesarias y da una imagen anticuada del gimnasio.

<img width="617" height="348" alt="overbooking gym" src="https://github.com/user-attachments/assets/b076c899-2454-449a-9ed2-6d6ab458753e" />

### 1.3. Clientes y usuarios en el contexto del proyecto

Dentro del contexto de nuestro proyecto, diferenciamos entre quién encarga el sistema y quiénes lo van a usar en el día a día del gimnasio (cuyas funciones detalladas dentro de la aplicación se especificarán más adelante en el documento):

* **El Cliente:** Es la **Dirección o Gerencia de Legion Gym**. Son los propietarios que invierten en el proyecto y ponen las reglas del negocio. Lo que buscan con este software es llevar las cuentas claras, evitar que entre gente con la cuota vencida, aprovechar al máximo las salas y conseguir que el gimnasio destaque por encima de cualquier competidor.
* **Los Usuarios:** Son las personas que van a interactuar con el sistema en el gimnasio:
  * **El personal de administración:** Los encargados de llevar el control general del centro (altas de socios, configuración de planes, matrículas, cobros y organización de salas, clases y horarios).
  * **Los entrenadores:** Los profesionales de cada área deportiva, que necesitan tener clara su agenda de clases, en qué sala les toca y qué volumen de reservas tienen para organizar la sesión.
  * **Los socios:** Los deportistas inscritos en el gimnasio, que buscan poder gestionar sus reservas a las clases y consultar el estado de su matrícula y sus pagos de forma rápida y sin complicaciones.

<img width="137" height="296" alt="plan gym" src="https://github.com/user-attachments/assets/f8160ddd-f9e7-4c55-863d-e4f11b510ff3" />

### 1.4. Expectativas y objetivos

Con la puesta en marcha de este sistema de gestión, nuestras expectativas son:

1. **Centralizar toda la información del gimnasio:** Dejar atrás el papel y las hojas de cálculo sueltas para tener todos los datos de socios, matrículas, planes, pagos, entrenadores, salas, horarios y reservas guardados de forma segura y ordenada en un único sitio.
2. **Asegurar que se cumplan las normas del centro automáticamente:** Que sea el propio programa el que impida errores habituales, como que alguien reserve con la matrícula caducada, que se supere el aforo máximo de una sala o que se intente reservar una clase que ya ha empezado.
3. **Mejorar la experiencia diaria en el gimnasio:** Conseguir que tanto la administración como los entrenadores y los socios ahorren tiempo en gestiones, logrando que **Legion Gym** sea referente no solo por sus zonas de culturismo, *powerlifting*, calistenia y *CrossFit*, sino también por lo cómodo y bien organizado que está.

[↑ Volver al índice](#índice)

## 2. Glosario de términos

### A

Administrador: Personal encargado de la gestión general, operativa y económica del gimnasio, con permiso para administrar socios, matrículas, planes, pagos, entrenadores, clases, salas, horarios y equipamiento.

Actividad deportiva: Ejercicio o práctica física que se realiza para mejorar la condición física, desarrollar habilidades o mantener un estilo de vida saludable. En el gimnasio, puede realizarse de forma individual o mediante clases dirigidas.

### C

Clase dirigida: Actividad deportiva organizada e impartida por un entrenador, con una duración, un horario y una capacidad máxima determinados.

Capacidad máxima: Número máximo de personas que pueden utilizar una sala o participar en una clase de forma simultánea, según los límites establecidos.

### E

Entrenador: Profesional encargado de dirigir actividades deportivas, orientar a los socios durante el ejercicio y supervisar el desarrollo de las clases que tiene asignadas.

<img src="images.jpg" alt="Entrenador" width="200">

Estado: Situación actual de un elemento del sistema, como una matrícula, una reserva, un pago o una máquina. Permite identificar su condición en un momento determinado.

### G

Gimnasio: Instalación destinada a la práctica de ejercicio físico y actividades deportivas que dispone de espacios, equipamiento y profesionales para atender a sus usuarios.

### H

Horario: Intervalo de tiempo establecido para determinar cuándo comienza y termina una clase o actividad deportiva.

<img src="horario.avif" alt="Horario" width="200">

### M

Mantenimiento de la matrícula: Control de la vigencia de la inscripción de un socio en el gimnasio, teniendo en cuenta sus fechas de inicio y finalización y su estado.

Matrícula: Registro que vincula a un socio con un plan de membresía durante un periodo determinado y establece las condiciones de su inscripción en el gimnasio.

Máquina de musculación: Equipamiento deportivo diseñado para realizar ejercicios de fuerza y trabajar uno o varios grupos musculares.

<img src="maquinas.webp" alt="Máquinas de musculación" width="200">

Músculo: Tejido del cuerpo humano que permite producir movimiento mediante su contracción. En el ámbito del entrenamiento, los músculos se agrupan según las zonas del cuerpo que se trabajan durante los ejercicios: pierna, brazo, pecho y espalda.

<img src="download.jpg" alt="Músculos" width="200">

### P

Pago: Operación económica mediante la cual un socio abona una cantidad correspondiente a los servicios o a la membresía del gimnasio.

Plan de membresía: Modalidad de inscripción que establece las condiciones económicas y temporales de acceso a los servicios del gimnasio, como su precio y duración.

### R

Reserva: Registro mediante el cual un socio solicita una plaza para participar en una clase dirigida. Su gestión permite controlar las plazas disponibles y la asistencia prevista.

### S

Sala: Espacio físico del gimnasio destinado a la realización de actividades deportivas o a la ubicación de equipamiento de entrenamiento.

Socio: Persona inscrita en el gimnasio que dispone de una matrícula asociada a un plan de membresía.

[↑ Volver al índice](#índice)

## 3. Visión general del sistema

Legion Gym contará con un Sistema de Información diseñado para centralizar y automatizar las principales tareas administrativas y deportivas del gimnasio. El sistema permitirá gestionar los socios, las matrículas, los planes de membresía, los pagos, los entrenadores, las salas, las clases dirigidas y las reservas.

La aplicación estará orientada a tres tipos de usuarios: el personal de administración, los entrenadores y los socios. Cada perfil dispondrá de unas funcionalidades específicas según sus responsabilidades y necesidades dentro del centro.

El objetivo principal del sistema será mejorar la organización interna de Legion Gym, reducir los errores administrativos y facilitar el acceso a la información. Para ello, se establecerán controles automáticos que permitan comprobar la vigencia de las matrículas, gestionar las plazas disponibles en las clases y evitar conflictos en la asignación de entrenadores, salas y horarios.

Además, el sistema deberá mantener la información centralizada y actualizada para que los distintos usuarios puedan consultar los datos que necesiten según sus permisos.

### 3.1. Requisitos generales

Los requisitos generales definen las funcionalidades y condiciones básicas que deberá cumplir el Sistema de Información de Legion Gym para satisfacer las necesidades del gimnasio.

#### 3.1.1. Gestión de socios

El sistema deberá permitir al personal de administración registrar nuevos socios, consultar sus datos, modificarlos y gestionar su baja cuando corresponda. Para cada socio se almacenará la información necesaria para su identificación y contacto, así como los datos relacionados con su matrícula y su historial de pagos.

Cada socio deberá disponer de un identificador único que permita distinguirlo del resto de usuarios y relacionar correctamente toda su información dentro del sistema.

En relación a los socios, además, la aplicación permitirá crear y gestionar diferentes planes de membresía, estableciendo sus precios, duración y condiciones de acceso a las instalaciones y actividades del gimnasio.

El sistema deberá registrar las matrículas de los socios, incluyendo sus fechas de inicio y finalización y su estado actual. También deberá controlar su vigencia para impedir que los socios con una matrícula caducada o inactiva puedan realizar reservas que requieran una inscripción válida.

Asimismo, se deberán evitar registros duplicados de matrículas activas cuando no estén permitidos por las normas del gimnasio.

#### 3.1.2. Gestión de pagos

El sistema deberá permitir registrar y consultar los pagos asociados a las matrículas de los socios. Para cada operación se almacenarán datos como el importe, la fecha, el método de pago y el estado del pago.

El personal de administración podrá comprobar qué socios tienen pagos pendientes y consultar el historial de operaciones económicas. El sistema deberá mantener diferenciados los pagos realizados, pendientes y rechazados, cuando corresponda.

#### 3.1.3. Gestión de entrenadores

La aplicación permitirá registrar y actualizar la información de los entrenadores, incluyendo sus datos identificativos, sus especialidades deportivas y las clases que tienen asignadas.

Cada entrenador podrá consultar su agenda para conocer las actividades que debe impartir, los horarios correspondientes, las salas asignadas y el número de reservas registradas en cada clase.

El sistema deberá impedir que un mismo entrenador tenga asignadas dos clases incompatibles en el mismo intervalo horario.

#### 3.1.4. Gestión de salas y actividades deportivas

El sistema permitirá registrar las salas disponibles en Legion Gym y definir sus características principales, como su nombre, su tipo de actividad y su capacidad máxima.

Se podrán organizar actividades relacionadas con las diferentes disciplinas del gimnasio, como musculación, powerlifting, calistenia, CrossFit y entrenamiento funcional.

La aplicación deberá controlar la disponibilidad de las salas y evitar que se programen actividades simultáneas incompatibles en un mismo espacio. También deberá impedir que una clase supere la capacidad máxima establecida.

En relación con la gestión de salas, el sistema deberá permitir crear, modificar y consultar las clases dirigidas, indicando su actividad, entrenador responsable, sala, fecha, hora de inicio, hora de finalización y número máximo de participantes.

Antes de confirmar una nueva clase o modificar una existente, se deberán comprobar los posibles conflictos de horario y la disponibilidad de los recursos necesarios.

Los socios podrán consultar la programación de las clases para conocer qué actividades se ofrecen y cuándo se realizan.

#### 3.1.5. Gestión de reservas

La aplicación permitirá a los socios reservar plazas en las clases dirigidas que tengan disponibles.

Antes de confirmar una reserva, el sistema deberá comprobar que el socio dispone de una matrícula válida, que la clase admite nuevas reservas, que todavía quedan plazas libres y que la actividad no ha comenzado.

También se deberá impedir que un mismo socio tenga varias reservas para una misma sesión cuando estas sean incompatibles con las normas del gimnasio.

El personal autorizado podrá consultar el listado de participantes de cada clase y gestionar las reservas cuando sea necesario.

#### 3.1.6. Control de acceso según el tipo de usuario

El sistema deberá distinguir entre el personal de administración, los entrenadores y los socios mediante un mecanismo de identificación y control de permisos.

- **Administración:** podrá gestionar los socios, las matrículas, los planes de membresía, los pagos, los entrenadores, las salas, las actividades, los horarios y las reservas.
- **Entrenadores:** podrán consultar sus horarios, las clases asignadas y los participantes inscritos en sus sesiones.
- **Socios:** podrán consultar su información personal, el estado de su matrícula, sus pagos y la programación de clases, además de realizar y cancelar reservas conforme a las normas establecidas.

Cada usuario únicamente podrá acceder a las funciones y los datos autorizados para su perfil.

#### 3.1.7. Consulta de información y disponibilidad

El sistema deberá facilitar la consulta de información actualizada sobre las clases, sus horarios, las salas disponibles y las plazas libres.

También deberá permitir consultar los datos relacionados con los socios, las matrículas, los pagos y las actividades, según los permisos de cada usuario.

La información deberá presentarse de forma clara y organizada para facilitar las tareas administrativas y mejorar la experiencia de los socios y entrenadores.

#### 3.1.8. Seguridad e integridad de los datos

La aplicación deberá proteger la información almacenada mediante controles de acceso y validaciones que eviten operaciones incorrectas.

Los datos de los socios, las matrículas, los pagos, los entrenadores y las reservas deberán mantenerse relacionados de forma coherente. Además, el sistema deberá evitar la pérdida de información y contemplar mecanismos de copia de seguridad y recuperación de los datos.

Por último, las operaciones que modifiquen información importante deberán realizarse de forma controlada para mantener la integridad de la información del gimnasio.

### 3.2. Usuarios del sistema

Los usuarios del sistema son aquellas personas las cuales van a utilizar la aplicación y realizar operaciones con ella. En nuestro sistema de gestión del  Gimnasio, tenemos tres usuarios posibles, que son el administrador del gimnasio, el socio y el entrenador. Cada uno tendrá diferentes responsabilidades y funcionalidades según su papel dentro del gimnasio.

El administrador del gimnasio es quien gestiona la información general del gimnasio. Tendrá acceso a las funciones de gestión de socios, planes de membresía, matrículas, entrenadores, clases, salas, horarios y pagos. Su función principal será garantizar el correcto funcionamiento y la organización de las actividades del gimnasio.

El socio será el usuario que esté inscrito en el gimnasio y utilice el sistema para consultar y gestionar su actividad. Podrá consultar el estado y la fecha de finalización de su matrícula, visualizar las clases disponibles y sus horarios, realizar o cancelar reservas y consultar la información de sus pagos.

El entrenador será el profesional encargado de impartir las clases y actividades del gimnasio. A través del sistema podrá consultar las clases que tiene asignadas, revisar sus horarios y las salas en las que se desarrollan, así como consultar las reservas de sus clases para conocer la asistencia prevista.

[↑ Volver al índice](#índice)

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.01. Consulta de socios
-   Como administrador del gimnasio quiero consultar los datos de los socios para mantener actualizada su información personal.

##### Prueba de aceptación

- Comprobar que el administrador puede registrar un socio introduciendo sus datos personales y que el sistema almacena correctamente la información.
  
- Comprobar que el administrador puede consultar los datos de un socio registrado y modificar su información, verificando que los cambios quedan guardados.
  
- Comprobar que el sistema impide registrar un socio cuando faltan datos obligatorios o cuando los datos introducidos no cumplen los formatos establecidos.
  
- Se debe aplicar la regla de negocio R.N.10.

#### R.F.02. Consulta de planes
-   Como administrador del gimnasio quiero consultar los planes de membresía para gestionar las diferentes opciones disponibles para los socios.

##### Prueba de aceptación

- Comprobar que el administrador puede crear un plan de membresía indicando sus características, duración y precio.
  
- Comprobar que el administrador puede consultar los planes registrados y modificar sus datos, verificando que los cambios se guardan correctamente.
  
- Comprobar que el sistema impide crear un plan con datos obligatorios incompletos, una duración no válida o un precio negativo.
  
- Se debe aplicar la regla de negocio R.N.07.

#### R.F.03. Consulta de matrículas
-   Como administrador del gimnasio quiero consultar las matrículas de los socios, indicando el plan, la fecha de inicio y la fecha de fin para
  controlar la vigencia de sus membresías.

##### Prueba de aceptación

- Comprobar que el administrador puede registrar una matrícula para un socio, asociándola a un plan e indicando las fechas de inicio y finalización.
  
- Comprobar que el sistema permite consultar las matrículas registradas y muestra correctamente el plan asociado y su periodo de vigencia.
  
- Comprobar que el sistema impide registrar una matrícula con una fecha de finalización anterior a la fecha de inicio.
  
- Comprobar que el sistema impide que un socio tenga más de una matrícula activa simultáneamente.
  
- Se debe aplicar la regla de negocio R.N.02 y la regla de negocio R.N.06.

#### R.F.04. Consulta del estado de la matrícula
-   Como socio quiero consultar el estado y la fecha de finalización de mi matrícula para saber si mi membresía está activa y cuándo caduca.


##### Prueba de aceptación

- Comprobar que un socio puede consultar su matrícula y visualizar su estado y su fecha de finalización.
  
- Comprobar que el sistema muestra la matrícula como activa cuando la fecha actual se encuentra dentro de su periodo de vigencia y como caducada cuando ha finalizado dicho periodo.
  
- Comprobar que un socio únicamente puede consultar la información de sus propias matrículas y no la de otros socios.
  
- Se debe aplicar la regla de negocio R.N.06 y la regla de negocio R.N.10.

#### R.F.05. Consulta de entrenadores
-   Como administrador del gimnasio quiero registrar y gestionar los datos de los entrenadores y su especialidad para mantener actualizada la información del personal encargado de las clases.
  
##### Prueba de aceptación

- Comprobar que el administrador puede registrar un entrenador indicando sus datos personales y su especialidad.
  
- Comprobar que el administrador puede consultar la información de un entrenador registrado y modificar sus datos, verificando que los cambios se guardan correctamente.
  
- Comprobar que el sistema impide registrar un entrenador cuando faltan datos obligatorios o la información introducida no cumple los formatos establecidos.

#### R.F.06. Consulta de clases
-   Como administrador del gimnasio quiero consultar y gestionar las clases, indicando su nombre, descripción, duración, capacidad máxima, y entrenador para organizar la oferta de actividades del gimnasio.

##### Prueba de aceptación

- Comprobar que el administrador puede crear una clase indicando su nombre, descripción, duración, capacidad máxima, entrenador, sala y horario.
  
- Comprobar que el administrador puede consultar las clases registradas y modificar sus datos, verificando que los cambios se guardan correctamente.
  
- Comprobar que el sistema no permite crear una clase sin entrenador, sala u horario asignado.
  
- Comprobar que la capacidad máxima de una clase no supera la capacidad de la sala en la que se realiza.
  
- Comprobar que el sistema impide asignar a un entrenador una clase cuyo horario se solape con otra clase que tenga asignada.
  
- Se debe aplicar la regla de negocio R.N.03, la regla de negocio R.N.08, la regla de negocio R.N.11 y la regla de negocio R.N.12.

#### R.F.07. Consulta de salas
- Como administrador del gimnasio quiero consultar y gestionar las salas, indicando su capacidad y ubicación para organizar los espacios donde se realizan las clases.

##### Prueba de aceptación

- Comprobar que el administrador puede registrar una sala indicando su capacidad y ubicación.
  
- Comprobar que el administrador puede consultar las salas registradas y modificar sus datos, verificando que los cambios se guardan correctamente.
  
- Comprobar que el sistema impide registrar una sala con una capacidad igual o inferior a cero o sin los datos obligatorios.
  
- Comprobar que el sistema impide asignar una misma sala a dos clases cuyos horarios se solapen.
  
- Se debe aplicar la regla de negocio R.N.08 y la regla de negocio R.N.12.

#### R.F.08. Consulta de horarios
- Como administrador del gimnasio quiero establecer y consultar los horarios de las clases para organizar la programación de actividades del gimnasio.

##### Prueba de aceptación

- Comprobar que el administrador puede establecer un horario para una clase indicando su fecha y hora de inicio y finalización.
  
- Comprobar que el administrador puede consultar los horarios de las clases y visualizar correctamente la fecha, la hora, la sala y el entrenador asignados.
  
- Comprobar que el sistema impide establecer un horario cuya hora de finalización sea anterior o igual a la hora de inicio.
  
- Comprobar que el sistema impide programar dos clases en la misma sala durante periodos que se solapen.
  
- Comprobar que el sistema impide asignar al mismo entrenador dos clases cuyos horarios se solapen.
  
- Se debe aplicar la regla de negocio R.N.03, la regla de negocio R.N.11 y la regla de negocio R.N.12.

#### R.F.09. Consultar de reservas
- Como socio quiero  consultar mis reservas y cancelar mi asistencia a las clases para poder organizar mi participación en las actividades del gimnasio.

##### Prueba de aceptación

- Comprobar que un socio con una matrícula activa puede reservar una clase cuyo horario todavía no haya comenzado y que disponga de plazas libres.
 
- Comprobar que un socio puede cancelar una reserva realizada previamente y que la plaza queda disponible para otro socio.
  
- Comprobar que el sistema impide realizar una reserva cuando el socio no tiene una matrícula activa o su matrícula ha caducado.
  
- Comprobar que el sistema impide realizar una reserva cuando la clase ha comenzado o cuando se ha alcanzado la capacidad máxima permitida.
  
- Comprobar que el sistema impide que un socio realice varias reservas para una misma clase.
  
- Se debe aplicar la regla de negocio R.N.01, la regla de negocio R.N.04, la regla de negocio R.N.05, la regla de negocio R.N.10 y la regla de negocio R.N.13.

#### R.F.10. Consulta de pagos
- Como administrador del gimnasio quiero registrar y consultar los pagos realizados por los socios, indicando el importe, la fecha, el método de pago y el estado para llevar un control de los pagos y de las matrículas.

##### Prueba de aceptación

- Comprobar que el administrador puede registrar un pago asociado a un socio, indicando el importe, la fecha, el método de pago y el estado.

- Comprobar que el administrador puede consultar los pagos registrados y visualizar correctamente la información de cada operación.
 
- Comprobar que el sistema impide registrar pagos con importes iguales o inferiores a cero o con datos obligatorios incompletos.
  
- Comprobar que el sistema permite identificar los pagos asociados a un socio y a la matrícula correspondiente.
 
- Comprobar que el sistema conserva el estado registrado de cada pago y permite consultar si se encuentra pendiente, realizado o rechazado, según los estados definidos por el sistema.
 
- Se debe aplicar la regla de negocio R.N.09.

#### R.F.11. Consulta de máquinas
- Como administrador del gimnasio quiero registrar y consultar las máquinas de cada sala, su estado y los músculos que trabajan para controlar el equipamiento del gimnasio.

##### Prueba de aceptación

- Comprobar que el administrador puede registrar una máquina indicando su sala, nombre, tipo, marca, modelo, estado y fecha de adquisición.

- Comprobar que el administrador puede asociar a cada máquina los músculos que trabaja.

- Comprobar que el administrador puede consultar las máquinas de una sala y modificar su estado (operativa, en mantenimiento o averiada).

#### R.F.12. Consulta de administradores
- Como administrador del gimnasio quiero registrar y consultar los datos del personal de administración para controlar quién tiene permisos de gestión del sistema.

##### Prueba de aceptación

- Comprobar que un administrador puede registrar un nuevo perfil de administrador introduciendo sus datos personales obligatorios (DNI, nombre, apellidos, teléfono y email) y que el sistema almacena correctamente la información.

- Comprobar que el sistema permite consultar y modificar los datos de un administrador registrado, verificando que los cambios quedan guardados.

- Comprobar que el sistema impide registrar un administrador con datos obligatorios incompletos, con formato incorrecto o con un DNI ya existente en el sistema sin vincularlo como persona existente.

- Comprobar que el sistema impide eliminar el único administrador activo del gimnasio.

- Se debe aplicar la regla de negocio R.N.10 y la regla de negocio R.N.14.

#### 4.1.1. Requisitos de información

##### R.I.01.Consulta de la agenda y listado de participantes para entrenadores

Como entrenador quiero consultar mi agenda de clases y el listado de socios inscritos en cada sesión para conocer las actividades que debo impartir y la asistencia prevista.

**Prueba de aceptación**
- Comprobar que un entrenador puede visualizar su calendario de clases asignadas con sus respectivos horarios, salas y tipos de actividad.

- Comprobar que el entrenador puede acceder al listado actualizado de socios que han reservado plaza en una de sus clases.

- Comprobar que un entrenador únicamente puede visualizar la información correspondiente a sus propias clases y no las de otros compañeros.

- Se debe aplicar la regla de negocio R.N.03.

##### R.I.02. Consulta del historial de pagos y recibos para socios

Como socio quiero consultar mi historial de pagos realizados y pendientes para llevar un control de mis cuotas y comprobar el estado de mis transacciones.

**Prueba de aceptación**
- Comprobar que un socio puede acceder a una pantalla de resumen donde se listan todas sus operaciones económicas (pagos realizados, pendientes o rechazados).

- Comprobar que para cada pago se muestra correctamente la fecha, el importe, el método de pago y el estado del mismo.

- Comprobar que un socio únicamente puede consultar sus propios datos de pago y nunca los de otros usuarios del gimnasio.

- Se debe aplicar la regla de negocio R.N.09 y la regla de negocio R.N.10.

#### R.I.03. Consulta general de la ocupación de salas y aforos para la administración

Como administrador del gimnasio quiero consultar el estado de ocupación actual y programada de las distintas salas para optimizar el espacio y evitar problemas de capacidad.

**Prueba de aceptación**

- Comprobar que el administrador puede ver un panel con el listado de salas, su capacidad máxima y las actividades o clases que se están realizando en tiempo real o en un horario determinado.

- Comprobar que el sistema muestra alertas visuales o indicadores cuando una sala se encuentra próxima a su límite de capacidad o experimenta solapamientos.

- Comprobar que la información se actualiza de manera coherente cada vez que se añade una nueva clase o se realiza una reserva.

- Se debe aplicar la regla de negocio R.N.04, la regla de negocio R.N.08 y la regla de negocio R.N.12.

#### R.I.04. Consulta de la programación de clases dirigidas para los socios

Como socio quiero consultar la programación completa de clases dirigidas disponibles en el gimnasio filtrando por disciplina, horario o entrenador para planificar mis entrenamientos semanales.

**Prueba de aceptación**

- Comprobar que un socio puede visualizar la parrilla de clases semanales organizadas por zonas o disciplinas (CrossFit, calistenia, etc.).

- Comprobar que el sistema muestra el número de plazas libres restantes en cada clase antes de que el socio intente realizar su reserva.

- Comprobar que las clases que ya han comenzado o que no disponen de plazas libres se muestran claramente indicadas con su estado correspondiente.

- Se debe aplicar la regla de negocio R.N.04 y la regla de negocio R.N.05.
  
#### R.I.05. Consulta de máquinas por grupo muscular para los socios

Como socio quiero consultar qué máquinas hay en el gimnasio y qué músculos trabaja cada una para organizar mi entrenamiento libre.

**Prueba de aceptación**

- Comprobar que un socio puede filtrar las máquinas por grupo muscular (pierna, brazo, pecho o espalda).

- Comprobar que para cada máquina se muestra su nombre, la sala en la que está y su estado.

- Comprobar que las máquinas averiadas o en mantenimiento aparecen indicadas como no disponibles.

#### 4.1.2. Reglas de negocio

##### R.N.01. Matrícula activa para realizar reservas
-   Un socio debe tener una matrícula activa para poder realizar una reserva en una clase.
-   Una persona sin matrícula intenta realizar una reserva, pero no le deja.
-   Una persona con matrícula intenta realizar una reserva y si le deja.

##### R.N.02. Una única matrícula activa
-   Un socio no puede tener más de una matrícula activa al mismo tiempo.
-   Una persona sin matrícula intenta activar una y lo hace sin problema.
-   Una persona con matrícula intenta activar otra y no le deja.

##### R.N.03. Asignación de clases
-   Cada clase debe estar asociada a un entrenador, una sala y un horario determinado.
-   Se intenta hacer una clase pero no tiene entrenador, sala, u horario y no lo permite.
-   Se intenta hacer una clase con entrenador, sala, y horario asignados y lo permite.

##### R.N.04. Capacidad máxima de las clases
-   El número de reservas de una clase no puede superar la capacidad máxima de la clase.
-   Se intenta reservar una clase que ya cumple la capacidad máxima, y no lo permite.
-   Se intenta reservar una clase que aún no cumple la capacidad máxima y lo permite.
  
##### R.N.05. Restricciones para realizar reservas
-   Un socio no puede reservar una clase cuyo horario ya haya comenzado.
-   Un socio intenta hacer una reserva de una clase ya comenzada, y no lo permite.
-   Un socio intenta hacer una reserva de una clase aún no comenzada y se lo permite.

##### R.N.06. Restricciones para gestionar matrículas
-  La fecha de finalización de una matrícula debe ser posterior a su fecha de inicio. El estado de la matrícula debe determinarse a partir de su periodo de vigencia y de las condiciones de activación establecidas por el sistema.
-  Se intenta crear una matrícula con fecha de finalización anterior a la de inicio, y no lo permite.
-  Se intenta crear una matrícula con fecha de finalización posterior a la de inicio, y lo permite.
  
##### R.N.07. Restricciones para definir planes de membresía
-  El precio de un plan de membresía no puede ser negativo y su duración debe ser un valor válido y superior a cero.
-  Se intenta crear un plan de membresía con valor negativo y duración 0, y no lo permite.
-  Se intenta crear un plan de membresía con valor positivo y duración superior a 0, y lo permite.

##### R.N.08. Restricciones para asignar capacidades a salas y clases
-  La capacidad de una sala debe ser un número entero positivo. Ninguna clase podrá tener una capacidad máxima superior a la capacidad de la sala asignada.
-  Se intenta asignar una capacidad negativa a la sala, y no lo permite.
-  Se intenta asignar una capacidad positiva a la sala y lo permite.

##### R.N.09. Restricciones para registrar pagos
-  El importe de un pago debe ser superior a cero. El sistema debe validar el importe y los datos obligatorios antes de registrar la operación.
-  Se intenta realizar un pago con coste menor o igual a 0, y no lo permite.
-  Se intenta realizar un pago con coste mayor a 0 y lo permite.

##### R.N.10. Restricciones para consultar y gestionar información personal
-  Cada socio únicamente podrá consultar su propia información personal, sus matrículas y los datos relacionados con sus reservas y pagos. El administrador podrá consultar y gestionar la información de los socios de acuerdo con sus permisos.
-  Un socio intenta consultar los datos y matrícula de otro socio, y no lo permite.
-  Un socio intenta consultar los datos y matrícula propios y lo permite.

##### R.N.11. Restricciones para asignar horarios a entrenadores
-  Un entrenador no puede tener asignadas dos clases cuyos horarios se solapen. El sistema debe comprobar la disponibilidad del entrenador antes de guardar o modificar la programación de una clase.
-  Se intenta asignar a un entrenador varias clases cuyos horarios solapan, y no lo permite.
-  Se intenta asignar a un entrenador varias clases cuyos horarios no solapan y lo permite.

##### R.N.12. Restricciones para asignar horarios a salas
-  Una sala no puede estar asignada a dos clases cuyos horarios se solapen. El sistema debe comprobar la disponibilidad de la sala antes de guardar o modificar la programación de una clase.
-  Se intenta asignar a una sala varias clases cuyos horarios solapan, y no lo permite.
-  Se intenta asignar a una sala varias clases cuyos horarios no solapan y lo permite.

##### R.N.13. Restricciones para registrar reservas de una misma clase
-  Un socio no puede mantener más de una reserva activa para una misma clase programada. Si ya dispone de una reserva activa, el sistema debe impedir que registre otra para esa misma sesión.
-  Un socio intenta hacer una reserva a una clase que ya tiene reservada, y no lo permite.
-  Un socio intenta hacer una reserva a una clase que no tiene reservada y lo permite.

##### R.N.14. Restricciones para permanencia de administrador activo
- El sistema debe contar en todo momento con al menos un administrador registrado y activo para garantizar la gestión y el mantenimiento operativo del gimnasio.
- Se intenta dar de baja o eliminar al último administrador del sistema, y el sistema no lo permite.
- Se intenta dar de baja a un administrador cuando existe al menos otro administrador activo, y el sistema sí lo permite.

[↑ Volver al índice](#índice)

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

<img src="ModeloConceptual.jpeg" alt="Modelo Conceptual" width="1000">

### 5.2. Escenarios de prueba

Los escenarios comprueban que el modelo conceptual representa situaciones reales de Legion Gym y que las restricciones permiten distinguir los casos válidos de los que deben rechazarse.

En los diagramas de objetos:

- Los objetos y enlaces en negro son válidos.
- Los objetos y enlaces en rojo discontinuo son los que el sistema rechaza.
- Los valores en rojo son los que incumplen la restricción.
- Las notas indican la regla de negocio que justifica el rechazo.
- EP-01 muestra el modelo completo. En el resto se incluyen solo los objetos, atributos y enlaces relevantes para la regla comprobada.

| Escenario | Situación | Tipo | Restricción comprobada |
|:---|:---|:---|:---|
| EP-01 | Funcionamiento habitual del gimnasio | Válido | R.N.01, R.N.03, R.N.04, R.N.05, R.N.06, R.N.07, R.N.08, R.N.09, R.N.13 (caso permitido) |
| EP-02 | Jerarquía de personas {solapada, completa} | Válido y rechazado | Generalización de Persona |
| EP-03 | Reserva con y sin matrícula activa | Válido y rechazado | R.N.01 |
| EP-04 | Segunda matrícula activa | Rechazado | R.N.02 |
| EP-05 | Clase sin todos sus recursos | Válido y rechazado | R.N.03 |
| EP-06 | Aforo de la clase completo | Válido y rechazado | R.N.04 |
| EP-07 | Reserva de una clase ya comenzada | Válido y rechazado | R.N.05 |
| EP-08 | Validación de matrículas, planes y cuotas | Válido y rechazado | R.N.06, R.N.07, R.N.09 |
| EP-09 | Capacidad de salas y clases | Válido y rechazado | R.N.08 |
| EP-10 | Acceso a la información personal | Válido y rechazado | R.N.10 |
| EP-11 | Horarios solapados de un entrenador | Válido y rechazado | R.N.11 |
| EP-12 | Horarios solapados en una sala | Válido y rechazado | R.N.12 |
| EP-13 | Reserva duplicada de una clase | Válido y rechazado | R.N.13 |

#### EP-01. Funcionamiento habitual del gimnasio

**Restricción comprobada:** R.N.01, R.N.03, R.N.04, R.N.05, R.N.06, R.N.07, R.N.08, R.N.09, R.N.13 (caso permitido).

**Descripción:** Lucía se da de alta con el plan Semestral y su matrícula está activa. Paga la cuota de noviembre y, el jueves 05/11/2026, reserva plaza en la clase WOD CrossFit del lunes siguiente, de 18:00 a 19:00. Diego imparte la clase en el Box CrossFit, con capacidad para 20 personas, donde hay un remo que trabaja la espalda. Este escenario instancia todas las clases y asociaciones del modelo.

**Resultado esperado:** El sistema acepta todos los objetos y enlaces: se cumplen las multiplicidades y las reglas de negocio.

<img width="1549" height="983" alt="EP-01" src="https://github.com/user-attachments/assets/7feefefc-46f6-4233-9ac8-65c1a219e99d" />


#### EP-02. Jerarquía de personas {solapada, completa}

**Restricción comprobada:** Generalización de Persona.

**Descripción:** Marta es entrenadora de calistenia y también está matriculada como socia. Se intenta registrar además a Ana, de quien solo se conocen sus datos personales, sin ser socia, entrenadora ni administradora.

**Resultado esperado:** Se acepta a Marta porque la jerarquía es solapada y una persona puede ser socia y entrenadora a la vez. Se rechaza a Ana porque la jerarquía es completa.

<img width="1026" height="518" alt="EP-02" src="https://github.com/user-attachments/assets/38b2e1cb-4a05-488a-a9ed-a0a23dc09827" />


#### EP-03. Reserva con y sin matrícula activa

**Restricción comprobada:** R.N.01.

**Descripción:** Lucía, con la matrícula activa, reserva plaza en WOD CrossFit. Pablo, cuya matrícula caducó el 31/08/2026, intenta reservar en la misma clase.

**Resultado esperado:** Se registra la reserva de Lucía y se rechaza la de Pablo.

<img width="859" height="669" alt="EP-03" src="https://github.com/user-attachments/assets/6e8784e7-ee1d-4c2e-a9ca-465ceaf98381" />


#### EP-04. Segunda matrícula activa

**Restricción comprobada:** R.N.02.

**Descripción:** Lucía tiene una matrícula activa hasta el 28/02/2027 y se intenta registrarle otra del plan Mensual para noviembre, cuyo periodo coincide con el de la primera.

**Resultado esperado:** Se conserva la matrícula `mat1` y se rechaza `mat4`. Un socio sin matrícula activa sí podría activar una sin problema.

<img width="886" height="528" alt="EP-04" src="https://github.com/user-attachments/assets/667c3c75-8130-4ccb-be1b-9473eace135e" />


#### EP-05. Clase sin todos sus recursos

**Restricción comprobada:** R.N.03.

**Descripción:** La clase WOD CrossFit tiene entrenador, sala y horario. Se intenta crear la clase Técnica de sentadilla indicando únicamente la sala.

**Resultado esperado:** Se acepta WOD CrossFit y se rechaza Técnica de sentadilla hasta que tenga entrenador y horario.

<img width="1229" height="438" alt="EP-05" src="https://github.com/user-attachments/assets/0decea0d-3175-4b6a-b5df-66debdbe69f1" />


#### EP-06. Aforo de la clase completo

**Restricción comprobada:** R.N.04.

**Descripción:** La sala Plataforma 1 tiene capacidad para 2 personas, igual que la clase Peso muerto avanzado. Lucía y Pablo ocupan las dos plazas y Sara intenta realizar una tercera reserva. Los tres tienen la matrícula activa.

**Resultado esperado:** Se aceptan las dos primeras reservas y se rechaza la tercera. Si se cancelase una reserva activa, Sara podría reservar.

<img width="1351" height="719" alt="EP-06" src="https://github.com/user-attachments/assets/c6067efa-08e9-47ee-ac47-491f5c2ac304" />


#### EP-07. Reserva de una clase ya comenzada

**Restricción comprobada:** R.N.05.

**Descripción:** El lunes 09/11/2026, la clase WOD CrossFit empieza a las 18:00. Lucía reserva a las 17:30 y Sara lo intenta a las 18:10, cuando la sesión ya ha comenzado. Ambas tienen la matrícula activa y quedan plazas.

**Resultado esperado:** Se acepta la reserva de Lucía y se rechaza la de Sara.

<img width="929" height="599" alt="EP-07" src="https://github.com/user-attachments/assets/0145d9cb-d895-4ccd-be49-7985d4d4e164" />


#### EP-08. Validación de matrículas, planes y cuotas

**Restricción comprobada:** R.N.06, R.N.07, R.N.09.

**Descripción:** Se comprueban los valores de tres pares de objetos. Se omiten sus enlaces porque las reglas solo dependen de sus atributos: una matrícula que termina antes de empezar, un plan con precio negativo y duración 0, y una cuota de importe 0.

**Resultado esperado:** Se aceptan `mat_ok`, `plan_ok` y `cuota_ok`. Se rechazan `mat_mal`, `plan_mal` y `cuota_mal`.

<img width="731" height="953" alt="EP-08" src="https://github.com/user-attachments/assets/5c1f2c64-2c3b-48fd-a252-547ec42826c2" />


#### EP-09. Capacidad de salas y clases

**Restricción comprobada:** R.N.08.

**Descripción:** En el Box CrossFit, con capacidad 20, se programa WOD CrossFit para 20 personas y se intenta programar WOD Open para 25. También se intenta registrar una sala con capacidad negativa.

**Resultado esperado:** Se acepta WOD CrossFit. Se rechazan WOD Open y Sala Anexa.

<img width="921" height="470" alt="EP-09" src="https://github.com/user-attachments/assets/1a310313-764e-458b-8263-fb85254c7d38" />


#### EP-10. Acceso a la información personal

**Restricción comprobada:** R.N.10.

**Descripción:** Con los mismos objetos, Lucía consulta su matrícula e intenta consultar también la de Pablo. El administrador puede consultar ambas. El diagrama no representa un cambio en los datos, sino a qué objetos puede acceder cada usuario.

**Resultado esperado:** Lucía obtiene los datos de `mat1`, y el sistema deniega su acceso a `mat3`.

<img width="927" height="550" alt="EP-10" src="https://github.com/user-attachments/assets/898c5db8-d8bd-4f0e-8d12-748a91edafa4" />


#### EP-11. Horarios solapados de un entrenador

**Restricción comprobada:** R.N.11.

**Descripción:** Diego imparte los lunes WOD CrossFit, de 18:00 a 19:00, y Funcional, de 19:00 a 20:00. Se intenta asignarle también HIIT, de 18:30 a 19:30.

**Resultado esperado:** Se aceptan las dos primeras clases, que son consecutivas pero no se solapan. Se rechaza HIIT.

<img width="1302" height="533" alt="EP-11" src="https://github.com/user-attachments/assets/323101d4-4007-4317-906c-745f6f5f27dc" />


#### EP-12. Horarios solapados en una sala

**Restricción comprobada:** R.N.12.

**Descripción:** El Box CrossFit alberga WOD CrossFit los lunes de 18:00 a 19:00 y Movilidad los martes a la misma hora. Se intenta programar Kettlebells los lunes de 18:45 a 19:45 en esa sala.

**Resultado esperado:** Se aceptan WOD CrossFit y Movilidad, que se imparten en días distintos. Se rechaza Kettlebells.

<img width="1353" height="533" alt="EP-12" src="https://github.com/user-attachments/assets/b7aaeea4-9433-4e7f-91d9-e7ad7080e9d3" />


#### EP-13. Reserva duplicada de una clase

**Restricción comprobada:** R.N.13.

**Descripción:** Lucía reserva WOD CrossFit, vuelve a intentar reservar la misma clase y después reserva Movilidad.

**Resultado esperado:** Se aceptan `r1` y `r3`, que son de clases distintas, y se rechaza `r2`.

<img width="985" height="577" alt="EP-13" src="https://github.com/user-attachments/assets/93e6cc91-3b7e-4950-be37-fbcb7dfd9929" />

[↑ Volver al índice](#índice)

## 6. Matrices de trazabilidad

La trazabilidad se divide en tres matrices para que los elementos del modelo conceptual puedan consultarse con claridad. La X indica que el elemento participa en el requisito.

En el modelo, el concepto de pago de los requisitos se representa con la entidad Cuota. Las restricciones son las reglas de negocio R.N.01 a R.N.14 recogidas en el diagrama.

### 6.1. Requisitos y entidades

| Requisito | Persona | Socio | Entrenador | Administrador | Plan | Matrícula | Cuota | Reserva | Clase | Horario | Sala | Máquina | Músculo |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| R.I.01 | X | X | X |   |   |   |   | X | X | X | X |   |   |
| R.I.02 |   | X |   |   |   |   | X |   |   |   |   |   |   |
| R.I.03 |   |   |   |   |   |   |   | X | X | X | X |   |   |
| R.I.04 | X |   | X |   |   |   |   | X | X | X | X |   |   |
| R.I.05 |   |   |   |   |   |   |   |   |   |   | X | X | X |
| R.F.01 | X | X |   |   |   |   |   |   |   |   |   |   |   |
| R.F.02 |   |   |   |   | X |   |   |   |   |   |   |   |   |
| R.F.03 |   | X |   |   | X | X |   |   |   |   |   |   |   |
| R.F.04 |   | X |   |   |   | X |   |   |   |   |   |   |   |
| R.F.05 | X |   | X |   |   |   |   |   |   |   |   |   |   |
| R.F.06 |   |   | X |   |   |   |   |   | X | X | X |   |   |
| R.F.07 |   |   |   |   |   |   |   |   | X | X | X |   |   |
| R.F.08 |   |   | X |   |   |   |   |   | X | X | X |   |   |
| R.F.09 |   | X |   |   |   | X |   | X | X | X | X |   |   |
| R.F.10 |   | X |   |   |   | X | X |   |   |   |   |   |   |
| R.F.11 |   |   |   |   |   |   |   |   |   |   | X | X | X |
| R.F.12 | X |   |   | X |   |   |   |   |   |   |   |   |   |
| R.N.01 |   | X |   |   |   | X |   | X |   |   |   |   |   |
| R.N.02 |   | X |   |   |   | X |   |   |   |   |   |   |   |
| R.N.03 |   |   | X |   |   |   |   |   | X | X | X |   |   |
| R.N.04 |   |   |   |   |   |   |   | X | X |   | X |   |   |
| R.N.05 |   | X |   |   |   | X |   | X | X | X |   |   |   |
| R.N.06 |   |   |   |   |   | X |   |   |   |   |   |   |   |
| R.N.07 |   |   |   |   | X |   |   |   |   |   |   |   |   |
| R.N.08 |   |   |   |   |   |   |   |   | X |   | X |   |   |
| R.N.09 |   |   |   |   |   |   | X |   |   |   |   |   |   |
| R.N.10 | X | X |   | X |   | X | X | X |   |   |   |   |   |
| R.N.11 |   |   | X |   |   |   |   |   | X | X |   |   |   |
| R.N.12 |   |   |   |   |   |   |   |   | X | X | X |   |   |
| R.N.13 |   | X |   |   |   |   |   | X | X |   |   |   |   |
| R.N.14 | X |   |   | X |   |   |   |   |   |   |   |   |   |

### 6.2. Requisitos y asociaciones

| Requisito | Generalización de Persona | contrata | corresponde a | paga | realiza | recibe | alberga | imparte | tiene | contiene | trabaja |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| R.I.01 | X |   |   |   | X | X | X | X | X |   |   |
| R.I.02 |   |   |   | X |   |   |   |   |   |   |   |
| R.I.03 |   |   |   |   |   | X | X |   | X |   |   |
| R.I.04 | X |   |   |   |   | X | X | X | X |   |   |
| R.I.05 |   |   |   |   |   |   |   |   |   | X | X |
| R.F.01 | X |   |   |   |   |   |   |   |   |   |   |
| R.F.02 |   |   |   |   |   |   |   |   |   |   |   |
| R.F.03 |   | X | X |   |   |   |   |   |   |   |   |
| R.F.04 |   | X |   |   |   |   |   |   |   |   |   |
| R.F.05 | X |   |   |   |   |   |   |   |   |   |   |
| R.F.06 |   |   |   |   |   |   | X | X | X |   |   |
| R.F.07 |   |   |   |   |   |   | X |   | X |   |   |
| R.F.08 |   |   |   |   |   |   | X | X | X |   |   |
| R.F.09 |   | X |   |   | X | X | X |   | X |   |   |
| R.F.10 |   | X |   | X |   |   |   |   |   |   |   |
| R.F.11 |   |   |   |   |   |   |   |   |   | X | X |
| R.F.12 | X |   |   |   |   |   |   |   |   |   |   |
| R.N.01 |   | X |   |   | X |   |   |   |   |   |   |
| R.N.02 |   | X |   |   |   |   |   |   |   |   |   |
| R.N.03 |   |   |   |   |   |   | X | X | X |   |   |
| R.N.04 |   |   |   |   |   | X | X |   |   |   |   |
| R.N.05 |   | X |   |   | X | X |   |   | X |   |   |
| R.N.06 |   |   |   |   |   |   |   |   |   |   |   |
| R.N.07 |   |   |   |   |   |   |   |   |   |   |   |
| R.N.08 |   |   |   |   |   |   | X |   |   |   |   |
| R.N.09 |   |   |   |   |   |   |   |   |   |   |   |
| R.N.10 | X | X |   | X | X |   |   |   |   |   |   |
| R.N.11 |   |   |   |   |   |   |   | X | X |   |   |
| R.N.12 |   |   |   |   |   |   | X |   | X |   |   |
| R.N.13 |   |   |   |   | X | X |   |   |   |   |   |
| R.N.14 | X |   |   |   |   |   |   |   |   |   |   |

### 6.3. Requisitos y restricciones

### 6.3. Requisitos y restricciones

| Requisito | R.N.01 | R.N.02 | R.N.03 | R.N.04 | R.N.05 | R.N.06 | R.N.07 | R.N.08 | R.N.09 | R.N.10 | R.N.11 | R.N.12 | R.N.13 | R.N.14 |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| R.I.01 |   |   | X |   |   |   |   |   |   |   |   |   |   |   |
| R.I.02 |   |   |   |   |   |   |   |   | X | X |   |   |   |   |
| R.I.03 |   |   |   | X |   |   |   | X |   |   |   | X |   |   |
| R.I.04 |   |   |   | X | X |   |   |   |   |   |   |   |   |   |
| R.I.05 |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.01 |   |   |   |   |   |   |   |   |   | X |   |   |   |   |
| R.F.02 |   |   |   |   |   |   | X |   |   |   |   |   |   |   |
| R.F.03 |   | X |   |   |   | X |   |   |   |   |   |   |   |   |
| R.F.04 |   |   |   |   |   | X |   |   |   | X |   |   |   |   |
| R.F.05 |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.06 |   |   | X |   |   |   |   | X |   |   | X | X |   |   |
| R.F.07 |   |   |   |   |   |   |   | X |   |   |   | X |   |   |
| R.F.08 |   |   | X |   |   |   |   |   |   |   | X | X |   |   |
| R.F.09 | X |   |   | X | X |   |   |   |   | X |   |   | X |   |
| R.F.10 |   |   |   |   |   |   |   |   | X |   |   |   |   |   |
| R.F.11 |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.12 |   |   |   |   |   |   |   |   |   | X |   |   |   | X |

[↑ Volver al índice](#índice)

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

Las relaciones se obtienen aplicando al modelo conceptual las reglas de transformación:

- Cada entidad se convierte en una relación con una clave primaria artificial (`...Id`).
- Los atributos que identifican a un objeto en el mundo real se recogen como clave alternativa (AK).
- Las asociaciones 1:N se representan con una clave ajena (FK) en la relación del lado N.
- Las asociaciones M:N se representan con una relación intermedia.
- La jerarquía de Persona se transforma como se justifica en el apartado 7.1.

```
Personas(personaId, dni, nombre, apellidos, telefono, email)
    PK(personaId)
    AK(dni)
    AK(email)

Socios(personaId, fechaNacimiento, fechaAlta)
    PK(personaId)
    FK(personaId)/Personas

Entrenadores(personaId, especialidad)
    PK(personaId)
    FK(personaId)/Personas

Administradores(personaId)
    PK(personaId)
    FK(personaId)/Personas

Planes(planId, nombre, descripcion, precio, duracion)
    PK(planId)
    AK(nombre)

Matriculas(matriculaId, socioId, planId, fechaInicio, fechaFin, estado)
    PK(matriculaId)
    AK(socioId)
    FK(socioId)/Socios
    FK(planId)/Planes

Cuotas(cuotaId, socioId, fechaCuota, importe, metodoPago, estado)
    PK(cuotaId)
    FK(socioId)/Socios

Salas(salaId, nombre, capacidad, ubicacion)
    PK(salaId)
    AK(nombre)

Clases(claseId, salaId, entrenadorId, nombre, descripcion, duracion, capacidadMaxima)
    PK(claseId)
    FK(salaId)/Salas
    FK(entrenadorId)/Entrenadores

Horarios(horarioId, claseId, diaSemana, horaInicio, horaFin)
    PK(horarioId)
    FK(claseId)/Clases

Reservas(reservaId, socioId, claseId, fechaReserva, estado)
    PK(reservaId)
    FK(socioId)/Socios
    FK(claseId)/Clases

Maquinas(maquinaId, salaId, nombre, tipo, marca, modelo, estado, fechaAdquisicion)
    PK(maquinaId)
    FK(salaId)/Salas

Musculos(musculoId, nombre, descripcion)
    PK(musculoId)
    AK(nombre)

MaquinasMusculos(maquinaId, musculoId)
    PK(maquinaId, musculoId)
    FK(maquinaId)/Maquinas
    FK(musculoId)/Musculos
```

### Correspondencia con el modelo conceptual

| Elemento del MC | Multiplicidad | Cómo queda en el MR |
|:---|:---:|:---|
| Generalización de Persona | {solapada, completa} | Personas, Socios, Entrenadores y Administradores (ver 7.1) |
| contrata (Socio – Matrícula) | 1 : 1 | FK `socioId` en Matriculas, que además es AK para que cada socio tenga una sola matrícula |
| corresponde a (Plan – Matrícula) | 1 : 0..* | FK `planId` en Matriculas |
| paga (Socio – Cuota) | 1 : 1..* | FK `socioId` en Cuotas |
| realiza (Socio – Reserva) | 1 : 0..* | FK `socioId` en Reservas |
| recibe (Clase – Reserva) | 1 : 0..* | FK `claseId` en Reservas |
| imparte (Entrenador – Clase) | 1 : 1..* | FK `entrenadorId` en Clases |
| alberga (Sala – Clase) | 1 : 0..* | FK `salaId` en Clases |
| tiene (Clase – Horario) | 1 : 1..* | FK `claseId` en Horarios |
| contiene (Sala – Máquina) | 1 : 1..* | FK `salaId` en Maquinas |
| trabaja (Máquina – Músculo) | 1..* : 1..* | Relación intermedia MaquinasMusculos |

Las multiplicidades mínimas 1..* (por ejemplo, que todo socio tenga al menos una cuota o que toda clase tenga al menos un horario) no se pueden garantizar solo con claves ajenas. Se controlarán en el entregable 3 con disparadores o insertando los datos dentro de una misma transacción.

### Justificación de la 3FN

- **1FN:** todos los atributos son atómicos. Los músculos que trabaja una máquina no se guardan como una lista dentro de Maquinas, sino en la relación MaquinasMusculos. Los horarios de una clase tampoco se guardan dentro de Clases, sino en Horarios.
- **2FN:** todas las relaciones con clave simple la cumplen directamente. En MaquinasMusculos, la única con clave compuesta, no hay atributos no clave.
- **3FN:** no hay dependencias transitivas. Los datos de otra entidad no se copian, sino que se referencian con su clave ajena:
  - Matriculas guarda `planId`, pero no el precio ni la duración del plan.
  - Clases guarda `salaId`, pero no la capacidad de la sala.
  - Reservas guarda `socioId`, pero no el nombre del socio.
  - Horarios guarda `claseId`, pero no la sala ni el entrenador de la clase.

### 7.1. Justificación de la estrategia de transformación de jerarquías

El modelo conceptual tiene una jerarquía: **Persona**, con las subclases **Socio**, **Entrenador** y **Administrador** con las restricciones **{solapada, completa}**.

- **Solapada:** una misma persona puede ser socia y entrenadora a la vez (Marta, en EP-02).
- **Completa:** toda persona debe ser socia, entrenadora, administradora o ambas cosas (por eso se rechaza a Ana en EP-02).

Se ha elegido la estrategia de **una relación para cada clase de la jerarquía** (Personas, Socios, Entrenadores y Administradores). Socios, Entrenadores y Administradores usan como clave primaria `personaId`, que es a la vez clave ajena a Personas.

**Por qué esta estrategia:**

1. **Funciona bien con una jerarquía solapada.** Si Marta es socia y entrenadora (o administradora), sus datos personales (DNI, nombre, apellidos, teléfono y email) se guardan una sola vez en Personas, y solo aparece su `personaId` en Socios y en Entrenadores. No hay datos repetidos.
2. **Las claves ajenas apuntan al tipo correcto.** Matriculas, Cuotas y Reservas referencian a Socios, y Clases referencia a Entrenadores. Así la propia base de datos impide, por ejemplo, que se asigne una clase a alguien que no es entrenador.
3. **No genera valores nulos.** Los atributos propios de cada subclase (`fechaNacimiento` y `fechaAlta` de Socio, `especialidad` de Entrenador) están solo en su relación.

**Por qué se descartan las otras dos:**

- **Una relación para cada subclase concreta (solo Socios, Entrenadores y Administradores):** la jerarquía es completa, así que se podría aplicar. Pero, al ser solapada, una persona que fuese socia y entrenadora tendría sus datos personales duplicados en las dos relaciones. Eso provoca redundancia y posibles incoherencias, por ejemplo cambiar su teléfono en una relación y no en la otra.
- **Una única relación para toda la jerarquía:** Personas tendría `fechaNacimiento`, `fechaAlta`, `especialidad` y tres indicadores (`esSocio`, `esEntrenador`, `esAdministrador`). Habría muchos valores nulos, y las claves ajenas de Reservas o de Clases no podrían garantizar que la persona referenciada sea realmente socia o entrenadora.

**Restricción pendiente:** con esta estrategia, la condición **completa** no se puede garantizar solo con claves. Podría existir una fila en Personas sin su fila en Socios, Entrenadores ni Administradores. Esta restricción se controlará en el entregable 3 con un disparador (trigger) o dando de alta a la persona y su subclase dentro de la misma transacción.

[↑ Volver al índice](#índice)


## 8. Scripts

* [Scripts de creación de tablas y restricciones](./1.scripts_tablas_restricciones.sql)
* [Scripts de creación de funciones y procedimientos](./2.scripts_funciones_procedimientos.sql)
* [Scripts de cursores y listados de consultas](./3.scripts_cursores_consultas.sql)
* [Script de creación de triggers](./4.scripts_triggers.sql)
* [Script de inserción de datos de prueba](./5.script_poblado_tablas.sql)

[↑ Volver al índice](#índice)

-- fin entregable 3 --

## Referencias

- Apuntes y material docente de la asignatura Introducción a la Ingeniería del Software y los Sistemas de Información 1.
- [Documentación oficial de MariaDB](https://mariadb.com/kb/en/).
- [Especificación oficial de UML](https://www.omg.org/spec/UML/).

[↑ Volver al índice](#índice)

