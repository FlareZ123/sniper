from math import comb
from fractions import Fraction
S = 10**6
CASES = [(7,3),(8,3),(9,4),(11,4),(13,5),(16,6),(17,7),(19,7),(23,8),(25,9),(27,9),(29,10),(31,10),(32,10)]

def cost(q,c,d):
    pnum,pden=c,q*(q-c)+c
    total=0
    for j in range(d+1):
        total+=(d+1-j)*((S*pnum+pden-1)//pden)
        pnum*= (q-j)*(q-c)
        pden*= (q-j-1)*(q-c)+c
    return total

def upper(q,d):
    B=[0]*(q+1)
    for s in range(q+1):
        B[s]=max([0]+[cost(q,c,d)+B[s-c] for c in range(2,min(s,q-2)+1)])
    return B

for q,d in CASES:
    B=upper(q,d);r=q-d+1;e=d-1
    assert (q-1)*B[q]<S*comb(d+3,3)
    assert r>2*e-3 and r>e and r>=4
    assert r*comb(r,3)>2*comb(q-1,3)
    if q%2==0:
        assert r>2*e and 2*r>q+1
        assert r*comb(r-1,2)>2*comb(2*q-3-r,2)
    print(q,d, r,B[q],(q-1)*B[q],S*comb(d+3,3))
