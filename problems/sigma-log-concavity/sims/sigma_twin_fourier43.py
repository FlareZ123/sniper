#!/usr/bin/env python3
"""Independent exact Walsh checks for twin-neighborhood domination.
Not an exhaustive graph proof; the manuscript gives the unbounded argument.
"""
from itertools import product
from random import Random
from math import prod


def wht(a):
    a = a[:]
    h = 1
    while h < len(a):
        for i in range(0, len(a), 2*h):
            for j in range(i, i+h):
                x, y = a[j], a[j+h]
                a[j], a[j+h] = x+y, x-y
        h *= 2
    return a


def check_coefficients(r,t):
    # Assignment/character index interleaves the two bits at each vertex.
    lo=[]; hi=[]
    for i in range(4**r):
        a=[(i>>(2*j))&3 for j in range(r)]
        lo.append((4-len(set(a)))**t)
        hi.append(((3-len({x&1 for x in a}))*(3-len({x>>1 for x in a})))**t)
    W,V=wht(lo),wht(hi)
    B=2**(r-1); X=2**t-1; Y=2**t-2; U=3**t-3*2**t+3
    for i,(l,h) in enumerate(zip(W,V)):
        a=[(i>>(2*j))&3 for j in range(r)]
        par=0
        for x in a: par ^= x
        if par:
            assert l==h==0
            continue
        k=sum(x!=0 for x in a)
        distinct=len({x for x in a if x})
        lc=(-1)**k*3**(r-k)+U+(3*B*Y if k==0 else B*Y if distinct==1 else 0)
        hc=(B+X if all((x&1)==0 for x in a) else X)*(B+X if all((x>>1)==0 for x in a) else X)
        assert (l,h)==(4*lc,4*hc), (r,t,i,l,h,lc,hc)
        if r==2 or t>=r:
            assert abs(l)<=h, (r,t,i,l,h)
    return len(W)


def P(q,h,neighborhoods):
    return sum(prod(q-len({a[i] for i in N}) for N in neighborhoods)
               for a in product(range(q),repeat=h))


def main():
    count=0; pairs=0
    for r in range(2,8):
        for t in range(1,r+4):
            count+=check_coefficients(r,t); pairs+=1
    rng=Random(43); graphs=0
    for h in range(2,7):
        for _ in range(50):
            # Include an arbitrary root neighborhood, plus thin pair/singleton
            # classes and thick high-degree classes. Connectivity is not needed
            # for the P(3)^2 >= 3P(4) comparison when an edge is present.
            ns=[tuple(rng.sample(range(h),rng.randrange(1,h+1)))]
            for _ in range(rng.randrange(1,7)):
                r=rng.randrange(1,h+1)
                N=tuple(rng.sample(range(h),r))
                ns += [N]*rng.randrange(r if r>=3 else 1,(r if r>=3 else 1)+3)
            a,b=P(3,h,ns),P(4,h,ns)
            assert a*a>=3*b,(h,ns,a,b)
            graphs+=1
    print(f'{pairs} (r,t) pairs, {count} exact Walsh coefficients; {graphs} deterministic graph profiles: PASS')

if __name__=='__main__': main()
