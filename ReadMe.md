# Programacion Logica y Funcional 
<br>

## Carlos Alberto Gonzalez Sosa 21560353  
<br><br><br>

## Funciones, macros y operadores disponibles en lisp

### Definición 
* `defun` (Macro): Define una nueva función.
* `defvar` (Macro): Define una variable global (solo le da valor si no tiene uno).
* `defparameter` (Macro): Define una variable global (siempre le asigna el valor).
* `defmacro` (Macro): Define una nueva macro (reescritura de código).

### Enlace de Variables 
* `let` (Operador): Crea variables locales (las inicializa en paralelo).
* `let*` (Operador): Crea variables locales (las inicializa secuencialmente).

### Flujo de Control 
* `if` (Operador): Condicional simple: `(if (condicion) (si-es-verdad) (si-es-falso))`
* `cond` (Macro): Múltiples condicionales (como un `if-else if-else`).
* `when` (Macro): Ejecuta código solo si la condición es verdadera.
* `unless` (Macro): Ejecuta código solo si la condición es falsa.
* `case` (Macro): Compara un valor contra varias opciones (como un `switch`).
* `progn` (Operador): Ejecuta varias expresiones en secuencia y devuelve la última.

### Listas y Secuencias
* `list` (Función): Crea una lista: `(list 1 2 3)` -> `(1 2 3)`
* `cons` (Función): Construye un par (añade un elemento al inicio de una lista).
* `car` (Función): Obtiene el primer elemento de una lista (la "cabeza").
* `cdr` (Función): Obtiene el resto de la lista (la "cola").
* `first` ... `tenth` (Funciones): Accesos directos para `car`, `(car (cdr ...))`, etc.
* `rest` (Función): Sinónimo de `cdr`.
* `nth` (Función): Obtiene el elemento en la posición N.
* `append` (Función): Concatena dos o más listas.
* `mapcar` (Función): Aplica una función a cada elemento de una lista.
* `length` (Función): Devuelve la longitud de una secuencia (lista, vector, string).

### Lógica Booleana
* `t` (Constante): Verdadero (True).
* `nil` (Símbolo): Falso (False) y también representa la lista vacía `()`.
* `not` (Función): Niega un valor (devuelve `t` si es `nil`, o `nil` si es cualquier otra cosa).
* `and` (Macro): Devuelve `t` si *todos* sus argumentos son verdaderos.
* `or` (Macro): Devuelve `t` si *alguno* de sus argumentos es verdadero.
* `null` (Función): Comprueba si un valor es `nil`.

### Comparación
* `eq` (Función): Compara si son el *mismo objeto* en memoria (muy rápido).
* `eql` (Función): Compara si son el mismo objeto o el mismo número/carácter.
* `equal` (Función): Compara si tienen la *misma estructura* (listas con el mismo contenido).
* `equalp` (Función): Como `equal`, pero ignora mayúsculas/minúsculas en strings.
* `=` (Función): Comprueba si números son iguales.
* `/=` (Función): Comprueba si números son diferentes.
* `<` `>` `<=` `>=` (Funciones): Comparaciones numéricas.

### Matemáticas
* `+` `-` `*` `/` (Funciones): Operaciones aritméticas básicas.
* `1+` (Función): Suma 1 a un número (incremento).
* `1-` (Función): Resta 1 a un número (decremento).
* `incf` (Macro): Incrementa el valor de una variable.
* `decf` (Macro): Decrementa el valor de una variable.
* `mod` (Función): Módulo (resto de la división, con signo del divisor).
* `rem` (Función): Resto (resto de la división, con signo del dividendo).

### Entrada y Salida (Imprimir)
* `format` (Función): La herramienta más poderosa para imprimir texto formateado.
* `print` (Función): Imprime un valor y un salto de línea.
* `read` (Función): Lee una expresión Lisp desde la entrada (como el REPL).
* `open` (Función): Abre un archivo.
* `close` (Función): Cierra un archivo.
* `with-open-file` (Macro): Abre un archivo, ejecuta código y lo cierra automáticamente.

## Ejercicios en lisp

### Division con restas y recursividad 

El siguiente codigo realiza la division entre dos numeros enteros positivos realizando restas de manera recursiva, la recursion se detiene cuando se llega al caso base dividiendo < divisor y se devuelve 0 para despues imprimir el resultado final de todas las restas que se realizaron.

```lisp
(defun divisionConResta (dividendo divisor)
 
 (if (< dividendo divisor)
     0 ; Caso base
     (+ 1 (divisionConResta (- dividendo divisor) divisor)))
) 

```
  
### Multiplicacion con sumas y recursividad 

El siguiente codigo realiza la multiplicacion entre dos numeros enteros positivos realizando sumas de manera recursiva, la recursion se detiene cuando se llega al caso base  multiplicador=0  y se devuelve 0 para despues imprimir el resultado final de todas las sumas que se realizaron.

```lisp
(defun multiplicacionConSuma (multiplicando multiplicador)
  (if (equal multiplicador 0)
     0 ; Caso base
      0 
      (+ multiplicando (multiplicacionConSuma multiplicando (- multiplicador 1)))
  )
)

```

### Serie de fibonacci

``` lisp
(defun fibonacci (n)
  (cond ((= n 0) 0) ; Caso base 1
        ((= n 1) 1) ; Caso base 2
        (t (+ (fibonacci (- n 1)) (fibonacci (- n 2))))
  )
)

```

### Problema 1: Los guardianes de los templos
Cuatro guardianes (Apolo, Hécate, Ares y Hermes) custodian templos mitológicos asociados con diferentes elementos (fuego, agua, tierra y aire). Sabemos que:

- Apolo no cuida el templo de fuego ni el de tierra.
- Hécate no cuida el templo de aire.
- Ares no cuida el templo de agua ni de aire.
- Hermes cuida el templo de fuego o de agua.

Pregunta: ¿Qué templo cuida cada guardián?
``` prolog
% Guardianes y sus templos
templo(aire).
templo(tierra).
templo(fuego).
templo(agua).
guardian(apolo).
guardian(hecate).
guardian(ares).
guardian(hermes).

templocuida(apolo, aire).
templocuida(hecate, tierra).
templocuida(ares, fuego).
templocuida(hermes, fuego, agua).
no_cuida(apolo, fuego, tierra ).
no_cuida(hecate, aire, _ ).
no_cuida(ares, agua, aire).

% Consulta:
 templocuida(Guardian, Templo).
    cuida(X,_):-
```
#### Prueba de escritorio
Prolog busca en la base de hechos:

- templo(apolo, aire). → Guardián = apolo, Templo = aire
- templo(hecate, tierra). → Guardián = hecate, Templo = tierra
- templo(ares, fuego). → Guardián = ares, Templo = fuego
- templo(hermes, agua). → Guardián = hermes, Templo = agua

#### Resultados
``` prolog
  Guardián = apolo, Templo = aire;
   Guardián = hecate, Templo = tierra;
   Guardián = ares, Templo = fuego;
   Guardián = hermes, Templo = agua.
```
### Problema 2: Las armas de los héroes
Cuatro héroes mitológicos (Aquiles, Perseo, Hércules y Teseo) poseen armas únicas (espada, lanza, arco y escudo). Sabemos que:

- Aquiles no usa el escudo ni el arco.
- Perseo no usa la espada.
- Hércules no usa la lanza ni el escudo.
- Teseo usa el arco o el escudo.

Pregunta: ¿Qué arma pertenece a cada héroe?

``` prolog
% Héroes y sus armas
arma(aquiles, lanza).
arma(perseo, escudo).
arma(hercules, espada).
arma(teseo, arco).

% Consulta:
% ?- arma(Héroe, Arma).
```

#### Prueba de escritorio
Prolog busca en la base de hechos:

- arma(aquiles, lanza). → Héroe = aquiles, Arma = lanza
- arma(perseo, escudo). → Héroe = perseo, Arma = escudo
- arma(hercules, espada). → Héroe = hercules, Arma = espada
- arma(teseo, arco). → Héroe = teseo, Arma = arco

#### Resultados
``` prolog
   Héroe = aquiles, Arma = lanza;
   Héroe = perseo, Arma = escudo;
   Héroe = hercules, Arma = espada;
   Héroe = teseo, Arma = arco.
```

### Problema 3: Las gemas de los titanes
Cuatro titanes (Cronos, Océano, Hiperión y Japeto) tienen cada uno una gema (zafiro, rubí, esmeralda y diamante). Sabemos que:

- Cronos no tiene el zafiro ni el diamante.
- Océano no tiene el rubí.
- Hiperión no tiene el zafiro ni el rubí.
- Japeto tiene el diamante o la esmeralda.

Pregunta: ¿Qué gema tiene cada titán?

``` prolog
% Titanes y sus gemas
gema(cronos, rubi).
gema(oceano, zafiro).
gema(hiperion, esmeralda).
gema(japeto, diamante).

% Consulta:
% ?- gema(Titan, Gema).
```

#### Prueba de escritorio
Prolog busca en la base de hechos:

- gema(cronos, rubi). → Titán = cronos, Gema = rubi
- gema(oceano, zafiro). → Titán = oceano, Gema = zafiro
- gema(hiperion, esmeralda). → Titán = hiperion, Gema = esmeralda
- gema(japeto, diamante). → Titán = japeto, Gema = diamante

#### Resultados
``` prolog
   Titán = cronos, Gema = rubi;
   Titán = oceano, Gema = zafiro;
   Titán = hiperion, Gema = esmeralda;
   Titán = japeto, Gema = diamante.
```
## Ejercicios de Lisp: car, cdr y condicionales
Estos ejercicios están diseñados para practicar el uso de `car`, `cdr` y condicionales en Common Lisp.

### Ejercicio 1: Primer elemento de una lista
Implementa una función que devuelva el primer elemento de una lista dada.

``` lisp
(defun primer-elemento (lista)
  (car lista))
```
### Pruebas de Escritorio
``` lisp
`> (primer-elemento '(10 20 30))`
> 10
```
### Ejercicio 2: Segundo elemento de una lista
Escribe una función que devuelva el segundo elemento de una lista.

``` lisp
(defun segundo-elemento (lista)
  (car (cdr lista)))
```

### Pruebas de Escritorio
``` lisp
> (segundo-elemento '(10 20 30))
20
```

### Ejercicio 3: Último elemento de una lista
Escribe una función que devuelva el último elemento de una lista.

``` lisp
(defun ultimo-elemento (lista)
  (cond ((null lista) nil)
        ((null (cdr lista)) (car lista))
        (t (ultimo-elemento (cdr lista)))))
```

### Pruebas de Escritorio
``` lisp
> (ultimo-elemento '(10 20 30))
30
```

### Ejercicio 4: Longitud de una lista
Implementa una función que calcule la cantidad de elementos en una lista.

``` lisp
(defun longitud (lista)
  (cond ((null lista) 0)
        (t (+ 1 (longitud (cdr lista))))))
```

### Pruebas de Escritorio
``` lisp
> (longitud '(a b c d))
4
```

### Ejercicio 5: Suma de una lista de números
Crea una función que sume todos los elementos de una lista de números.

``` lisp
(defun suma-lista (lista)
  (cond ((null lista) 0)
        (t (+ (car lista) (suma-lista (cdr lista))))))
```

### Pruebas de Escritorio
``` lisp
> (suma-lista '(1 2 3 4 5))
15
```

### Ejercicio 6: Verificar si un elemento está en una lista
Escribe una función que determine si un elemento está en una lista.

``` lisp
(defun pertenece (x lista)
  (cond ((null lista) nil)
        ((equal x (car lista)) t)
        (t (pertenece x (cdr lista)))))
```

### Pruebas de Escritorio
``` lisp
> (pertenece 3 '(1 2 3 4 5))
T
```

### Ejercicio 7: Invertir una lista
Escribe una función para invertir el orden de los elementos de una lista.

``` lisp
(defun invertir (lista)
  (cond ((null lista) nil)
        (t (append (invertir (cdr lista)) (list (car lista))))))
```

### Pruebas de Escritorio
``` lisp
> (invertir '(a b c))
(C B A)
```

### Ejercicio 8: Eliminar todas las ocurrencias de un elemento
Implementa una función que elimine todas las ocurrencias de un elemento en una lista.

``` lisp
(defun eliminar (x lista)
  (cond ((null lista) nil)
        ((equal x (car lista)) (eliminar x (cdr lista)))
        (t (cons (car lista) (eliminar x (cdr lista))))))
```

### Pruebas de Escritorio
``` lisp
> (eliminar 'a '(a b a c a))
(B C)
```

### Ejercicio 9: Obtener el enésimo elemento de una lista
Escribe una función que devuelva el elemento enésimo de una lista.

``` lisp
(defun enesimo (n lista)
  (cond ((null lista) nil)
        ((= n 0) (car lista))
        (t (enesimo (- n 1) (cdr lista)))))
```

### Pruebas de Escritorio
``` lisp
> (enesimo 2 '(a b c d))
C
```

### Ejercicio 10: Concatenar dos listas
Implementa una función que concatene dos listas.

``` lisp
(defun concatenar (l1 l2)
  (cond ((null l1) l2)
        (t (cons (car l1) (concatenar (cdr l1) l2)))))
```

### Pruebas de Escritorio
``` lisp
> (concatenar '(1 2) '(3 4))
(1 2 3 4)
```

## Examen

1. ¿Qué es la unificación en Prolog y cómo se diferencia de la asignación?

La unificación es el mecanismo fundamental de Prolog mediante el cual dos términos se hacen idénticos. Prolog intenta encontrar valores para las variables de modo que los términos coincidan estructuralmente.

2. ¿Qué es el backtracking en Prolog?

El backtracking es el mecanismo que usa Prolog para buscar otras soluciones cuando una falla.
Si una opción no funciona, Prolog regresa atrás y prueba otra alternativa automáticamente.

3. Diferencia entre hecho, regla y consulta (con ejemplos)

- Hecho: indica algo verdadero.
padre(juan, pedro).

- Regla: define una relación usando condiciones.
abuelo(X,Y) :- padre(X,Z), padre(Z,Y).

- Consulta: pregunta al sistema.
?- abuelo(juan, pedro).

4. ¿Para qué sirve el predicado cut (!) ?

El cut (!) evita que Prolog siga buscando más soluciones.
Se usa para detener el backtracking cuando ya se encontró una respuesta válida.

5. ¿Qué representa "_" en Prolog?

El guion bajo (_) es una variable anónima.
Se usa cuando no importa el valor de esa variable.

Ejemplo:
padre(_, pedro).

6. ¿Cómo funcionan las listas en Prolog?

Una lista se define con corchetes:
[1,2,3]

La cabeza y la cola se obtienen así:
[Cabeza | Cola]

Ejemplo:
[H|T] = [1,2,3]
H = 1, T = [2,3]

7. Diferencia entre is/2, = y =:=

- is: evalúa operaciones matemáticas
X is 3 + 2.

- =: unifica términos
X = 5.

- =:=: compara valores numéricos
5 =:= 3+2.

8. Recursión para sumar una lista
``` prolog
suma([], 0).
suma([H|T], R) :-
    suma(T, R1),
    R is H + R1.
```
9. Importancia del orden de las cláusulas

Sí influye. Prolog evalúa de arriba hacia abajo.
Un mal orden puede causar resultados incorrectos o bucles infinitos.

10. Relaciones familiares en Prolog

``` prolog
padre(juan, pedro).
padre(pedro, luis).

abuelo(X,Y) :- padre(X,Z), padre(Z,Y).
hermano(X,Y) :- padre(Z,X), padre(Z,Y), X \= Y.
```

## Eliza en lisp

¿Qué le puedes preguntar?

### Mi Eliza en Common Lisp

**¿Cómo funciona?**
Este programa es un chatbot inteligente que combina tres componentes principales:
1.  **Procesamiento de Lenguaje Natural:** Utiliza *pattern matching* (coincidencia de patrones) para analizar frases del usuario, limpiando signos de puntuación y buscando palabras clave en una lista de plantillas predefinidas.
2.  **Base de Conocimientos Lógica:** Contiene hechos sobre árboles genealógicos (padres, esposos) e información de la serie *Los Simpson*, permitiendo inferir relaciones complejas como "abuelo", "primo" o "tío" mediante funciones recursivas.
3.  **Sistema Experto Médico:** Incluye un módulo de diagnóstico que, al detectar palabras clave de salud, inicia un bucle de preguntas y respuestas para identificar enfermedades basándose en síntomas y probabilidades.

---

### Lista de comandos y preguntas soportadas

Puedes interactuar con el sistema usando las siguientes frases (ignora mayúsculas y acentos):

**1. Consultas sobre Relaciones Familiares**
*El sistema verifica si la relación es verdadera o falsa.*
* "Carlos es hijo de Alberto"
* "Bart es amigo de Milhouse"
* "Homero es esposo de Marge"
* "Lisa es hermana de Bart"
* "Abe es abuelo de Lisa"
* "Patty es tia de Maggie"
* "Es Carlos hijo de Alberto"

**2. Información de la Serie (Trivia)**
* "En que trabaja Homero"
* "En que trabaja Lisa"
* "Quien es el creador de la serie"
* "Cual es el genero de la serie"
* "Cual es el pais de la serie"
* "Cual es la ciudad de la serie"

**3. Sistema Experto (Modo Médico)**
*Escribe cualquiera de estas frases para iniciar el diagnóstico interactivo:*
* "Me siento mal"
* "Tengo sintomas"
* "Estoy enfermo"
* "Ayudame doctor"

**4. Conversación General**
* "Hola"
* "Hola Eliza soy [Nombre]"
* "Buenos dias" / "Buenas tardes"
* "Como estas"
* "Quien eres"
* "Adios" o "Bye" (Para terminar el programa)

``` lisp
(load "C:/Users/gonza/quicklisp/setup.lisp")

(eval-when (:compile-toplevel :load-toplevel :execute)
  (ql:quickload :split-sequence))

(in-package :cl-user)
(use-package :split-sequence)

;; ====================================================================
;; 1. BASE DE CONOCIMIENTOS 
;; ====================================================================


(defparameter *padre*
  '((alberto carlos) (alberto karla)
    (pepe rosalinda) (pepe rubi) (pepe irma) (pepe carmen)
    (jose alberto) (jose armando) (jose blaneg)
    (alejandro aria) (alejandro gael)
    (cesar renata) (cesar alison)
    (raul sofia)
    (homero bart) (homero lisa) (homero maggie)
    (abe homero)
    (clancy marge) (clancy patty) (clancy selma)
    (bob ling)))

(defparameter *madre*
  '((rosalinda carlos) (rosalinda karla)
    (rosa rosalinda) (rosa rubi) (rosa irma) (rosa carmen)
    (elia alberto) (elia armando) (elia blaneg)
    (carmen aria) (carmen gael)
    (irma renata) (irma alison)
    (blaneg sofia)
    (marge bart) (marge lisa) (marge maggie)
    (mona homero)
    (jacqueline marge) (jacqueline patty) (jacqueline selma)
    (selma ling)))

(defparameter *esposos*
  '((alejandro carmen) (carmen alejandro)
    (cesar irma) (irma cesar)
    (raul blaneg) (blaneg raul)
    (alberto rosalinda) (rosalinda alberto)
    (homero marge) (marge homero)
    (abe mona) (mona abe)
    (clancy jacqueline) (jacqueline clancy)
    (bob selma) (selma bob)))

(defparameter *amigos*
  '((homero lenny) (homero carl) (lenny carl)
    (bart milhouse) (lisa janey)
    (marge patty) (marge selma)))

(defparameter *companeros*
  '((homero lenny) (homero carl) (lenny carl)
    (bart milhouse) (bart rafa) (bart nelson)
    (lisa janey) (lisa rafa) (lisa milhouse) (lisa nelson)
    (marge patty) (marge selma)))

(defparameter *vecinos*
  '((bart milhouse) (lisa milhouse)))

(defparameter *trabajos*
  '((homero planta_nuclear)
    (marge ama_de_casa)
    (bart estudiante)
    (lisa estudiante)
    (maggie bebe)))

(defparameter *info-serie*
  '((nombre los_simpson)
    (estreno |17_diciembre_1989|)
    (temporadas 35)
    (episodios 750)
    (creador matt_groening)
    (cadena fox)
    (genero comedia)
    (pais estados_unidos)
    (ciudad springfield)))

;; ====================================================================
;; 2. FUNCIONES 
;; ====================================================================

(defun padres (x y) (or (member (list x y) *padre* :test #'equal) (member (list x y) *madre* :test #'equal)))
(defun hijo (x y) (padres y x))
(defun padre-de (y x) (member (list y x) *padre* :test #'equal))
(defun madre-de (y x) (member (list y x) *madre* :test #'equal))
(defun hermano (x y)
  (and (not (equal x y))
       (or (some (lambda (p) (and (padres p x) (padres p y))) (mapcar #'first *padre*))
           (some (lambda (m) (and (padres m x) (padres m y))) (mapcar #'first *madre*)))))
(defun hermana (x y) (hermano x y))
(defun abuelo (x y) (some (lambda (z) (padre-de x z) (padres z y)) (mapcar #'second *padre*)))
(defun abuela (x y) (some (lambda (z) (madre-de x z) (padres z y)) (mapcar #'second *madre*)))
(defun nieto (x y) (or (abuelo y x) (abuela y x)))
(defun tio (x y) (some (lambda (z) (and (hermano x z) (padres z y))) (mapcar #'second *padre*)))
(defun tia (x y) (some (lambda (z) (and (hermana x z) (padres z y))) (mapcar #'second *madre*)))
(defun primo (x y)
  (and (not (equal x y))
       (some (lambda (p1) (some (lambda (p2) (and (hermano p1 p2) (padres p1 x) (padres p2 y))) (mapcar #'first *padre*))) (mapcar #'first *padre*))))
(defun esposo (x y) (and (member (list x y) *esposos* :test #'equal) (some (lambda (c) (padre-de x c)) (mapcar #'second *padre*))))
(defun esposa (x y) (and (member (list x y) *esposos* :test #'equal) (some (lambda (c) (madre-de x c)) (mapcar #'second *madre*))))

(defun check-sym-rel (x y db)
  (or (member (list x y) db :test #'equal)
      (member (list y x) db :test #'equal)))

(defun amigo-de (x y) (check-sym-rel x y *amigos*))
(defun companero-de (x y) (check-sym-rel x y *companeros*))
(defun vecino-de (x y) (check-sym-rel x y *vecinos*))

(defun trabajo-de (persona)
  (second (assoc persona *trabajos* :test #'equal)))

(defun dato-serie (clave)
  (second (assoc clave *info-serie* :test #'equal)))

;; ====================================================================
;; Sistema experto
;; ====================================================================

(defparameter *sintomas-confirmados* nil) 

(defparameter *base-medica*
  '((gripe
     :sintomas (fiebre dolor_cabeza congestion)
     :riesgo bajo
     :tratamiento "Reposo, hidratacion, paracetamol y aislamiento.")
    
    (alergia
     :sintomas (estornudos picazon_ojos congestion)
     :riesgo bajo
     :tratamiento "Antihistaminicos y evitar el alergeno conocido.")
    
    (migrana
     :sintomas (dolor_cabeza sensibilidad_luz nauseas)
     :riesgo medio
     :tratamiento "Medicacion especifica, ambiente oscuro y tranquilo.")
    
    (resfriado
     :sintomas (estornudos congestion dolor_garganta)
     :riesgo bajo
     :tratamiento "Liquidos calientes, descongestionantes y vitamina C.")
    
    (difteria
     :sintomas (dificultad_respirar dolor_garganta fiebre)
     :riesgo alto
     :tratamiento "Antibioticos, reposo, aislamiento y atencion medica inmediata.")
    
    (escoliosis
     :sintomas (hombros_desiguales dolor_espalda mala_postura)
     :riesgo medio
     :tratamiento "Ejercicios posturales, fisioterapia y en casos severos cirugia.")
    
    (hipermetropia
     :sintomas (vision_borrosa dolor_ojos dolor_cabeza)
     :riesgo bajo
     :tratamiento "Uso de lentes correctivos y revision oftalmologica periodica.")))

(defun sym-to-str (sym)
  (string-downcase (substitute #\Space #\_ (symbol-name sym))))

(defun obtener-todos-sintomas ()
  "Extrae una lista única de todos los síntomas posibles de la BD"
  (remove-duplicates 
   (mapcan (lambda (entry) (copy-list (getf (cdr entry) :sintomas))) 
           *base-medica*)))

(defun sintoma-exclusivo-p (sintoma)
  "Verifica si un síntoma pertenece a una sola enfermedad (Lógica de Prolog)"
  (let ((count 0)
        (enfermedad-detectada nil))
    (dolist (entry *base-medica*)
      (when (member sintoma (getf (cdr entry) :sintomas))
        (incf count)
        (setf enfermedad-detectada (car entry))))
    (if (= count 1) enfermedad-detectada nil)))

(defun calcular-probabilidad (enfermedad sintomas-paciente)
  "Calcula % de coincidencia: (Síntomas coincidentes / Total síntomas enfermedad)"
  (let* ((datos (cdr (assoc enfermedad *base-medica*)))
         (sintomas-enf (getf datos :sintomas))
         (total (length sintomas-enf))
         (coincidencias (count-if (lambda (s) (member s sintomas-paciente)) sintomas-enf)))
    (if (> total 0)
        (* (/ coincidencias total) 100.0)
        0)))

(defun determinar-severidad (coincidencias)
  (cond ((>= coincidencias 3) "Severa")
        ((= coincidencias 2) "Moderada")
        (t "Leve")))

(defun generar-recomendacion (riesgo)
  (case riesgo
    (alto "RIESGO ALTO. Requiere atencion medica inmediata.")
    (medio "Riesgo Medio. Consulta a tu medico pronto.")
    (bajo "Riesgo Bajo. Sigue los cuidados habituales.")
    (t "Consulta a un medico.")))

(defun ejecutar-diagnostico ()
  (setf *sintomas-confirmados* nil) 
  (format t "~%--- INICIANDO DIAGNOSTICO MEDICO ---~%")
  (format t "Responde 'si' o 'no' a los siguientes sintomas.~%~%")
  
  (let ((sintomas-posibles (obtener-todos-sintomas))
        (diagnostico-exclusivo nil))
    
    (loop for s in sintomas-posibles do
         (format t "¿Tienes ~a? (si/no): " (sym-to-str s))
         (force-output)
         (let ((resp (read-line)))
           (when (string-equal (string-trim " " resp) "si")
             (push s *sintomas-confirmados*)
             (let ((excl (sintoma-exclusivo-p s)))
               (when excl
                 (setf diagnostico-exclusivo excl)
                 (return))))))

    (format t "~%==============================================~%")
    (format t "DIAGNOSTICO FINAL~%")

    (if *sintomas-confirmados*
        (format t "Resumen de sintomas: ~{~a~^, ~}~%" 
                (mapcar #'sym-to-str (reverse *sintomas-confirmados*)))
        (format t "No se detectaron sintomas.~%"))

    (if diagnostico-exclusivo
        (mostrar-resultado diagnostico-exclusivo 100.0 t)
        (let ((ranking nil))
          (dolist (entry *base-medica*)
            (let* ((enf (car entry))
                   (prob (calcular-probabilidad enf *sintomas-confirmados*)))
              (when (> prob 0)
                (push (list enf prob) ranking))))
          
          (setf ranking (sort ranking #'> :key #'second))
          
          (format t "~%Probabilidades por enfermedad:~%")
          (if ranking
              (dolist (r ranking)
                (format t "- ~a: ~,2f%~%" (string-upcase (symbol-name (first r))) (second r)))
              (format t "- Ninguna coincidencia.~%"))
          (format t "----------------------------------------------~%")

          (if ranking
              (let ((ganador (first (first ranking)))
                    (score (second (first ranking))))
                (mostrar-resultado ganador score nil))
              (format t "No pude determinar una enfermedad con los sintomas dados.~%"))))))

(defun mostrar-resultado (enfermedad probabilidad es-exclusivo)
  (let* ((datos (cdr (assoc enfermedad *base-medica*)))
         (tratamiento (getf datos :tratamiento))
         (riesgo (getf datos :riesgo))
         (sintomas-enf (getf datos :sintomas))
         (coincidencias (count-if (lambda (s) (member s *sintomas-confirmados*)) sintomas-enf))
         (severidad (determinar-severidad coincidencias)))

    (if es-exclusivo
        (format t "Detectado por SINTOMA EXCLUSIVO.~%")
        (format t "Probabilidad calculada: ~,2f%~%" probabilidad))
    
    (format t "Enfermedad: ~a~%" (string-upcase (symbol-name enfermedad)))
    (format t "Severidad : ~a~%" severidad)
    (format t "Recomendacion: ~a~%" (generar-recomendacion riesgo))
    (format t "TRATAMIENTO: ~a~%" tratamiento)
    (format t "==============================================~%~%")
    
    (list "Diagnostico" "completado.")))

;; ====================================================================
;; 3. MOTOR DE PROCESAMIENTO
;; ====================================================================

(defparameter *punct-chars* ".,;:()?!\"'")

(defun clean-and-tokenize (line)
  (let* ((lower (string-downcase line))
         (clean (coerce
                 (map 'string (lambda (c)
                                (if (search (string c) *punct-chars*) #\Space c))
                      lower)
                 'string)))
    (remove "" (split-sequence:split-sequence #\Space clean))))

(defun element-match-p (templ-el token)
  (cond
    ((null templ-el) t)
    ((and (consp templ-el) (eq (first templ-el) 's))
     (not (null token)))
    ((symbolp templ-el)
     (and token (string-equal (symbol-name templ-el) token)))
    (t nil)))

(defun match-template (stim input)
  (labels ((rec (slist ilist)
             (cond
               ((null slist) t)
               ((null ilist) nil)
               (t
                (let ((se (first slist))
                      (it (first ilist)))
                  (if (element-match-p se it)
                      (rec (rest slist) (rest ilist))
                      nil))))))
    (rec stim input)))

(defun get-token-at (input pos)
  (if (and input (>= pos 0) (< pos (length input)))
      (nth pos input)
      ""))

(defun str-to-sym (str)
  (intern (string-upcase str)))


(defun solve-family-query (indices input)
  (let* ((p1-str (get-token-at input (nth 0 indices))) 
         (rel-str (get-token-at input (nth 1 indices))) 
         (p2-str (get-token-at input (nth 2 indices))) 
         (p1 (str-to-sym p1-str))
         (p2 (str-to-sym p2-str))
         (result nil))
    
    (cond
      ((string= rel-str "padre") (setf result (padre-de p1 p2)))
      ((string= rel-str "madre") (setf result (madre-de p1 p2)))
      ((string= rel-str "hijo")  (setf result (hijo p1 p2)))
      ((string= rel-str "hija")  (setf result (hijo p1 p2)))
      ((string= rel-str "hermano") (setf result (hermano p1 p2)))
      ((string= rel-str "hermana") (setf result (hermana p1 p2)))
      ((string= rel-str "abuelo") (setf result (abuelo p1 p2)))
      ((string= rel-str "abuela") (setf result (abuela p1 p2)))
      ((string= rel-str "tio") (setf result (tio p1 p2)))
      ((string= rel-str "tia") (setf result (tia p1 p2)))
      ((string= rel-str "primo") (setf result (primo p1 p2)))
      ((string= rel-str "esposo") (setf result (esposo p1 p2)))
      ((string= rel-str "esposa") (setf result (esposa p1 p2)))
      ((string= rel-str "amigo") (setf result (amigo-de p1 p2)))
      ((string= rel-str "companero") (setf result (companero-de p1 p2)))
      ((string= rel-str "vecino") (setf result (vecino-de p1 p2)))
      (t (return-from solve-family-query (list "No" "conozco" "esa" "relacion."))))

    (if result
        (list "Si," p1-str "es" rel-str "de" p2-str)
        (list "No," p1-str "no" "es" rel-str "de" p2-str))))

(defun solve-job-query (indices input)
  (let* ((p1-str (get-token-at input (nth 0 indices)))
         (p1 (str-to-sym p1-str))
         (job (trabajo-de p1)))
    (if job
        (list p1-str "trabaja" "como" (string-downcase (symbol-name job)))
        (list "No" "se" "en" "que" "trabaja" p1-str))))

(defun solve-trivia-query (indices input)
  (let* ((k-str (get-token-at input (nth 0 indices))) 
         (key (str-to-sym k-str))
         (val (dato-serie key)))
    (if val
        (list "El" k-str "de" "los" "simpson" "es" (string-downcase (symbol-name val)))
        (list "No" "tengo" "datos" "sobre" k-str))))  

(defun build-response-from-resp (resp indices input)
  (mapcan
   (lambda (e)
     (cond
       ((integerp e)
        (let* ((idx (nth e indices))
               (tok (get-token-at input idx)))
          (list tok)))
       ((symbolp e) (list (symbol-name e)))
       ((stringp e) (list e))
       (t (list (princ-to-string e)))))
   resp))

(defun handle-flag (flag indices input)
  (case flag
    (flagFam  (solve-family-query indices input))
    (flagJob  (solve-job-query indices input))
    (flagInfo (solve-trivia-query indices input))
    (flagDoctor (ejecutar-diagnostico)) 
    (flagLike (let ((arg (and indices (get-token-at input (first indices))))) 
                (list "No" "estoy" "segura" "si" "me" "gustan" arg)))
    (flagDo   (let ((arg (and indices (get-token-at input (first indices)))))
                (list "A" "veces" "soy" arg)))
    (flagIs   (let ((arg (and indices (get-token-at input (first indices)))))
                (list "Yo" "soy" "un" arg)))
    (flagEres (let ((arg (and indices (get-token-at input (first indices)))))
                (list "Si," "tu" "eres" arg)))
    (t        (list "Por" "favor" "explica" "mas"))))

;; ====================================================================
;; 4. PLANTILLAS Y GRAMÁTICA
;; ====================================================================

(defparameter *templates*
  (list

  (list (list 'me 'siento 'mal)
         (list 'flagDoctor) nil)

   (list (list 'tengo 'sintomas)
         (list 'flagDoctor) nil)

   (list (list 'estoy 'enfermo)
         (list 'flagDoctor) nil)
   
   (list (list 'ayudame 'doctor)
         (list 'flagDoctor) nil)

   ;; "En que trabaja Homero"
   (list (list 'en 'que 'trabaja (list 's))
         (list 'flagJob)
         (list 3)) ;; Índice del nombre

   ;; "Quien es el creador de la serie"
   (list (list 'quien 'es 'el (list 's) 'de 'la 'serie)
         (list 'flagInfo)
         (list 3)) 
   
   ;; "Cual es el genero de la serie"
   (list (list 'cual 'es 'el (list 's) 'de 'la 'serie)
         (list 'flagInfo)
         (list 3))

   ;; "Cual es el pais de origen" 
   (list (list 'cual 'es 'el (list 's))
         (list 'flagInfo)
         (list 3))

   ;; Carlos es hijo de Alberto Bart es amigo de Milhouse
   (list (list (list 's) 'es (list 's) 'de (list 's))
         (list 'flagFam)
         (list 0 2 4))
   ;; Es Carlos hijo de Alberto
   (list (list 'es (list 's) (list 's) 'de (list 's))
         (list 'flagFam)
         (list 1 2 4))

   (list (list 'buenos 'dias)
         (list "Buenos" "dias" "como" "estas" "?") nil)

   (list (list 'buenas 'tardes)
         (list "Buenas" "tardes" "como" "estas" "?") nil)

    (list (list 'hola)
         (list "Hola" "como" "estas" "?") nil)

      (list (list 'hola 'eliza)
         (list "Hola" "como" "estas" "?") nil)

     (list (list 'hola (list 's))
         (list "Hola" "como" "estas" "tu" "?")
         nil)

   (list (list 'hola 'eliza 'soy (list 's))
         (list "Hola" 0 "como" "estas" "?") 
         (list 3))

   (list (list 'bien)
         (list "Me" "alegro") nil)

   (list (list 'mal)
         (list "Lamento" "que" "te" "sientas" "asi," "por" "que" "te" "sientes" "mal" "?") nil)

   (list (list 'me 'siento 'mal)
         (list "Por" "que" "?") nil)

   (list (list 'me 'siento 'triste)
         (list "Quieres" "contarme" "que" "te" "hace" "sentirte" "asi" "?") nil)

   (list (list 'como 'estas)
         (list "Estoy" "bien" "gracias" "y" "tu" "?") nil)

   (list (list 'quien 'eres)
         (list "Soy" "Eliza" "y" "conozco" "a" "Los" "Simpson" "y" "tu" "arbol" "genealogico.") nil)

   (list (list 'adios)
         (list "Adios") nil)

   (list (list 'bye)
         (list "Bye") nil)

   (list nil
          (list "Por" "favor" "explica" "un" "poco" "mas" ".") nil)))

(defun find-matching-template (input)
  (find-if (lambda (tpl)
             (let ((stim (first tpl)))
               (if (null stim) t (match-template stim input))))
           *templates*))

(defun respond-to (input)
  (let ((tpl (find-matching-template input)))
    (let ((resp (second tpl))
          (indices (third tpl)))
      (if (and (symbolp (first resp))
               (member (first resp) '(flagLike flagDo flagIs flagEres flagFam flagJob flagInfo flagDoctor)))
          (format t "~{~a~^ ~}~%" (handle-flag (first resp) indices input))
          (format t "~{~a~^ ~}~%"
                  (build-response-from-resp resp indices input))))))

(defun eliza-loop ()
  (format t "Hola, soy Eliza.~%Preguntame sobre tu familia o Los Simpson.~%Escribe 'adios' para salir:~%")
  (loop
     (format t "~%> ")
     (let* ((line (read-line *query-io* nil nil)))
       (when (null line) (return))
       (let ((tokens (clean-and-tokenize line)))
         (cond
           ((or (string= (first tokens) "adios")
                (string= (first tokens) "bye"))
            (format t "Adios, espero haberte ayudado.~%")
            (return))
           (t (respond-to tokens)))))))

(eliza-loop)
``` 
## Eliza en Prolog

¿Cómo funciona? Este sistema es un chatbot modular escrito en Prolog que integra tres áreas de conocimiento:

- Procesamiento de Lenguaje Natural: Utiliza tokenize para dividir la entrada del usuario en palabras clave y busca coincidencias estructurales (patrones de listas) en el predicado response/2 y consulta_familia/2.

- Base de Conocimientos Lógica: Carga archivos externos (losSimpson.pl y arbolGenealogico.pl) que contienen hechos y reglas complejas para deducir parentescos (tíos, primos, abuelos) y datos de trivia sobre la serie.

- Sistema Experto Médico: Incorpora medicoextendido.pl, un motor de inferencia dinámica. Al activarse, gestiona una sesión con el paciente, afirma hechos en tiempo real (assertz), calcula probabilidades de enfermedades basándose en síntomas coincidentes y ofrece diagnósticos con niveles de riesgo y tratamiento.

### Lista de comandos y preguntas soportadas

**1. Verificación de Relaciones Familiares**
*El sistema responderá si la relación es verdadera o falsa ("Si es..." o "No es..."). Funciona tanto para tu familia personalizada como para Los Simpson.*

* "Carlos es hijo de Alberto"
* "Karla es hermana de Carlos"
* "Homero es padre de Bart"
* "Lisa es nieta de Abe"
* "Marge es esposa de Homero"
* "Patty es tia de Maggie"
* "Bart es amigo de Milhouse"
* "Lisa es vecina de Milhouse"
* "Lenny es companero de Carl"

**2. Trivia e Información de Los Simpson**
*Preguntas específicas sobre datos de la serie y personajes.*

* "En que trabaja Homero"
* "En que trabaja Marge"
* "Cual es la edad de Bart"
* "Cual es la edad de Maggie"
* "Cuando salieron los simpson"
* "Cuantas temporadas tienen los simpson"
* "Quien creo los simpson"
* "En que canal se transmiten los simpson"
* "Donde viven los simpson"
* "De que pais son los simpson"
* "Cual es el genero de los simpson"
* "De que trata los simpson"

**3. Sistema Experto (Diagnóstico Médico)**
*Escribe una de estas frases para iniciar el modo interactivo. El bot te pedirá tu nombre y luego te hará preguntas de sí/no.*

* "Me siento mal"
* "Me siento enfermo"
* "Estoy enfermo"
* "Ayudame a saber que enfermedad tengo"

**4. Conversación General**

* "Hola" / "Hola Eliza"
* "Buenos dias" / "Buenas tardes"
* "Como estas"
* "Quien eres"
* "Que puedes hacer"
* "Adios" o "Bye" (Para cerrar el programa)


### Eliza.pl 

``` prolog
% ======================================
% CONFIGURACION
% ======================================

:- discontiguous response/2.
:- dynamic paciente_actual/1.

:- consult('medicoextendido.pl').
:- consult('arbolGenealogico.pl').
:- consult('losSimpson.pl').

paciente_actual(paciente1).

% ======================================
% TOKENIZACION
% ======================================

tokenize(Line, Tokens) :-
    string_lower(Line, Lower),
    split_string(Lower, " ", "?.!,", Tokens).

% ======================================
% ARBOL GENEALOGICO 
% ======================================

response(Tokens, Respuesta) :-
    consulta_familia(Tokens, Respuesta),
    !.

consulta_familia([Xs,"es","padre","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( padre(X,Y)
      -> format(string(R), "~w si es padre de ~w", [X,Y])
      ;  format(string(R), "~w no es padre de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","madre","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( madre(X,Y)
      -> format(string(R), "~w si es madre de ~w", [X,Y])
      ;  format(string(R), "~w no es madre de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","hijo","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( hijo(X,Y)
      -> format(string(R), "~w si es hijo de ~w", [X,Y])
      ;  format(string(R), "~w no es hijo de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","hermano","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( hermano(X,Y)
      -> format(string(R), "~w si es hermano de ~w", [X,Y])
      ;  format(string(R), "~w no es hermano de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","hermana","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( hermana(X,Y)
      -> format(string(R), "~w si es hermana de ~w", [X,Y])
      ;  format(string(R), "~w no es hermana de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","abuelo","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( abuelo(X,Y)
      -> format(string(R), "~w si es abuelo de ~w", [X,Y])
      ;  format(string(R), "~w no es abuelo de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","abuela","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( abuela(X,Y)
      -> format(string(R), "~w si es abuela de ~w", [X,Y])
      ;  format(string(R), "~w no es abuela de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","nieto","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( nieto(X,Y)
      -> format(string(R), "~w si es nieto de ~w", [X,Y])
      ;  format(string(R), "~w no es nieto de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","tio","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( tio(X,Y)
      -> format(string(R), "~w si es tio de ~w", [X,Y])
      ;  format(string(R), "~w no es tio de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","tia","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( tia(X,Y)
      -> format(string(R), "~w si es tia de ~w", [X,Y])
      ;  format(string(R), "~w no es tia de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","primo","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( primo(X,Y)
      -> format(string(R), "~w si es primo de ~w", [X,Y])
      ;  format(string(R), "~w no es primo de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","esposo","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( esposo(X,Y)
      -> format(string(R), "~w si es esposo de ~w", [X,Y])
      ;  format(string(R), "~w no es esposo de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","esposa","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( esposa(X,Y)
      -> format(string(R), "~w si es esposa de ~w", [X,Y])
      ;  format(string(R), "~w no es esposa de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","amigo","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( amigo(X,Y)
      -> format(string(R), "~w si es amigo de ~w", [X,Y])
      ;  format(string(R), "~w no es amigo de ~w", [X,Y])
    ).

% ======================================
% LOS SIMPSON
% ======================================

consulta_familia([Xs,"es","companero","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( companero(X,Y)
      -> format(string(R), "~w si es companero de ~w", [X,Y])
      ;  format(string(R), "~w no es companero de ~w", [X,Y])
    ).

consulta_familia([Xs,"es","vecino","de",Ys], R) :-
    atom_string(X, Xs),
    atom_string(Y, Ys),
    ( vecino(X,Y)
      -> format(string(R), "~w si es vecino de ~w", [X,Y])
      ;  format(string(R), "~w no es vecino de ~w", [X,Y])
    ).

consulta_familia(["en","que","trabaja",Xs], R) :-
    atom_string(X, Xs),
    ( trabaja_en(X, T)
      -> format(string(R), "~w trabaja en ~w", [X, T])
      ;  format(string(R), "No se en que trabaja ~w", [X])
    ).

consulta_familia(["cual","es","la","edad","de",Xs], R) :-
    atom_string(X, Xs),
    ( edad(X, E)
      -> format(string(R), "~w tiene ~w anos", [X, E])
      ;  format(string(R), "No se la edad de ~w", [X])
    ).

consulta_familia(["cuando","salieron","los","simpson"], R) :-
    estreno(los_simpson, F),
    format(string(R), "Los Simpson se estrenaron el ~w", [F]).

consulta_familia(["cuantas","temporadas","tienen","los","simpson"], R) :-
    temporadas(los_simpson, F),
    format(string(R), "Los Simpson tienen ~w temporadas", [F]).

consulta_familia(["quien","creo","los","simpson"], R) :-
    creador(los_simpson, C),
    format(string(R), "Los Simpson fueron creados por ~w", [C]).

consulta_familia(["en","que","canal","se","transmiten","los","simpson"], R) :-
    cadena(los_simpson, Canal),
    format(string(R), "Los Simpson se transmiten en ~w", [Canal]).

consulta_familia(["de","que","trata","los","simpson"], 
"Los Simpson son una serie animada que satiriza la vida de una familia estadounidense").

consulta_familia(["donde","viven","los","simpson"], R) :-
    ciudad_ficticia(los_simpson, C),
    format(string(R), "Los Simpson viven en la ciudad ficticia de ~w", [C]).

consulta_familia(["de","que","pais","son","los","simpson"], R) :-
    pais_origen(los_simpson, P),
    format(string(R), "Los Simpson son de ~w", [P]).

consulta_familia(["cual","es","el","genero","de","los","simpson"], R) :-
    genero(los_simpson, G),
    format(string(R), "El genero de Los Simpson es ~w", [G]).

% ======================================
% RESPUESTAS DIRECTAS
% ======================================

response(["hola"], ["Hola","como","estas","?"]).
response(["buenos","dias"], ["Buenos","dias","como","estas","?"]).
response(["buenas","tardes"], ["Buenas","tardes","como","estas","?"]).
response(["hola","eliza"], ["Hola","como","estas","?"]).
response(["hola","eliza","soy",Nombre],
         ["Hola",Nombre,"como","estas","?"]).

response(["bien"], ["Me","alegro"]).
response(["mal"],
         ["Lamento","que","te","sientas","asi,","por","que","te","sientes","mal","?"]).
response(["me","siento","mal"], ["Por","que","?"]).
response(["me","siento","triste"],
         ["Quieres","contarme","que","te","hace","sentirte","asi","?"]).
response(["me","siento","enfermo"], iniciar_diagnostico).
response(["estoy","enfermo"], iniciar_diagnostico).
response(["ayudame","a","saber","que","enfermedad","tengo"], iniciar_diagnostico).

response(["como","estas"],
         ["Estoy","bien","gracias","y","tu","?"]).
response(["que","haces"],
         ["Estoy","aqui","para","escucharte"]).
response(["quien","eres"],
         ["Soy","Eliza","un","programa","para","conversar","contigo"]).
response(["que","puedes","hacer"],
[
 "Te","puedo","ayudar","a","diagnosticar","enfermedades","como",
 "gripe,","alergia,","migrana,","resfriado,","difteria,",
 "escoliosis,","hipermetropia,",
 "tambien","te","puedo","ayudar","a","localizar","personas",
 "de","tu","arbol","genealogico",
 "y","podemos","conversar","un","poco","sobre","los","simpsons"
]).

response(["adios"], ["Adios","espero","haberte","ayudado"]).
response(["bye"], ["Bye","cuidate"]).


% ======================================
% MEDICO EXTENDIDO
% ======================================

pedir_nombre_paciente(Nombre) :-
    writeln("Cual es tu nombre?"),
    write("> "),
    read_line_to_string(user_input, Nombre),
    retractall(paciente_actual(_)),
    assertz(paciente_actual(Nombre)).

iniciar_diagnostico :-
    writeln("Entiendo, voy a ayudarte a obtener un diagnostico."),
    write("Cual es tu nombre? "),
    read(Nombre),
    retractall(paciente_actual(_)),
    assertz(paciente_actual(Nombre)),
    reset_paciente(Nombre),
    format("Perfecto ~w responde solo si o no a las preguntas.~n", [Nombre]),
    diagnostico_mas_probable(Nombre).
    

% ======================================
% EJECUTAR RESPUESTA
% ======================================
ejecutar_respuesta(iniciar_diagnostico) :-
    writeln("Entiendo, voy a ayudarte a obtener un diagnostico."),
    pedir_nombre_paciente(P),
    reset_paciente(P),
    format("Perfecto ~w responde solo si o no a las preguntas.~n", [P]),
    diagnostico_mas_probable(P).

ejecutar_respuesta(Lista) :-
    is_list(Lista),
    atomic_list_concat(Lista, ' ', Texto),
    writeln(Texto).

ejecutar_respuesta(String) :-
    string(String),
    writeln(String).

% ======================================
% RESPONDER
% ======================================

respond(Tokens) :-
    response(Tokens, Resp),
    ejecutar_respuesta(Resp),
    !.

respond(_) :-
    writeln("No te entiendo, puedes explicarme un poco mas?").

% ======================================
% LOOP PRINCIPAL
% ======================================

eliza :-
    writeln("Hola, soy Eliza."),
    writeln("Escribe algo:"),
    loop.

loop :-
    write("> "),
    read_line_to_string(user_input, Line),
    ( Line == end_of_file ->
        true
    ;
        tokenize(Line, Tokens),
        respond(Tokens),
        ( Tokens = ["adios"] ; Tokens = ["bye"] )
        -> true
        ;  loop
    ).

``` 
### medicoextenido.pl 

``` prolog
% ==========================================================
% HECHOS: Enfermedades y Síntomas
% ==========================================================

tiene_sintoma(gripe, fiebre).
tiene_sintoma(gripe, dolor_cabeza).
tiene_sintoma(gripe, congestion).

tiene_sintoma(alergia, estornudos).
tiene_sintoma(alergia, picazon_ojos).
tiene_sintoma(alergia, congestion).

tiene_sintoma(migrana, dolor_cabeza).
tiene_sintoma(migrana, sensibilidad_luz).
tiene_sintoma(migrana, nauseas).

tiene_sintoma(resfriado, estornudos).
tiene_sintoma(resfriado, congestion).
tiene_sintoma(resfriado, dolor_garganta).

tiene_sintoma(difteria, dificultad_respirar).
tiene_sintoma(difteria, dolor_garganta).
tiene_sintoma(difteria, fiebre).

tiene_sintoma(escoliosis, hombros_desiguales).
tiene_sintoma(escoliosis, dolor_espalda).
tiene_sintoma(escoliosis, mala_postura).

tiene_sintoma(hipermetropia, vision_borrosa).
tiene_sintoma(hipermetropia, dolor_ojos).
tiene_sintoma(hipermetropia, dolor_cabeza).

riesgo_enfermedad(gripe, bajo).
riesgo_enfermedad(alergia, bajo).
riesgo_enfermedad(migrana, medio).
riesgo_enfermedad(resfriado, bajo).
riesgo_enfermedad(difteria, alto).
riesgo_enfermedad(escoliosis, medio).
riesgo_enfermedad(hipermetropia, bajo).

% ==========================================================
% HECHOS: Tratamientos
% ==========================================================

tratamiento(gripe, 'Reposo, hidratacion, paracetamol y aislamiento.').
tratamiento(alergia, 'Antihistaminicos y evitar el alergeno conocido.').
tratamiento(migrana, 'Medicacion especifica, ambiente oscuro y tranquilo.').
tratamiento(resfriado, 'Liquidos calientes, descongestionantes y vitamina C.').
tratamiento(difteria,'Antibioticos, reposo, aislamiento y atencion medica inmediata.').
tratamiento(escoliosis,'Ejercicios posturales, fisioterapia y en casos severos cirugia.').
tratamiento(hipermetropia,'Uso de lentes correctivos y revision oftalmologica periodica.').

% ==========================================================
% PREDICADO DINÁMICO
% ==========================================================

:- dynamic sintoma/2.

reset_paciente(P) :- retractall(sintoma(P,_)).

preguntar_todos_los_sintomas(Paciente) :-
    tiene_sintoma(_, Sintoma),
    \+ sintoma(Paciente, Sintoma),
    pregunta(Paciente, Sintoma),
    fail.
preguntar_todos_los_sintomas(_).

recomendacion(_Paciente, Enfermedad, Texto) :-
    riesgo_enfermedad(Enfermedad, NivelRiesgo),
    generar_recomendacion(NivelRiesgo, Enfermedad, Texto).

generar_recomendacion(alto, Enfermedad, Texto) :-
    atomic_list_concat(['La enfermedad', Enfermedad,
                        'tiene riesgo alto, requiere atención medica inmediata. '], ' ', Texto).

generar_recomendacion(medio, Enfermedad, Texto) :-
    atomic_list_concat(['La enfermedad', Enfermedad,
                        'tiene riesgo medio, consulta a tu medico pronto. '], ' ', Texto).

generar_recomendacion(bajo, Enfermedad, Texto) :-
    atomic_list_concat(['La enfermedad', Enfermedad,
                        'tiene riesgo bajo, sigue los cuidados habituales.'], ' ', Texto).

pregunta(Paciente, Sintoma) :-
    sintoma(Paciente, Sintoma), !.

pregunta(Paciente, Sintoma) :-
    format('El paciente ~w tiene ~w? (si/no): ', [Paciente, Sintoma]),
    read_line_to_string(user_input, Resp),
    string_lower(Resp, R),
    ( R = "si" ->
        assertz(sintoma(Paciente, Sintoma)),
        ( sintoma_exclusivo(Enfermedad, Sintoma) ->
            writeln('=========================='),
            format('Diagnostico por sintoma exclusivo! El paciente tiene: ~w~n', [Enfermedad]),
            tratamiento(Enfermedad, T),
            format('Tratamiento recomendado: ~w~n', [T]),
            writeln('=========================='),
            !, fail
        ;
            true
        )
    ; R = "no" ->
        true
    ;
        writeln('Por favor responde solo con si o no.'),
        pregunta(Paciente, Sintoma)
    ).

% ==========================================================
% Diagnóstico por síntoma exclusivo
% ==========================================================

sintoma_exclusivo(Enfermedad, Sintoma) :-
    tiene_sintoma(Enfermedad, Sintoma),
    \+ (
        tiene_sintoma(OtraEnfermedad, Sintoma),
        OtraEnfermedad \= Enfermedad
    ).

% ==========================================================
% Diagnóstico basado en la enfermedad con mayor probabilidad
% ==========================================================

diagnostico_mas_probable(Paciente) :-
    reset_paciente(Paciente),
    preguntar_todos_los_sintomas(Paciente),

    findall(S, sintoma(Paciente, S), SintomasConfirmados),
    format('Sintomas confirmados de ~w: ~w~n~n', [Paciente, SintomasConfirmados]),

    findall(E, tiene_sintoma(E,_), EnfermedadesDup),
    sort(EnfermedadesDup, Enfermedades),

    findall([Porcentaje, Enfermedad],
            (member(E, Enfermedades),
             probabilidad(Paciente, E, Porcentaje),
             Porcentaje > 0,
             Enfermedad = E),
            ProbList),

    writeln('Probabilidades por enfermedad:'),
    forall(member([P,E], ProbList),
           format('- ~w -> ~2f%%~n', [E,P])),
    nl,

    ( ProbList \= [] ->
        sort(0, @>=, ProbList, [[MaxPorc, EnfermedadMax]|_]),
        format('=== DIAGNOSTICO FINAL ===~n'),
        format('El paciente ~w probablemente tiene: ~w (~2f%% de probabilidad)~n', [Paciente, EnfermedadMax, MaxPorc]),

        tratamiento(EnfermedadMax, Tratamiento),
        format('Tratamiento recomendado: ~w~n', [Tratamiento]),

        severidad(Paciente, EnfermedadMax, NivelSeveridad),
        format('Severidad : ~w~n', [NivelSeveridad]),

        recomendacion(Paciente, EnfermedadMax, TextoRecomendacion),
        format('Recomendacion: ~w~n', [TextoRecomendacion]),

        writeln('=========================')
    ;
        writeln('No se detectaron síntomas que permitan un diagnóstico.')
    ).

% ==========================================================
% Probabilidad
% ==========================================================

probabilidad(Paciente, Enfermedad, Porcentaje) :-
    findall(S, tiene_sintoma(Enfermedad, S), Todos),
    length(Todos, Total),
    findall(S, (tiene_sintoma(Enfermedad, S), sintoma(Paciente, S)), Confirmados),
    length(Confirmados, C),
    ( Total > 0 -> Porcentaje is (C / Total) * 100 ; Porcentaje = 0 ).

% ==========================================================
% DIAGNÓSTICO BÁSICO
% ==========================================================

diagnostico_basico(Paciente, Enfermedad) :-
    tiene_sintoma(Enfermedad, S),
    pregunta(Paciente, S).

% ==========================================================
% DIAGNÓSTICO COMPLETO
% ==========================================================

diagnostico_completo(Paciente, Enfermedad) :-
    findall(S, tiene_sintoma(Enfermedad, S), Lista),
    todos_confirmados(Paciente, Lista).

todos_confirmados(_, []).
todos_confirmados(Paciente, [S|R]) :-
    pregunta(Paciente, S),
    todos_confirmados(Paciente, R).

% ==========================================================
% DIAGNÓSTICAR
% ==========================================================

diagnosticar(Paciente) :-
    diagnostico_completo(Paciente, Enfermedad),
    format("El paciente ~w probablemente tiene ~w.~n", [Paciente, Enfermedad]),
    obtener_tratamiento(Paciente, Tratamiento),
    format("Tratamiento recomendado: ~w~n", [Tratamiento]).

% ==========================================================
% DISTINCIÓN FUERTE Y TRATAMIENTOS
% ==========================================================

distincion_fuerte(P, gripe) :-
    diagnostico_basico(P, gripe),
    pregunta(P, fiebre),
    \+ pregunta(P, estornudos).

distincion_fuerte(P, resfriado) :-
    diagnostico_basico(P, resfriado),
    pregunta(P, estornudos),
    \+ pregunta(P, fiebre).

obtener_tratamiento(P, Trat) :-
    (distincion_fuerte(P, E) ; diagnostico_basico(P, E)),
    tratamiento(E, Trat).

% ==========================================================
% SEVERIDAD
% ==========================================================

contar_sintomas_confirmados(P, Enfermedad, C) :-
    findall(S, (tiene_sintoma(Enfermedad,S), sintoma(P,S)), L),
    length(L, C).

severidad(P, E, 'Severa') :-
    contar_sintomas_confirmados(P, E, C), C >= 3, !.

severidad(P, E, 'Moderada') :-
    contar_sintomas_confirmados(P, E, C), C = 2, !.

severidad(P, E, 'Leve') :-
    contar_sintomas_confirmados(P, E, C), C = 1, !.

``` 

### arbolGenealogico.pl 

``` prolog
% ==========================================================
% HECHOS: Enfermedades y Síntomas
% ==========================================================

tiene_sintoma(gripe, fiebre).
tiene_sintoma(gripe, dolor_cabeza).
tiene_sintoma(gripe, congestion).

tiene_sintoma(alergia, estornudos).
tiene_sintoma(alergia, picazon_ojos).
tiene_sintoma(alergia, congestion).

tiene_sintoma(migrana, dolor_cabeza).
tiene_sintoma(migrana, sensibilidad_luz).
tiene_sintoma(migrana, nauseas).

tiene_sintoma(resfriado, estornudos).
tiene_sintoma(resfriado, congestion).
tiene_sintoma(resfriado, dolor_garganta).

tiene_sintoma(difteria, dificultad_respirar).
tiene_sintoma(difteria, dolor_garganta).
tiene_sintoma(difteria, fiebre).

tiene_sintoma(escoliosis, hombros_desiguales).
tiene_sintoma(escoliosis, dolor_espalda).
tiene_sintoma(escoliosis, mala_postura).

tiene_sintoma(hipermetropia, vision_borrosa).
tiene_sintoma(hipermetropia, dolor_ojos).
tiene_sintoma(hipermetropia, dolor_cabeza).

riesgo_enfermedad(gripe, bajo).
riesgo_enfermedad(alergia, bajo).
riesgo_enfermedad(migrana, medio).
riesgo_enfermedad(resfriado, bajo).
riesgo_enfermedad(difteria, alto).
riesgo_enfermedad(escoliosis, medio).
riesgo_enfermedad(hipermetropia, bajo).

% ==========================================================
% HECHOS: Tratamientos
% ==========================================================

tratamiento(gripe, 'Reposo, hidratacion, paracetamol y aislamiento.').
tratamiento(alergia, 'Antihistaminicos y evitar el alergeno conocido.').
tratamiento(migrana, 'Medicacion especifica, ambiente oscuro y tranquilo.').
tratamiento(resfriado, 'Liquidos calientes, descongestionantes y vitamina C.').
tratamiento(difteria,'Antibioticos, reposo, aislamiento y atencion medica inmediata.').
tratamiento(escoliosis,'Ejercicios posturales, fisioterapia y en casos severos cirugia.').
tratamiento(hipermetropia,'Uso de lentes correctivos y revision oftalmologica periodica.').

% ==========================================================
% PREDICADO DINÁMICO
% ==========================================================

:- dynamic sintoma/2.

reset_paciente(P) :- retractall(sintoma(P,_)).

preguntar_todos_los_sintomas(Paciente) :-
    tiene_sintoma(_, Sintoma),
    \+ sintoma(Paciente, Sintoma),
    pregunta(Paciente, Sintoma),
    fail.
preguntar_todos_los_sintomas(_).

recomendacion(_Paciente, Enfermedad, Texto) :-
    riesgo_enfermedad(Enfermedad, NivelRiesgo),
    generar_recomendacion(NivelRiesgo, Enfermedad, Texto).

generar_recomendacion(alto, Enfermedad, Texto) :-
    atomic_list_concat(['La enfermedad', Enfermedad,
                        'tiene riesgo alto, requiere atención medica inmediata. '], ' ', Texto).

generar_recomendacion(medio, Enfermedad, Texto) :-
    atomic_list_concat(['La enfermedad', Enfermedad,
                        'tiene riesgo medio, consulta a tu medico pronto. '], ' ', Texto).

generar_recomendacion(bajo, Enfermedad, Texto) :-
    atomic_list_concat(['La enfermedad', Enfermedad,
                        'tiene riesgo bajo, sigue los cuidados habituales.'], ' ', Texto).

pregunta(Paciente, Sintoma) :-
    sintoma(Paciente, Sintoma), !.

pregunta(Paciente, Sintoma) :-
    format('El paciente ~w tiene ~w? (si/no): ', [Paciente, Sintoma]),
    read_line_to_string(user_input, Resp),
    string_lower(Resp, R),
    ( R = "si" ->
        assertz(sintoma(Paciente, Sintoma)),
        ( sintoma_exclusivo(Enfermedad, Sintoma) ->
            writeln('=========================='),
            format('Diagnostico por sintoma exclusivo! El paciente tiene: ~w~n', [Enfermedad]),
            tratamiento(Enfermedad, T),
            format('Tratamiento recomendado: ~w~n', [T]),
            writeln('=========================='),
            !, fail
        ;
            true
        )
    ; R = "no" ->
        true
    ;
        writeln('Por favor responde solo con si o no.'),
        pregunta(Paciente, Sintoma)
    ).

% ==========================================================
% Diagnóstico por síntoma exclusivo
% ==========================================================

sintoma_exclusivo(Enfermedad, Sintoma) :-
    tiene_sintoma(Enfermedad, Sintoma),
    \+ (
        tiene_sintoma(OtraEnfermedad, Sintoma),
        OtraEnfermedad \= Enfermedad
    ).

% ==========================================================
% Diagnóstico basado en la enfermedad con mayor probabilidad
% ==========================================================

diagnostico_mas_probable(Paciente) :-
    reset_paciente(Paciente),
    preguntar_todos_los_sintomas(Paciente),

    findall(S, sintoma(Paciente, S), SintomasConfirmados),
    format('Sintomas confirmados de ~w: ~w~n~n', [Paciente, SintomasConfirmados]),

    findall(E, tiene_sintoma(E,_), EnfermedadesDup),
    sort(EnfermedadesDup, Enfermedades),

    findall([Porcentaje, Enfermedad],
            (member(E, Enfermedades),
             probabilidad(Paciente, E, Porcentaje),
             Porcentaje > 0,
             Enfermedad = E),
            ProbList),

    writeln('Probabilidades por enfermedad:'),
    forall(member([P,E], ProbList),
           format('- ~w -> ~2f%%~n', [E,P])),
    nl,

    ( ProbList \= [] ->
        sort(0, @>=, ProbList, [[MaxPorc, EnfermedadMax]|_]),
        format('=== DIAGNOSTICO FINAL ===~n'),
        format('El paciente ~w probablemente tiene: ~w (~2f%% de probabilidad)~n', [Paciente, EnfermedadMax, MaxPorc]),

        tratamiento(EnfermedadMax, Tratamiento),
        format('Tratamiento recomendado: ~w~n', [Tratamiento]),

        severidad(Paciente, EnfermedadMax, NivelSeveridad),
        format('Severidad : ~w~n', [NivelSeveridad]),

        recomendacion(Paciente, EnfermedadMax, TextoRecomendacion),
        format('Recomendacion: ~w~n', [TextoRecomendacion]),

        writeln('=========================')
    ;
        writeln('No se detectaron síntomas que permitan un diagnóstico.')
    ).

% ==========================================================
% Probabilidad
% ==========================================================

probabilidad(Paciente, Enfermedad, Porcentaje) :-
    findall(S, tiene_sintoma(Enfermedad, S), Todos),
    length(Todos, Total),
    findall(S, (tiene_sintoma(Enfermedad, S), sintoma(Paciente, S)), Confirmados),
    length(Confirmados, C),
    ( Total > 0 -> Porcentaje is (C / Total) * 100 ; Porcentaje = 0 ).

% ==========================================================
% DIAGNÓSTICO BÁSICO
% ==========================================================

diagnostico_basico(Paciente, Enfermedad) :-
    tiene_sintoma(Enfermedad, S),
    pregunta(Paciente, S).

% ==========================================================
% DIAGNÓSTICO COMPLETO
% ==========================================================

diagnostico_completo(Paciente, Enfermedad) :-
    findall(S, tiene_sintoma(Enfermedad, S), Lista),
    todos_confirmados(Paciente, Lista).

todos_confirmados(_, []).
todos_confirmados(Paciente, [S|R]) :-
    pregunta(Paciente, S),
    todos_confirmados(Paciente, R).

% ==========================================================
% DIAGNÓSTICAR
% ==========================================================

diagnosticar(Paciente) :-
    diagnostico_completo(Paciente, Enfermedad),
    format("El paciente ~w probablemente tiene ~w.~n", [Paciente, Enfermedad]),
    obtener_tratamiento(Paciente, Tratamiento),
    format("Tratamiento recomendado: ~w~n", [Tratamiento]).

% ==========================================================
% DISTINCIÓN FUERTE Y TRATAMIENTOS
% ==========================================================

distincion_fuerte(P, gripe) :-
    diagnostico_basico(P, gripe),
    pregunta(P, fiebre),
    \+ pregunta(P, estornudos).

distincion_fuerte(P, resfriado) :-
    diagnostico_basico(P, resfriado),
    pregunta(P, estornudos),
    \+ pregunta(P, fiebre).

obtener_tratamiento(P, Trat) :-
    (distincion_fuerte(P, E) ; diagnostico_basico(P, E)),
    tratamiento(E, Trat).

% ==========================================================
% SEVERIDAD
% ==========================================================

contar_sintomas_confirmados(P, Enfermedad, C) :-
    findall(S, (tiene_sintoma(Enfermedad,S), sintoma(P,S)), L),
    length(L, C).

severidad(P, E, 'Severa') :-
    contar_sintomas_confirmados(P, E, C), C >= 3, !.

severidad(P, E, 'Moderada') :-
    contar_sintomas_confirmados(P, E, C), C = 2, !.

severidad(P, E, 'Leve') :-
    contar_sintomas_confirmados(P, E, C), C = 1, !.

``` 

### arbolGenealogico.pl

``` prolog 
% Para los warnings
:- discontiguous padre/2.
:- discontiguous madre/2.
:- discontiguous hermano/2.
:- discontiguous hermana/2.
:- discontiguous esposos/2.

% ======================================
% HECHOS
% ======================================

padre(alberto, carlos).
madre(rosalinda, carlos).

padre(alberto, karla).
madre(rosalinda, karla).

padre(pepe, rosalinda).
madre(rosa, rosalinda).

padre(pepe, rubi).
madre(rosa, rubi).

padre(pepe, irma).
madre(rosa, irma).

padre(pepe, carmen).
madre(rosa, carmen).

padre(jose, alberto).
madre(elia, alberto).

padre(jose, armando).
madre(elia, armando).

padre(jose, blaneg).
madre(elia, blaneg).

padre(alejandro, aria).
madre(carmen, aria).

padre(alejandro, gael).
madre(carmen, gael).

padre(cesar, renata).
madre(irma, renata).

padre(cesar, alison).
madre(irma, alison).

padre(raul, sofia).
madre(blaneg, sofia).

esposos(alejandro, carmen).
esposos(carmen, alejandro).

esposos(cesar, irma).
esposos(irma, cesar).

esposos(raul, blaneg).
esposos(blaneg, raul).

esposos(alberto, rosalinda).
esposos(rosalinda, alberto).

% ======================================
% REGLAS
% ======================================

padres(X, Y) :- padre(X, Y).
padres(X, Y) :- madre(X, Y).

hermano(X, Y) :-
    padre(P, X),
    padre(P, Y),
    X \= Y.

hermano(X, Y) :-
    madre(M, X),
    madre(M, Y),
    X \= Y.

hermana(X, Y) :-
    hermano(X, Y).

abuelo(X, Y) :-
    padre(X, Z),
    padres(Z, Y).

abuela(X, Y) :-
    madre(X, Z),
    padres(Z, Y).

nieto(X, Y) :-
    abuelo(Y, X).

nieto(X, Y) :-
    abuela(Y, X).

tio(X, Y) :-
    hermano(X, Z),
    padres(Z, Y).

tia(X, Y) :-
    hermana(X, Z),
    padres(Z, Y).

primo(X, Y) :-
    padres(P1, X),
    padres(P2, Y),
    hermano(P1, P2),
    X \= Y.

hijo(X, Y) :-
    padres(Y, X).

padre_de(Y, X) :-
    hijo(X, Y).

madre_de(Y, X) :-
    hijo(X, Y).

esposo(X, Y) :-
    esposos(X, Y),
    padre(X, _).

esposa(X, Y) :-
    esposos(X, Y),
    madre(X, _).
```
### losSimpson.pl

``` prolog
% Para los warnings
:- discontiguous padre/2.
:- discontiguous madre/2.
:- discontiguous esposos/2.
:- discontiguous amigo/2.
:- discontiguous companero/2.
:- discontiguous vecino/2.

% ======================================
% HECHOS
% ======================================

padre(homero, bart).
madre(marge, bart).

padre(homero, lisa).
madre(marge, lisa).

padre(homero, maggie).
madre(marge, maggie).

padre(abe, homero).
madre(mona, homero).
padre(clancy, marge).
madre(jacqueline, marge).

padre(clancy, patty).
madre(jacqueline, patty).

padre(clancy, selma).
madre(jacqueline, selma).

padre(bob, ling).
madre(selma, ling).

esposos(homero, marge).
esposos(marge, homero).

esposos(abe, mona).
esposos(mona, abe).

esposos(clancy, jacqueline).
esposos(jacqueline, clancy).

esposos(bob, selma).
esposos(selma, bob).

amigo(homero, lenny).
amigo(homero, carl).
amigo(lenny, carl).

amigo(bart, milhouse).
amigo(lisa, janey).

amigo(marge, patty).
amigo(marge, selma).

companero(homero, lenny).
companero(homero, carl).
companero(lenny, carl).

companero(bart, milhouse).
companero(bart, rafa).
companero(bart, nelson).

companero(lisa, janey).
companero(lisa, rafa).
companero(lisa, milhouse).
companero(lisa, nelson).

companero(marge, patty).
companero(marge, selma).

vecino(bart, milhouse).
vecino(lisa, milhouse).

edad(homero, 39).
edad(marge, 36).
edad(bart, 10).
edad(lisa, 8).
edad(maggie, 1).

trabaja_en(homero, planta_nuclear).
trabaja_en(marge, ama_de_casa).
trabaja_en(bart, estudiante).
trabaja_en(lisa, estudiante).
trabaja_en(maggie, bebe).

serie(los_simpson).

estreno(los_simpson, '17_diciembre_1989').
temporadas(los_simpson, 35).
episodios(los_simpson, 750).

creador(los_simpson, matt_groening).

cadena(los_simpson, fox).

genero(los_simpson, animacion).
genero(los_simpson, comedia).


pais_origen(los_simpson, estados_unidos).

ciudad_ficticia(los_simpson, springfield).

% ======================================
% REGLAS
% ======================================

amigo(X, Y) :- amigo(Y, X).
companero(X, Y) :- companero(Y, X).
vecino(X, Y) :- vecino(Y, X).

trabajo(Persona, Trabajo) :-
    trabaja_en(Persona, Trabajo).

dato_serie(Dato, Valor) :-
    call(Dato, los_simpson, Valor).

```
