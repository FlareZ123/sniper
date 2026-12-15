"""Exact degree-stub certificate for triangle/K(2,3)-free residual cuts.

All verification uses Fraction and integer square roots. The analytic cut,
forcing, read-two, and tail arguments are in the accompanying manuscript.
"""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from functools import lru_cache
from math import isqrt

P,U=Q(3,20),Q(7,25)
T=1-P
D=40
A=Q(53,100) # A^2 > U
B=Q(57,200) # tail factor, U/F2(D-1) <= B
SCALE=10**8
TYPES=[(d,c) for d in range(3,D) for c in (d-1,d) if c>=3]
NUM=[6904135,5966901,1967686,1693564,673156,1667446,479013,547121,468963,149555,130862,39849,35423,10676,9610,2135,2531,621,658,181,174,56,53,22,22,14,13]+[11]*46

@lru_cache(None)
def F1(n):return 1-T**n
@lru_cache(None)
def F2(n):return 1-T**n-n*P*T**(n-1) if n>=2 else Q(0)

@lru_cache(None)
def sq(typ,k):
    d,c=typ;r=min(c-1,k-1);q=c-1-r
    if c==d:
        theta=min(Q(1),U/F2(c))
        return theta**2*(T**r*F2(q)**2+(r*P*T**(r-1)*F1(q)**2 if r else 0)+F2(r))
    theta=min(Q(1,2),U/F1(c))
    return theta**2*(T**r*F1(q)**2+F1(r))

@lru_cache(None)
def sqrt_upper(q):
    a=q.numerator*SCALE*SCALE;b=q.denominator
    n=isqrt(a//b)
    if n*n*b<a:n+=1
    assert n*n*b>=a
    return Q(n,SCALE)

@lru_cache(None)
def term(receiver,source):
    d,c=receiver;l=d-c
    return T*(T**l*sqrt_upper(sq(source,c-1))**(c-1)+
              (P*sqrt_upper(sq(source,c))**c/c if l else 0))

def tail_term(typ,f):
    d,c=typ;l=d-c
    return T*(T**l*f**(c-1)+(P*f**c/c if l else 0))

def g(typ):
    d,c=typ
    return min(U,F2(c) if c==d else F1(c)/2)

def main():
    assert len(NUM)==len(TYPES)
    lam={typ:Q(x,SCALE) for typ,x in zip(TYPES,NUM)}
    assert A*A>=U
    assert F2(D-1)>=U and F1(D-1)/2>=U and U/F2(D-1)<=B
    assert all(lam[typ]>=tail_term(typ,B) for typ in TYPES)
    for i,j in combinations_with_replacement(TYPES,2):
        assert lam[i]+lam[j]>=term(i,j)+term(j,i),(i,j)
    e={d:max(P-g(typ)+typ[1]*lam[typ] for typ in TYPES if typ[0]==d) for d in range(3,D)}
    assert A*D<D-1
    tail=P-U+T*((D-1)*A**(D-2)+P*A**(D-1))
    assert all(e[d]>=e[d+1] for d in range(3,10))
    assert all(e[d]<=e[10] for d in range(11,D)) and tail<=e[10]
    total=sum(e[d] for d in range(3,11))
    assert total < -Q(3,50),total
    print('PASS', len(TYPES)*(len(TYPES)+1)//2, 'finite cut-type pair inequalities; analytic tail checked')
    print('signed eight-bin sum',total,'<-3/50')
    print('forcing charge per vertex',1+U-P)

if __name__=='__main__':main()
