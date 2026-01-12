-- PROYECTO 01: Análisis de eficiencia de transporte en Austin
-- Objetivo: Limpiar datos de viajes para encontrar patrones de uso

SELECT 
    trip_id,
    subscriber_type,
    bike_type,
    start_time,
    -- Convertimos la duración a minutos para asegurar que sea numérica,es mas facil en minutos
    CAST(duration_minutes AS INT64) as duracion,
    start_station_name
FROM 
    `bigquery-public-data.austin_bikeshare.bikeshare_trips`
WHERE 
    -- FILTRO DE CALIDAD: Eliminamos viajes de menos de 2 min (posibles errores que no sirven)
    -- y viajes de más de 8 horas (bicicletas olvidadas o robadas se deduce por la cantidad de tiempo)
    duration_minutes > 2 
    AND duration_minutes < 480
    -- Filtramos para tener datos solo del último año disponible esta bien esa cantidad de datos
    AND start_time >= '2023-01-01'
ORDER BY 
    start_time DESC
    -- limitamos los datos a 500 
LIMIT 500
