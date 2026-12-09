#!/usr/bin/env python3
"""Exact rational constants for the full-range angular PF classification."""
from fractions import Fraction as F
from math import prod
B=[F(9,20),F(13,100)]+[F(1,4*2**j) for j in range(8)]+[F(1,512)]
def coeff(w,n,power=1):
    c=[F(1)]+[F(0)]*n
    for x in w*power:
        for i in range(1,n+1):c[i]+=x*c[i-1]
    return c
def hval(c):return prod(1/(1-c*x) for x in B)
def phase(c):return sum(c*x/(1-c*x) for x in B)
def edge_tail(r,c):
    v=coeff([c*x for x in B],r)
    return hval(c)*(phase(c)-(r+1))+sum((r+1-i)*v[i] for i in range(r+1))
def schur_tail(n,c):return hval(c)**2-sum(coeff([c*x for x in B],n-1,2))
def main():
    assert sum(B)==F(27,25)
    assert hval(F(1))<4 and phase(F(1))<F(8,5)
    assert F(200,199)*F(48,109)<F(9,20)
    assert F(200,199)*F(27,109)<F(1,4)
    assert F(200,199)*2/F(144,5)*F(7,3)/F(109,80)+2*F(200,199)**2/225<F(13,100)
    for n,c in [(3,F(71,100)),(4,F(81,100)),(5,F(87,100)),(6,F(91,100)),(7,F(93,100))]:
        # pi>157/50, cosine decreasing, Taylor upper polynomial.
        x=F(157,50*(n+1));assert 1-x*x/2+x**4/24<c
    for n,c in [(2,F(1,2)),(3,F(71,100)),(4,F(81,100)),(5,F(87,100))]:
        assert edge_tail(n,c)<F(1,8)
    assert edge_tail(6,F(1))<F(1,10)
    assert schur_tail(6,F(91,100))<1
    assert schur_tail(7,F(93,100))<1
    assert schur_tail(8,F(1))<1
    print('PASS all rational root separation, angle, edge and RSK tail bounds')
if __name__=='__main__':main()
