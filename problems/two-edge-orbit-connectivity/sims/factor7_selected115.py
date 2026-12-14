#!/usr/bin/env python3
"""Exact necessary-condition residuals for four factor-seven degrees."""
from factor5_semiprimes115 import rows

UPPER={91:16,133:23,203:56,217:37}
LOWER={
91:{('D',c,7,13,1,13*c,((10,9),),c>=14) for c in range(11,16)},
133:{('D',c,7,19,1,19*c,(),True) for c in range(20,23)},
203:({('I',c,7,29,3,29*c//3,(0,)) for c in range(30,55,3)}|
     {('I',c,7,29,5,29*c//5,(0,)) for c in (40,45,50,55)}|
     {('I',49,7,29,7,203,(1,))}),
217:{('D',c,7,31,1,31*c,(),True) for c in range(32,37)},
}
EQUALITY={
91:{('D',16,7,13,1,208,((10,9),(15,6)),True),
    ('D',16,13,7,1,112,((15,6),),True)},
133:{('D',23,7,19,1,437,((22,6),),True),
     ('D',23,19,7,1,161,((22,6),),True)},
203:{('I',56,7,29,7,232,(0,1)),('D',56,7,29,7,232,((7,28),),False)},
217:{('D',37,7,31,1,1147,((36,6),),True),
     ('D',37,31,7,1,259,((36,6),),True)},
}
for d,u in UPPER.items():
    got={row for c in range(1,u) for row in rows(d,c)}
    assert got==LOWER[d],(d,'unexpected',got-LOWER[d],'missing',LOWER[d]-got)
    assert set(rows(d,u))==EQUALITY[d],(d,list(rows(d,u)))
    print(d,u,len(got),len(EQUALITY[d]),'PASS')
