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

psspy.case("input.sav")
data_1 = build_pm_data()    

merge_zi_connected_buses!(data)
correct_pv_bus_type!(data)
set_ac_pf_start_values!(data)
results = solve_ac_pf(data, optimizer)

update_data!(data, results["solution"])
flows = calc_branch_flow_ac(data)
update_data!(data, flows)

psspy.case("input.sav")
build_psse_data(data_1)
psspy.save("output.sav")
```
