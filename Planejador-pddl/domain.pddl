(define (domain ResgateDrone)
    (:requirements :strips :typing)

    (:types
        Drone Location Item
    )

    (:predicates
        (Local ?d - Drone ?l - Location)
        (Conectado ?L1 - Location ?L2 - Location)
        (Ponto-de-Recarga ?l - Location)
        (Local-Item ?l - Location ?i - Item)
        (Carregando ?i - Item ?d - Drone)
        (Descarregado ?i - Item)
        (Pode-Voar ?d - Drone) ; substitui a bateria
    )

    (:action Voar
        :parameters (?d - Drone ?origem - Location ?destino - Location)
        :precondition (and (Local ?d ?origem) (Conectado ?origem ?destino) (Pode-Voar ?d))
        :effect (and (not (Local ?d ?origem)) (Local ?d ?destino) (not (Pode-Voar ?d)))
    )

    (:action Recarregar
        :parameters (?d - Drone ?l - Location)
        :precondition (and (Local ?d ?l) (Ponto-de-Recarga ?l))
        :effect (Pode-Voar ?d)
    )

    (:action Pegar
        :parameters (?d - Drone ?i - Item ?l - Location)
        :precondition (and (Local ?d ?l) (Local-Item ?l ?i))
        :effect (and (not (Local-Item ?l ?i)) (Carregando ?i ?d))
    )

    (:action Soltar
        :parameters (?d - Drone ?i - Item ?l - Location)
        :precondition (and (Local ?d ?l) (Carregando ?i ?d))
        :effect (and (not (Carregando ?i ?d)) (Descarregado ?i))
    )
)