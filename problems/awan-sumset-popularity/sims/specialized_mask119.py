#!/usr/bin/env python3
"""Check fixed certificates that the six specialized quartic pencils have
proper geometric-reducibility locus. No random search is needed."""
from math import comb
from top_fan119 import dot, irred4, moment_value, nonsingular

# E,C,D,A,B,p, smooth point, two restriction vectors, binary coefficients.
W=[
(0,0,0,1,1,5,(0,3,0),(2,0,3),(3,1,3),(2,3,3,2,1)),
(0,1,0,1,1,5,(3,0,0),(4,1,0),(0,0,2),(2,3,4,2,3)),
(0,1,1,1,1,5,(0,3,0),(2,0,3),(3,1,3),(2,3,3,2,1)),
(1,0,0,1,2,5,(3,4,1),(4,4,0),(2,3,0),(1,2,4,3,4)),
(1,1,0,1,1,5,(0,1,1),(4,3,1),(0,2,1),(1,4,0,3,3)),
(1,1,1,1,2,7,(6,5,6),(4,0,1),(2,1,1),(4,4,1,1,6)),
]
def main():
    for E,C,D,A,B,p,z,a,b,target in W:
        fs={(1,0,0):1,(0,1,0):A,(1,1,0):-B,(0,0,1):1,
            (1,0,1):-E,(0,1,-1):C,(1,1,-1):-D}
        fs={f:k for f,k in fs.items() if k}
        assert moment_value(fs,z,p)==0 and nonsingular(fs,z,p)
        co=[comb(4,j)*sum(k*dot(f,a)**j*dot(f,b)**(4-j) for f,k in fs.items())%p
            for j in range(5)]
        assert tuple(co)==target and irred4(co,p)
        print(E,C,D,'PASS',p,co)
    assert {(e,c,d) for e,c,d,*_ in W}=={(e,c,d) for e in range(2) for c in range(2) for d in range(c+1)}
    print('PASS all six geometric-irreducibility witnesses')
if __name__=='__main__':main()
