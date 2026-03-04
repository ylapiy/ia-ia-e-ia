(define (problem ResgateDrone-problema1)
    (:domain ResgateDrone)

    (:objects
        drone1 - Drone
        base local1 local2 - Location
        item1 - Item
    )

    (:init
        (Conectado base local1)
        (Conectado local1 base)
        (Conectado local1 local2)
        (Conectado local2 local1)

        (Local drone1 base)
        (Local-Item local2 item1)
        (Ponto-de-Recarga base)
        (Pode-Voar drone1)
    )

    (:goal
        (and
            (Descarregado item1)
            (Local drone1 base)
        )
    )
)