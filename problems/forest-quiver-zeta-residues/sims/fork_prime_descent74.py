#!/usr/bin/env python3
"""Finite diagnostics of the analytic prime-primary descent (not its proof)."""
from fractions import Fraction
from math import gcd
from random import Random
from ramified_fork_recurrence74 import opposite_low, equal_num, val

def prime_factors(n):
    p=2;out=[]
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:out.append(n)
    return out

def order2(p):
    assert p>2
    a=2%p;t=1
    while a!=1:a=2*a%p;t+=1
    return t

def allowed(k,u):
    g=gcd(k,u);t=k//g
    return t==6 or any(p>2 and order2(p)==t for p in prime_factors(g))

def main():
    rng=Random(7413);n=0
    for _ in range(1200):
        H=rng.choice([7,11,13,17,49]);u=H*rng.randrange(1,10)
        a,b,d=[rng.randrange(1,3*H) for _ in range(3)]
        d+=(-a-b-d)%H;r=a+b+d
        if all(z%H==0 for z in [a,b,d]):continue
        S=[0]+sorted(rng.sample(list(range(H,7*H,H)),rng.randrange(0,7)))
        z=val(opposite_low(a,b,d,S,r-1),u,r-1)
        assert z<r,(H,u,a,b,d,S,z)
        n+=1
    print('opposite prime-primary residue separation:',n)
    n=0
    for _ in range(1200):
        H=rng.choice([11,13,17,19,121]);e=H*rng.randrange(1,4)
        a,A=sorted([rng.randrange(1,3*H),rng.randrange(1,3*H)])
        A+=(-a-2*A)*pow(2,-1,H)%H
        if a==A or a%H==0 or (A-a)%H==0:continue
        d=e+A;B=[d,d+H,d+2*H];s=e+a+A
        f=(2*s+B[-1])//e+1;M=f*e
        J=e+s+A-a
        assert J<M
        assert val(equal_num(a,A,e,M,B,J),e,J)<=J
        n+=1
    print('equal-total distinct-residue diagnostics:',n)
    n=0
    for i in range(6):
        for j in range(5):
            for k in range(4):
                u=2**i*3**j*5**k
                for f in range(1,9):
                    M=f*u;K=set()
                    for t in (2,4,6):
                        for v in range(1,7):
                            if u%v or gcd(t,v)!=1:continue
                            z=t*(u//v)
                            if M<z<2*M and allowed(z,u):K.add(z)
                    assert len(K)<=2
                    if f==1:assert K<=set(z for z in [Fraction(4*M,3),Fraction(6*M,5)])
                    elif f==3:assert K<=set([Fraction(4*M,3)])
                    elif f==4:assert K<=set([Fraction(3*M,2)])
                    elif f==5:assert K<=set([Fraction(6*M,5)])
                    else:assert not K
                    n+=1
    print('smooth denominator-order arithmetic:',n)
    n=0
    for u in range(1,300):
        ps=prime_factors(u)
        if not ps or ps[-1]<7:continue
        P=ps[-1];H=1;w=u
        while w%P==0:H*=P;w//=P
        for f in range(1,9):
            M=f*u
            for k in range(M+1,2*M):
                if allowed(k,u):assert k%H==0
                n+=1
    print('primitive-prime descent arithmetic:',n)
    n=0
    for q in (8,16,32,64):
        for i in range(5,4*q):
            U=Fraction(i,4)
            for j in range(5,4*q):
                V=Fraction(j,4)
                if U*V>q:continue
                assert (q-U)*(q-V)>=q*(U-1)*(V-1)
                n+=1
    print('real pair domination:',n)

if __name__=='__main__':main()
