El siguiente proyecto corresponde a plataforma Spark-AirFlow, pensado para ser usado en proyectos ML

El Spark ademas de posser 3 Workers, dispone de jupyter Notebook, con todas las librerias de ML necesarias para el ensayo de modelos.

Nota:
Como estaPlataforma la utilice con la de MLFlow, heredo la definicion de Red de esta segunda y debe ser levantado antes que Spark.
    En el caso de querer independizar Spark de la red de MlFlow realizar el siguiente cambio en docker-compose.yml

    networks:
      mlflow_net:                                    --->>      Cambiar nombre preferentemente, sino podria haber 2
        name: compartida_desde_MLFLOW_a_Spark        --->>      borrar
        external: true                               --->>      driver: bridge

    Si cambia el nombre de Network "mlflow_net"   , recordar cambiarlo en todas las imagenes del docker-compose..

Fuera de este detalle, la plataforma es funcional disponiendo WEB en
    Spark Master            http://localhost:8090/
    Jupyter Notebook Spark  http://localhost:8898/
    Airflow                 http://localhost:8080/home

Estructura de unidades mapeadas de cada imagen, salvo la de "notebooks", que esta en la raiz, y corresponde a la imagen Jupyter, las demas imagenes tienen Directorio por imagen.

Es aconsejable generar los directorios manualmente y darle privilegio al usuario.

├── data
│   ├── airflow
│   │   ├── dags
│   │   ├── logs
│   │   └── plugins
│   ├── postgres
│   │   └── pg_data
│   └── spark
│       ├── master
│       ├── worker1
│       ├── worker2
│       └── worker3
└── notebooks


JUPYTER NOTEBOOK
Para poder ingresar se debe poner una key que se saca buscar el TOKEN en el log de la imagen docker activa
    docker logs SPARK_jupyter-lab
Buscar linea semejante a http://127.0.0.1:8888/lab?token=2dad68cebae72522ac5ae87cb0873482076ce13a935db2f0


