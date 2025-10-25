(define (problem problem6)
   (:domain rooms-twohands)
   (:objects c1                          - character
             r1 r2 r3 r4 r5 r6           - room
             hw1 hw2 hw3 hw4             - room
             hd1 hd2                     - hand
             it1 it2 it3 it4 it5         - item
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
(connected hw2 hw3)
(connected hw3 hw2)
(connected hw3 r3)
(connected r3 hw3)
(connected hw3 r4)
(connected r4 hw3)
(connected hw3 hw4)
(connected hw4 hw3)
(connected hw4 r6)
(connected r6 hw4)
(in it1 r2)
(in it2 r3)
(in it3 r4)
(in it4 r5)
(in it5 r6)
(at c1     r1)
(free-hand c1 hd1)
(free-hand c1 hd2)
)

(:goal (and (in it1 r1)
            (in it2 r1)
            (in it3 r1)
            (in it4 r1)
            (in it5 r1)))
)