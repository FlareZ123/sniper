#!/usr/bin/env python3
"""Independent direct sign-space enumeration of the eight-vertex poset witness."""
from itertools import permutations, combinations, product
from fractions import Fraction as Q
def poly_mul(a,b):
    z=[Q(0)]*13
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    for d in range(12,3,-1): z[d-4]+=z[d]/2
    return tuple(z[:4])
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sign(p): return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def det(k,mask,signs):
    total=0
    for p in permutations(range(k)):
        term=sign(p)
        for i,j in enumerate(p):
            bit=i*k+j
            if not(mask>>bit)&1: term=0; break
            term*=signs[bit]
        total+=term
    return total
def direct_moment(k,mask):
    edges=[i for i in range(k*k) if (mask>>i)&1]
    total=(Q(0),)*4
    for values in product((-1,1),repeat=len(edges)):
        signs=[0]*(k*k); prob=(Q(1),Q(0),Q(0),Q(0))
        for edge,value in zip(edges,values):
            signs[edge]=value
            prob=poly_mul(prob,(Q(1),Q(value),Q(0),Q(0)))
        val=det(k,mask,signs)**2
        total=add(total,tuple(val*c/(2**len(edges)) for c in prob))
    assert total[1]==total[3]==0,(k,mask,total)
    return total[0],total[2]/2
def has_matching(k,mask):
    return any(all((mask>>(i*k+p[i]))&1 for i in range(k)) for p in permutations(range(k)))
def main():
    rows=(254,0,248,192,192,0,128,0); n=len(rows)
    g=[1]; h=[(Q(1),Q(0))]
    for k in range(1,5):
        count=0; aa=Q(0); bb=Q(0)
        for A in combinations(range(n),k):
            rem=[i for i in range(n) if i not in A]
            for B in combinations(rem,k):
                mask=sum(((rows[i]>>j)&1)<<(s*k+t) for s,i in enumerate(A) for t,j in enumerate(B))
                count+=has_matching(k,mask)
                a,b=direct_moment(k,mask); aa+=a; bb+=b
        g.append(count); h.append((aa,bb))
    print("g =",g); print("h = a+b*sqrt(2) =",h)
    assert g==[1,17,52,28,1]
    assert h==[(Q(1),Q(0)),(Q(17),Q(0)),(Q(52),Q(0)),(Q(24),Q(4)),(Q(1),Q(0))]
    print("PASS: direct sign-space enumeration of every signature submatrix")
if __name__=="__main__": main()
