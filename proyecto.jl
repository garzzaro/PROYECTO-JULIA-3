abstract type Sensor end

struct SensorTemperatura <: Sensor
    ID::Int
    lecturas::Vector{Float64}
end

struct SensorHumedad <: Sensor
    ID::Int
    lecturas::Vector{Float64}
end

function procesar_datos(s::SensorTemperatura)
    println("Analizando Sensor de Temperatura #$(s.ID)...")
    promedio = sum(s.lecturas) / length(s.lecturas)
    return "Promedio: $(round(promedio, digits=2))°C"
end

function procesar_datos(s::SensorHumedad)
    println("Analizando Sensor de Humedad #$(s.ID)...")
    max_h = maximum(s.lecturas)
    return "Humedad Máxima detectada: $max_h%"
end

function ejecutar_reporte(sensores::Vector{Sensor})
    println("--- REPORTE METEOROLÓGICO ---")
    
   
    for sensor in sensores
        if isempty(sensor.lecturas)
            println("Sensor $(sensor.ID) no tiene datos.")
            continue
        end
        
        resultado = procesar_datos(sensor)
        println(resultado)
    end
    
    ids = map(s -> s.ID, sensores)
    println("\nProceso finalizado para los IDs: $ids")
end


mis_sensores = [
    SensorTemperatura(101, [22.5, 23.0, 21.8, 25.2]),
    SensorHumedad(202, [45.0, 50.5, 48.2]),
    SensorTemperatura(103, [19.0, 20.1])
]

ejecutar_reporte(mis_sensores)