# Selección y justificación del gestor de dependencias

En Ruby, desde la versión 2.6.0, se encuentra **Bundler** dentro de la biblioteca estándar como una librería (gem) por defecto, por lo que no hace falta instalación. Además, tanto las guías oficiales de [RubyGems](https://guides.rubygems.org/) como la documentación de [Bundler](https://bundler.io/) indican el uso de `Gemfile` + `bundle install` como la práctica estándar del lenguaje.

# Selección y justificación del gestor de tareas

### Parámetros y normas de evaluación

Dado que la herramienta se ejecutará de forma reiterada tanto en el entorno local de desarrollo como en futuras automatizaciones del proyecto, se prioriza minimizar la sobrecarga de instalación, mantenimiento y configuración adicional. La elección se apoyará en los siguientes criterios en orden de prioridad (si hay empate en el primero, se decide con el segundo):

1. **Coste de instalación:** Número de dependencias externas que hay que instalar y mantener sobre el entorno base (incluyendo el tiempo medio de instalación medido con `hyperfine` cuando sea distinto de `0`).
2. **Tiempo de ejecución de la comprobación sintáctica (`check`):** Tiempo medio (y desviación estándar) medido con `hyperfine` al ejecutar la tarea `check` de cada gestor mediante `RubyVM::InstructionSequence.compile_file`.

Para evaluar opciones que puedan cubrir estos criterios dentro de un proyecto en Ruby, se han seleccionado tres candidatos habituales:

- **Rake (`Rakefile`):** Herramienta estándar de automatización de tareas en el ecosistema Ruby.
- **Thor (`Thorfile`):** Utilidad orientada a la construcción de tareas e interfaces de línea de comandos en Ruby.
- **GNU Make (`Makefile`):** Herramienta estándar de construcción y ejecución de tareas en entornos Unix.

### Mediciones y resultados

- **Rake**: 
    - Coste de instalación: 0
    - Tiempo de ejecución: 153.1ms +- 14.4ms
    - Evidencias: [Tiempo de Ejecución](../img/ejecucionRake.png)
- **Thor**: 
    - Coste de instalación: 555.9ms +- 62.9ms
    - Tiempo de ejecución: 130.9ms +- 10.8ms
    - Evidencias: [Coste de Instalación](../img/instalacionThor.png) / [Tiempo de Ejecución](../img/ejecucionThor.png)
- **GNU Make**: 
    - Coste de instalación: 0
    - Tiempo de ejecución: 90.6ms +- 7.1ms
    - Evidencias: [Tiempo de Ejecucion](../img/ejecucionMake.png)

### Decisión

Aplicando los dos criterios objetivos en el orden de prioridad establecido se elige **GNU Make** como gestor de tareas del proyecto.
