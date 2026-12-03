# Selección y justificación del gestor de dependencias

En Ruby, desde la version 2.6.0, se encuentra **Bundler** dentro de la biblioteca estandar como una librería (gem) por defecto, por lo que no hace falta instalación. Además tanto en las guías oficiales de [RubyGems](https://guides.rubygems.org/) (Gestor de paquetes y servidor de bibliotecas de Ruby) como en la documentación de [Bundler](https://bundler.io/) indican el uso de `Gemfile` + `bundle install` como la práctica estándar del lenguaje.

# Selección y justificación del gestor de tareas

Se han evaluado tres herramientas compatibles con el flujo de trabajo en Ruby:

* **Rake (`Rakefile`):** Herramienta estándar de automatización en Ruby.
* **Thor (`Thorfile`):** Utilidad orientada a la construcción de tareas en línea de comandos.
* **GNU Make (`Makefile`):** Herramienta estándar de construcción en entornos Unix.

### Criterios de evaluación

Dado que esta herramienta se ejecutará de forma reiterada tanto en el desarrollo local como en futuros entornos automatizados (contenedores e integración continua), la elección se apoya en tres métricas objetivas:

1. **Dependencias externas requeridas:** Número de paquetes o gemas adicionales que deben instalarse sobre un entorno Ruby base.
2. **Tiempo de preparación del entorno:** Tiempo medido mediante `time` necesario para instalar la herramienta en un sistema limpio.
3. **Tiempo de ejecución de comprobación sintáctica:** Tiempo real medido con `time` al lanzar la validación de sintaxis (`ruby -c`) sobre los ficheros fuente.

### Mediciones y resultados

| Herramienta | Dependencias extra | Tiempo de instalación | Tiempo de ejecución (`check`) | Evidencia |
| :--- | :---: | :---: | :---: | :--- |
| **Rake** | 0 (incluido en Ruby) | 0 ms | 243.0 ms ±  13.9 ms | [Ejecucion](../img/ejecucionRake.png) |
| **Thor** | 1 gema (`thor`) | 882.8 ms ± 296.0 ms | 235.8 ms ±   9.5 ms | [Instalacion](../img/instalacionThor.png) / [Ejecucion](../img/ejecucionThor.png) |
| **GNU Make** | 0 (estándar en Linux) | 0 ms | 568.0 ms ±  36.0 ms | [Ejecucion](../img/ejecucionMake.png) |

## Decisión

Se elige **Rake** como gestor de tareas del proyecto ya que presenta un tiempo de ejecución prácticamente idéntico a Thor, pero este introduce una dependencia externa que añade casi un segundo en cada instalación limpia del entorno y Make resulta más del doble de lento y obliga a mantener sintaxis ajena al lenguaje. Rake ofrece un rendimiento óptimo sin dependencias adicionales y permite definir todas las tareas en Ruby.