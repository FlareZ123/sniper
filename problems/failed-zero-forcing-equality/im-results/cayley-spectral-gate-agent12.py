#!/usr/bin/env python3
"""Exact rational tests for the spectral near-Moore theorem; no floating point."""
from fractions import Fraction as F
from math import comb,isqrt

def moments(m,d):
    n=2**m; b=comb(d,2)
    L=F(2*(b+1)-n,6)
    A5=F(d*L,5)
    A6=F(3*b*b-3*b*n+3*b+n*n-3*n+2-6*comb(d,3),90)
    assert all(x.denominator==1 for x in [L,A5,A6])
    return [v-d**i for i,v in enumerate([n,0,n*d,0,n*(3*d*d-2*d),n*120*A5,n*(15*d**3-30*d*d+16*d+720*A6)])]

def poly_value(m,d,roots):
    assert len(roots)==6
    assert all(r%4==d%4 for r in roots)
    assert all(roots[i+1]-roots[i]==4 for i in [0,2,4])
    p=[1]
    for r in roots:
        q=[0]*(len(p)+1)
        for i,v in enumerate(p):q[i]-=r*v;q[i+1]+=v
        p=q
    return sum(a*b for a,b in zip(p,moments(m,d)))

def spectral_slack(n,d,a,transitive=False):
    b=comb(d,2)+1;c=n-b;t=F(c,b);e=F(d-2,2*c)
    assert 0<a<d*t
    p=F(a*a-d+2,2*c)
    assert p>0
    var=(d-2)*(1-t*t);z=d*t-a
    mass=z*z/(var+z*z)
    if transitive:
        if p*p<=e:return None
        return mass/t-(1-e)/(1-e/p**2)
    return mass-t*(1-e)-e/p**2

def old_candidates(m):
    n=2**m
    for d in range(6,isqrt(2*n)+2,6):
        b=comb(d,2);x=n-1-b-d;ell=2*(b+1)-n
        if x<2*(d-1) or ell<=0 or ell%6:continue
        L=ell//6
        if d*L%5:continue
        A5=d*L//5
        a6num=3*b*b-3*b*n+3*b+n*n-3*n+2-6*comb(d,3)
        if a6num<0 or a6num%90:continue
        A6=a6num//90
        if 15*A6+5*A5>comb(d,4) or 3*n>5*(b+1):continue
        yield d

def main():
    prior={m:list(old_candidates(m)) for m in range(3,20,2)}
    print('Previous parameter gates:',prior)
    assert prior[15]==[228] and prior[17]==[420,456] and prior[19]==[828,918,1008]
    assert not any(prior[m] for m in range(3,15,2))
    for m,d in [(17,420),(19,828)]:
        n=2**m;assert 16*(n-1-comb(d,2))>5*n
        print(m,d,'five-cycle coset density excluded')
    for m,d,roots in [(15,228,[-64,-60,-16,-12,12,16]),(17,456,[-124,-120,-24,-20,20,24])]:
        v=poly_value(m,d,roots);assert v<0
        print(m,d,'integer polynomial negative sum',v)
    for m,d,a in [(17,456,93),(19,918,169)]:
        s=spectral_slack(2**m,d,a);assert s>0
        print(m,d,'general spectral slack',s)
    print('First remaining dimension 19, degree 1008; no existence asserted.')

if __name__=='__main__':main()
