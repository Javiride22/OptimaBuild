# Selección y justificación del gestor de dependencias

En Ruby, desde la version 2.6.0, se encuentra **Bundler** dentro de la biblioteca estandar como una librería (gem) por defecto, por lo que no hace falta instalación. Además tanto en las guías oficiales de [RubyGems](https://guides.rubygems.org/) (Gestor de paquetes y servidor de bibliotecas de Ruby) como en la documentación de [Bundler](https://bundler.io/) indican el uso de `Gemfile` + `bundle install` como la práctica estándar del lenguaje.

### Criterios de evaluación

Dado que la herramienta se ejecutará de forma reiterada tanto en el entorno local de desarrollo como en futuras automatizaciones del proyecto, se prioriza minimizar la sobrecarga de instalación, mantenimiento y configuración adicional. La elección se apoyará en los siguientes criterios objetivos y medibles:

1. **Dependencias externas requeridas:** Número de paquetes, gemas o binarios adicionales que es necesario instalar y mantener sobre el entorno base de Ruby. Se prioriza el menor valor posible para evitar gestionar librerías extra o posibles conflictos.
2. **Pasos de instalación necesarios:** Número de órdenes o gestiones previas requeridas para disponer de la herramienta funcional en el entorno actual (siendo 0 si ya viene disponible de serie).
3. **Tiempo de preparación del entorno:** Tiempo medio (y desviación estándar) medido con `hyperfine` necesario para instalar y dejar operativa la herramienta.
4. **Tiempo de ejecución de la comprobación sintáctica (`check`):** Tiempo medio (y desviación estándar) medido con `hyperfine` al ejecutar la misma orden de validación de sintaxis (`ruby -c`) sobre los ficheros fuente del proyecto.

# Selección y justificación del gestor de tareas

Para evaluar opciones que puedan cubrir estos criterios dentro de un proyecto en Ruby, se han seleccionado tres candidatos habituales:

- **Rake (`Rakefile`):** Herramienta estándar de automatización de tareas en el ecosistema Ruby.
- **Thor (`Thorfile`):** Utilidad orientada a la construcción de tareas e interfaces de línea de comandos en Ruby.
- **GNU Make (`Makefile`):** Herramienta estándar de construcción y ejecución de tareas en entornos Unix.

### Mediciones y resultados

- **Rake**: 
    - Dependencias externas: 0 
    - Pasos de instalación: 0 
    - Tiempo de preparación: 0 ms 
    - Tiempo de ejecución: 156ms +- 8.8ms 
    - Evidencias: [Captura de Disponibilidad](../img/disponibilidadRake.png) / [Captura de Ejecución](../img/ejecucionRake.png)
- **Thor**: 
    - Dependencia externas: 1 (thor) 
    - Pasos de instalación: 1 (gem install thor --no-document) 
    - Tiempo de preparación: 415ms +- 19.9ms 
    - Tiempo de ejecución: 156.5ms +- 18.6ms 
    - Evidencias: [Captura de Instalación](../img/instalacionThor.png) / [Captura de Ejecución](../img/ejecucionThor.png)
- **GNU Make**: 
    - Dependencias externas: 0 
    - Pasos de instalación: 0 
    - Tiempo de preparación: 0 ms 
    - Tiempo de ejecución: 68.5ms +- 7.6ms 
    - Evidencias: [Captura de Disponibilidad](../img/disponibilidadMake.png) / [Captura de Ejecución](../img/ejecucionMake.png)

## Decisión

Teniendo en cuenta los resultados medidos en el entorno de trabajo, se elige **GNU Make** como gestor de tareas del proyecto al superar o igualar en cada uno de los criterios establecidos a las demás herramientas candidatas.