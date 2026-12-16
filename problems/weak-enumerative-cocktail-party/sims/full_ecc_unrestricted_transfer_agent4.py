#!/usr/bin/env python3
"""Independent exact regression checks for the group-Hall bound and transfer."""
from itertools import product, combinations_with_replacement
from math import factorial as f, prod
from functools import lru_cache
from random import Random

def F(v): return prod(max(1,x-i) for i,x in enumerate(sorted(v)))

def sdr(rows):
    ways={0:1}
    for mask in sorted(rows,key=int.bit_count):
        new={}
        for used,w in ways.items():
            v=mask & ~used
            while v:
                c=v&-v; v-=c
                m=used|c;new[m]=new.get(m,0)+w
        ways=new
    return sum(ways.values())

def compositions(n):
    if not n:yield ();return
    for k in range(1,n+1):
        for rest in compositions(n-k):yield (k,)+rest

def union_bound(rows,groups):
    u=[];i=0
    for l in groups:
        m=0
        for x in rows[i:i+l]:m|=x
        u.append(m.bit_count()-(len(rows)-len(groups)));i+=l
    return F(u)

@lru_cache(None)
def fac(x): return f(x)

def virtual(j,x,ds):
    M=[1]+[0]*j
    for i,d in enumerate(ds):
        for l in range(i+1,0,-1):M[l]+=M[l-1]*max(0,min(d,x)-l+1)
    return sum(M[l]*fac(x-l)//fac(x-2*j+l) for l in range(max(0,2*j-x),j+1))

def real(j,x,ds):
    a=x-j;p=min(a,j)
    return prod((x-2*t)*(x-2*t-1)+ds[t] for t in range(p))*prod(max(0,e-i+1) for i,e in enumerate(ds[p:],1))

def check():
    rng=Random(20261202);nchecked=0;hchecked=0
    for n in range(1,5):
        groups=list(compositions(n))
        for rows in product(range(1,1<<n),repeat=n):
            c=sdr(rows)
            if c:
                for g in groups:
                    assert c>=union_bound(rows,g),(rows,g,c,union_bound(rows,g));hchecked+=1
            nchecked+=1
    for trial in range(6000):
        n=rng.randrange(1,10);p=n+rng.randrange(4)
        rows=[rng.randrange(1,1<<p)|(1<<i) for i in range(n)]
        g=[];remaining=n
        while remaining:
            z=rng.randint(1,remaining);g.append(z);remaining-=z
        c=sdr(rows);assert c>=union_bound(rows,g);hchecked+=1
    print('Hall systems enumerated:',nchecked,'Hall/group checks:',hchecked,flush=True)
    transfer=0
    for j in range(1,8):
        for x in range(j,2*j+1):
            for ds in combinations_with_replacement(range(x+1),j):
                assert real(j,x,ds)>=virtual(j,x,ds),(j,x,ds);transfer+=1
    print('Exhaustive transfer profiles:',transfer,flush=True)
    for _ in range(5000):
        j=rng.randint(1,100);x=rng.randint(j,3*j)
        ds=sorted(rng.randint(0,x+j) for _ in range(j))
        assert real(j,x,ds)>=virtual(j,x,ds),(j,x,ds)
    print('Random transfer profiles: 5000',flush=True)
if __name__=='__main__':check()
