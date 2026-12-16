from itertools import combinations
from fractions import Fraction
M = 17
R = {1, 2, 4, 8, 9, 13, 15, 16}
# Every nonempty set translates to a set containing 0.
max_edges = [0]*9
witness = [() for _ in range(9)]
for n in range(1,9):
    for rest in combinations(range(1,17),n-1):
        A=(0,)+rest
        e=sum((b-a)%M in R for a,b in combinations(A,2))
        if e>=max_edges[n]:
            max_edges[n]=e;witness[n]=A
assert max_edges == [0,0,1,3,5,8,11,14,18]
for n in range(18):
    m=min(n,17-n); c=m*(m-1)//2; e=max_edges[m]
    a=9*(8*m-c)+(3*n-17)**2-154-24*n
    b=-9*(2*e-c)+9+9*n
    assert a>=0 and b>=0
    if n in [5,6]: assert (a,b)==(0,0)
print('Paley 17:',max_edges,witness)
# Independent integer-cell method: modular pair-difference histogram.
for M,arcs,D,expected in [(240,[(0,35),(121,157),(191,200)],(220394,220154,220081),Fraction(105719,245760)),(300,[(0,45),(152,196),(246,256)],(416287,416015,415898),Fraction(4993423,11643588)),(1200,[(0,43),(244,419),(849,1031)],(27534970,27532530,27533400),Fraction(33040343,76800000))]:
    B={i for a,b in arcs for i in range(a,b)}
    r=[0]*M
    for a in B:
        for b in B:r[(a-b)%M]+=1
    counts=tuple(sum(r[d]*r[(c+2*d)%M] for d in range(M)) for c in range(3))
    assert counts==D
    ratio=Fraction(5*D[0]+6*D[1]+D[2],12*len(B)**3)
    assert ratio==expected and ratio>Fraction(3,7)
    print(M,len(B),counts,ratio)
assert Fraction(33040343,76800000)>Fraction(2230171,5184000)
