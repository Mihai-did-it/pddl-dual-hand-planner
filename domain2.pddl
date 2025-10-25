(define (domain rooms-twohands)
  (:requirements :adl :typing)
  (:types key item - holdable 
          character room hand
         )

(:predicates 
(at      ?who   - character ?room1 - room)
(connected ?room2 - room      ?room3 - room)
(in      ?what  - holdable  ?room4 - room)
(holds   ?who   - character ?hand   - hand  ?what - holdable)
(free-hand ?who - character ?hand   - hand)
(locked-door ?room5 - room    ?room6 - room)
(is-key  ?key   - key        ?room5 - room ?room6 - room))

(:action move
  :parameters (?who - character ?room5 - room ?room6 - room)
  :precondition (and (at ?who ?room5) (connected ?room5 ?room6) (not (locked-door ?room5 ?room6)))
  :effect       (and (not (at ?who ?room5))
                     (at ?who ?room6)))

(:action pick-up
  :parameters (?who - character ?hand   - hand ?room7 - room ?what - holdable)
  :precondition (and (free-hand ?who ?hand)
                     (at        ?who ?room7)
                     (in        ?what ?room7))
  :effect       (and (not (free-hand ?who ?hand))
                     (not (in        ?what ?room7))
                     (holds      ?who ?hand ?what)))

(:action drop
  :parameters (?who - character ?hand   - hand ?room7 - room ?what - holdable)
  :precondition (and (holds ?who ?hand ?what)
                     (at    ?who ?room7))
  :effect       (and (free-hand ?who ?hand)
                     (in        ?what ?room7)
                     (not (holds   ?who ?hand ?what))))

(:action unlock
  :parameters (?who - character ?hand   - hand ?key  - key  ?room5 - room ?room6 - room)
  :precondition (and (locked-door ?room5    ?room6)
                     (is-key      ?key      ?room5    ?room6)
                     (holds       ?who      ?hand     ?key)
                     (at          ?who      ?room5))
  :effect       (and (not (locked-door ?room5    ?room6))
                     (not (locked-door ?room6    ?room5))
                     (connected     ?room5    ?room6)
                     (connected     ?room6    ?room5)
                     (not (holds     ?who      ?hand     ?key))
                     (free-hand     ?who      ?hand)))
)