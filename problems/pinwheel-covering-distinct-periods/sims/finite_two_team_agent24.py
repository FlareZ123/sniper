#!/usr/bin/env python3
"""Independent checks of the exact two-team finite-horizon theorem.
None means coverable forever. Only integer arithmetic, standard library.
"""
from math import gcd
from random import Random


def capacity(a,x,d):
    q,r=divmod(d,a)
    return q*x+min(x,r)


def negative_cycle(a,x,b,y,n):
    # Compressed complete difference-constraint graph on the lower ends
    # of the backward b-edges. Starting all distances at 0 adds a source.
    r=n-b
    c=b-y
    weights=[capacity(a,x,b+j)-c for j in range(-r,r+1)]
    d=[0]*(r+1)
    for _ in range(r+1):
        e=[min(d[j],min(d[i]+weights[j-i+r] for i in range(r+1)))
           for j in range(r+1)]
        if e==d:
            return False
        d=e
    return True


def finite_run(a,x,b,y):
    assert 1 <= a <= b and 0 <= x <= a and 0 <= y <= b
    if x*b+y*a>=a*b:
        return None
    if x==0:
        return y
    if y==0:
        return x
    if a==b:
        return x+y
    # Short-run solution: largest n with n-capacity(a,x,n)<=y.
    q,r=divmod(y,a-x)
    short=q*a+x+r
    if short<b:
        return short
    lo,hi=b,a+b-gcd(a,b)-1
    assert lo<=hi
    while lo<hi:
        mid=(lo+hi+1)//2
        if negative_cycle(a,x,b,y,mid):
            hi=mid-1
        else:
            lo=mid
    return lo


def brute(a,x,b,y):
    # Independent exhaustive finite suffix automaton.
    if x*b+y*a>=a*b:
        return None
    states={0}
    mask=(1<<(b-1))-1
    n=0
    while states:
        new=set()
        for s in states:
            for v in (0,1):
                t=(s<<1)|v
                if (t&((1<<a)-1)).bit_count()>x:
                    continue
                if min(b,n+1)-(t&((1<<b)-1)).bit_count()>y:
                    continue
                new.add(t&mask)
        n+=1
        states=new
    return n-1


def equality_word(a,x,b,y):
    g=gcd(a,b)
    assert a*b-b*x-a*y==g
    aa,bb=a//g,b//g
    t,x0=divmod(x,aa)
    c0=b-y-t*bb
    assert aa*c0-bb*x0==1
    l=aa+bb
    m=x0+c0
    j=aa-1
    w=[((i-j+1)*m)//l-((i-j)*m)//l for i in range(l-2)]
    # One active residue (g-1), t all-A residues, other residues B.
    out=[]
    for i in range(g*(l-1)-1):
        q,r=divmod(i,g)
        out.append(w[q] if r==g-1 else int(r<t))
    return out


def validate(a,x,b,y,w):
    n=len(w)
    for p,z,v in ((a,x,1),(b,y,0)):
        h=min(p,n)
        for i in range(n-h+1):
            assert sum(t==v for t in w[i:i+h])<=z,(a,x,b,y,w,p,i)


def main():
    cases=eq=0
    for b in range(2,15):
        for a in range(2,b+1):
            for x in range(1,a):
                for y in range(1,b):
                    if x*b+y*a>=a*b:
                        continue
                    f=finite_run(a,x,b,y)
                    assert f==brute(a,x,b,y),(a,x,b,y,f,brute(a,x,b,y))
                    g=gcd(a,b)
                    assert f<=a+b-g-1
                    assert (f==a+b-g-1)==(a*b-x*b-y*a==g)
                    if a*b-x*b-y*a==g:
                        w=equality_word(a,x,b,y)
                        assert len(w)==f
                        validate(a,x,b,y,w)
                        eq+=1
                    cases+=1
    print('PASS exhaustive suffix comparisons',cases,'sharp equality witnesses',eq)
    # Explicit checks at very large b; algorithm's compressed graph has <a vertices.
    rng=Random(24)
    count=0
    for _ in range(1000):
        a=rng.randrange(2,50)
        b=rng.randrange(10**18,10**18+1000000)
        x=rng.randrange(1,a)
        y=((a-x)*b-1)//a
        f=finite_run(a,x,b,y)
        g=gcd(a,b)
        assert f<=a+b-g-1
        assert (f==a+b-g-1)==(a*b-x*b-y*a==g)
        count+=1
    print('PASS large-period equality/bound checks',count)


if __name__=='__main__':
    main()
