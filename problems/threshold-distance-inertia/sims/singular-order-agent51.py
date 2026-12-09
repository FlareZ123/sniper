"""Exact diagnostics for the singular-distance order theorem; no external dependencies."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

def inertia(m):
    p=0
    c=F(0)
    for i,a in enumerate(m):
        a-=2*(i==0 or i==len(m)-1)
        if c is None:
            p+=1
            c=F(0)
            continue
        y=a+c
        if y>0:
            p+=1
        c=-2/y if y else None
    return p-len(m)//2+1, int(c is None)

def comps(n,k):
    if k==1:
        if n>=1:
            yield (n,)
        return
    for a in range(1,n-k+2):
        for b in comps(n-a,k-1):
            yield (a,)+b

def equality_word(bits):
    s=(0,)+bits
    return tuple(3+s[i]-s[i-1] for i in range(1,len(s)))+(4-s[-1],)

def main():
    base={7:(3,4),8:(4,1,1,2),9:(4,1,2,2),10:(6,1,2,1),11:(8,1,1,1),12:(4,1,5,2)}
    for n,m in base.items():
        assert sum(m)==n and inertia(m)==(1,1),(n,m,inertia(m))
    for k in range(1,101):
        for n,m in base.items():
            w=(3,)*(2*(k-1))+m
            assert sum(w)==n+6*(k-1) and inertia(w)==(k,1)
    print("600 sharpness witnesses PASS")
    for h in range(1,8):
        for b in product((0,1),repeat=2*h-1):
            m=equality_word(b)
            assert sum(m)==6*h+1 and inertia(m)==(h,1)
    print("all 10922 equality words through h=7 PASS")
    count=Counter()
    equ=Counter()
    for n in range(2,20):
        for h in range(1,n//2+1):
            for m in comps(n,2*h):
                p,z=inertia(m)
                count["all"]+=1
                if z:
                    count["singular"]+=1
                    assert n>=6*p+1,(m,p)
                    if n==6*p+1:
                        assert h==p
                        assert m in {equality_word(b) for b in product((0,1),repeat=2*h-1)}
                        equ[n]+=1
    assert count==Counter(all=262143,singular=4914)
    assert equ==Counter({7:2,13:8,19:32})
    print(count,"equalities",equ)

if __name__=="__main__":
    main()
