# AcuaState - Manejo de Estado en Flutter

Este proyecto es un acuario virtual que hice para practicar manejo de estado en Flutter.
La idea fue aprender comparando 5 formas diferentes en un mismo proyecto, cada una en una pantalla distinta.

## Pantallas del proyecto

| Pantalla | Que controla | Tecnica |
| --- | --- | --- |
| Control de Ambiente | Modo dia/noche | `InheritedWidget` |
| Peces | Lista de peces y hambre | `Provider` |
| Calidad del Agua | Suciedad del agua (limpia/turbia/critica) | `Bloc` |
| Tienda de Decoracion | Monedas y compras | `Riverpod` |
| Ajustes | Configuracion general y navegacion | `GetX` |

---

## Como lo entendi yo

### 1. InheritedWidget

Fue como empezar desde la base de Flutter.
Sirve para compartir datos entre widgets sin pasarlos uno por uno por constructor.

Senti que es util para entender como funciona todo por debajo, pero tambien se vuelve manual rapido.
Hay que escribir varias cosas para algo que otras librerias te resuelven mas facil.

### 2. Provider

Provider me parecio una version mas comoda de trabajar que InheritedWidget.
La logica queda en una clase aparte y cuando algo cambia, se actualiza la UI.

Es facil de leer y para empezar me parecio bastante amigable.
No senti tanta friccion para cosas cotidianas.

### 3. Bloc

Bloc fue el que mas me costo.
Entendi que funciona con eventos y estados, y que eso ayuda a tener orden, pero al principio se siente pesado.

Seguro en proyectos grandes tiene mucho sentido, pero para mi curva de aprendizaje fue la mas dura.

### 4. Riverpod

Riverpod fue con el que mejor me senti.
Me gusto que todo se vea claro y que no dependa tanto de pasar cosas por el arbol de widgets.

Senti el codigo mas limpio y facil de mantener mientras iba creciendo la pantalla.
Fue el que mas natural me salio al programar.

### 5. GetX

GetX se siente rapido para hacer cosas.
Navegar, mostrar mensajes y manejar estado fue bastante directo.

Lo que no me encanto fue que si te olvidas de envolver con `Obx`, la UI no se actualiza y no siempre es obvio por que.
Aun asi, para prototipos o cosas rapidas me parecio practico.

---

## Ranking personal (de mi favorito a mi menos favorito)

1. **Riverpod**
2. **InheritedWidget**
3. **Provider**
4. **GetX**
5. **Bloc**

---

## Por que Riverpod fue mi favorito

Fue el que me dio mas claridad al momento escribir el codigo.
No me enrede tanto con la estructura y senti que podia avanzar mas rapido sin perder orden.

En resumen: me parecio moderno, limpio y comodo para aprender bien manejo de estado.

## Por que Bloc fue el que menos disfrute

No digo que sea malo, solo que a mi me costo bastante.
Entre eventos, estados y toda la estructura, senti que iba mas lento en cosas que en otras tecnicas hacia mas directo.

Quizas con mas practica me termine gustando mas, pero por ahora fue el mas dificil para mi.

---

### Menciones aparte

**InheritedWidget**: me gusto para entender fundamentos, pero no lo usaria yo solo en una app grande porque es mas manual.

**GetX**: me parecio veloz y practico, pero facil de romper la reaccion en UI si se te pasa un `Obx`.
