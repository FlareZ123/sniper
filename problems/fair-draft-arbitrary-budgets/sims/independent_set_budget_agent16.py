#!/usr/bin/env python3
"""Exact diagnostic for Agent16 independent-set tail. Standard library only."""
from fractions import Fraction
from math import isqrt

def defect(word,i,j,h):
    retain=max(0,word.count(j)-h)
    H=seen=0
    walks=[]
    for x in word:
        if x==i:
            H-=1
        elif x==j:
            seen+=1
            if seen<=retain:
                H+=1
        walks.append(H)
    J=H
    ans=0
    for x,u in zip(reversed(word),reversed(walks)):
        J=max(J,u)
        ans+=u if x in (i,j) else J
    return ans

def capacities(n,p,bb):
    q=n-p
    D=n*(n-1)-2
    s0=(Fraction(4*p-2)+Fraction((n+2)*q,2))/(n*n+2*p-4)
    s=Fraction(0) if n*q<=4 else min(Fraction(1,2),s0) if bb else Fraction(1,2)
    A=(2*n*p+2+(n*q-4)*s)/D
    B=(n+2)*(2*p+Fraction(q,2)-p*s)/D
    return s,min(A,B) if bb else A

def construct(n,p,h,bb):
    q=n-p
    I=list(range(p)); B=list(range(p,n))
    s,C=capacities(n,p,bb)
    # Closest integer to h*sqrt(2*s), without floating-point.
    x=2*s*h*h
    l=isqrt(x.numerator//x.denominator)
    if x>=Fraction((2*l+1)**2,4): l+=1
    l=min(h,l)
    k=h-l
    S=l*(l-1)//2
    tail=B*k+(B+I)*l+I*(k+h)
    Q=h*h-2*S
    F={i:sum(len(tail)-t for t,x in enumerate(tail) if x==i) for i in range(n)}
    assert min(F[i] for i in I)==2*p*h*h+q*S+h*(2-p)
    assert min(F[i] for i in B)==(2*p+Fraction(q,2))*h*h-p*S+h*(1-Fraction(q,2))
    D=n*(n-1)-2
    cross=(n*min(F[i] for i in I)+2*Q-2*n)//D
    internal=((min(F[i] for i in B)-2)*(n+2))//D if bb else cross
    T=min(cross,internal)
    assert T>0
    a=(T+Q)//n; b=n*T//(n+2)
    assert 0<=a<=T
    cuts=sorted({0,a,b,T})
    pref=[]
    for x,y in zip(cuts,cuts[1:]):
        BO=B if x<b else B[::-1]
        P=I+BO if x<a else BO+I
        pref+=P*(y-x)
    return pref+tail,tail,F,Q

def main():
    words=arcs=extensions=0
    for n in range(3,10):
        for p in range(1,n):
            for bb in (True,False):
                for h in (3,5,8,13,22):
                    w,tail,F,Q=construct(n,p,h,bb)
                    edges=[(i,j) for i in range(n) for j in range(i+1,n)
                           if not(i<p and j<p) and (i<p or bb)]
                    for i,j in edges:
                        for x,y in ((i,j),(j,i)):
                            assert defect(tail,x,y,h)==(-Q if x>=p and y<p else -F[x])
                            assert defect(w,x,y,h)<=0,(n,p,h,bb,x,y)
                            arcs+=1
                            # Arbitrary distinct-agent append (here fixed order).
                            for r in (1,n-1):
                                assert defect(w+list(range(r)),x,y,h+1)<=0
                                extensions+=1
                    words+=1
    print(f"PASS {words} words, {arcs} directed defects, {extensions} append defects")

if __name__=="__main__":
    main()
