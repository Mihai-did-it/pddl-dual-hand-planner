(define (problem problem7)
   (:domain rooms-twohands)
   (:objects c1                          - character
             r1 r2 r3 r4 r5 r6           - room
             hw1 hw2 hw3 hw4             - room
             hd1 hd2                     - hand
             k1 k2 k3                    - key
             it6                         - item
   )

(:init
(connected r1 hw1)
(connected hw1 r1)
(connected hw1 hw2)
(connected hw2 hw1)
(connected hw2 r2)
(connected r2 hw2)
(connected hw2 r5)
(connected r5 hw2)
(connected hw3 r3)
(connected r3 hw3)
(connected hw4 r6)
(connected r6 hw4)
(locked-door hw2 hw3)
(locked-door hw3 hw2)
(locked-door hw3 r4)
(locked-door r4 hw3)
(locked-door hw3 hw4)
(locked-door hw4 hw3)
(in k1   r2)
(is-key k1   hw2 hw3)
(in k2   r3)
(is-key k2   hw3 r4)
(in k3   r4)
(is-key k3   hw3 hw4)
(in it6 r6)
(at c1     r1)
(free-hand c1 hd1)
(free-hand c1 hd2)
)

(:goal (in it6 r1))
)