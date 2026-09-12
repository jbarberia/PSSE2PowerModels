# PSSE2PowerModels.jl

**PSSE2PowerModels.jl** es un paquete de Julia diseñado para facilitar la conversión bidireccional de datos de redes de potencia entre el formato estándar de PSS®E (archivos `.raw`) y las estructuras de datos de diccionarios nativas de [PowerModels.jl](https://github.com/lanl-ansi/PowerModels.jl).

Este paquete permite a ingenieros e investigadores importar sistemas eléctricos desde PSS®E, ejecutar optimizaciones y flujos de potencia en Julia mediante PowerModels, y volver a exportar los resultados a formatos compatibles con PSS®E.

---

## Características principales

- **Conversión de PSS®E a PowerModels (`psse2pm`):** Convierte datos de redes desde archivos `.raw` a diccionarios compatibles con PowerModels.jl.
- **Conversión de PowerModels a PSS®E (`pm2psse`):** Exporta estructuras de datos de PowerModels a archivos `.raw` de PSS®E.
- **Procesamiento de controles y topología:** Modifica y ajusta parámetros de la red para garantizar la estabilidad numérica en simulaciones de optimización (OPF, PF).
- **Compatibilidad con múltiples versiones:** Diseñado para trabajar con las versiones de PSS®E (v34 y 36).

---

## Instalación

Puedes instalar el paquete directamente desde el gestor de paquetes de Julia (`Pkg`):

```julia
using Pkg
Pkg.add(url="[https://github.com/jbarberia/PSSE2PowerModels](https://github.com/jbarberia/PSSE2PowerModels)")

```

## Uso
```julia
using PSSE2PowerModels
using PowerModels
using Ipopt

# Ruta al archivo .raw
file_path = "ruta/a/tu_red.sav"

# Convertir archivo PSS/E a datos de PowerModels
pm_data = psse2pm(file_path)

# Imprimir información básica del sistema
println("Número de buses: ", length(pm_data["bus"]))
println("Número de generadores: ", length(pm_data["gen"]))

# Resolver el problema de Optimal Power Flow AC (AC-OPF)
result = solve_ac_opf(pm_data, Ipopt.Optimizer)

# Inspeccionar el estado del resultado
println("Estado de la solución: ", result["termination_status"])
println("Costo objetivo: ", result["objective"])

# Exportar diccionario de PowerModels a un archivo .sav
output_path = "red_modificada.sav"
pm2psse(pm_data, output_path)
```
