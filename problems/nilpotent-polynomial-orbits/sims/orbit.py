"""Exact divisor/Newton orbit enumeration, no external dependencies."""
from math import isqrt, prod
from functools import lru_cache

@lru_cache(maxsize=16384)
def signed_divisors(x):
    n=abs(x)
    assert n
    D=set()
    for i in range(1,isqrt(n)+1):
        if n%i==0: D.update((i,n//i))
    return tuple(sorted(D | {-i for i in D}))

def value_newton(a,c,x):
    v=0
    for j in range(len(c)-1,-1,-1):
        v=c[j]+(x-a[j])*v
    return v

def enumerate_orbits(r,limit=None):
    assert r>0
    # Sengupta Thm. 1.5: m<=r for r>=3, m<=r+2 in general.
    if limit is None: limit=r if r>=3 else r+2
    stack=[((r,),())]
    while stack:
        a,c=stack.pop()
        x=a[-1]; i=len(c)
        if x==0:
            yield a,c
            continue
        if i==limit: continue
        v=value_newton(a,c,x)
        D=prod(x-y for y in a[:-1])
        for d in signed_divisors(x):
            if i and d%(x-a[-2]): continue
            y=x+d
            if y in a: continue
            if (y-v)%D: continue
            stack.append((a+(y,),c+((y-v)//D,)))

def spectrum(r):
    return {len(a)-1 for a,c in enumerate_orbits(r)}

if __name__=='__main__':
    import sys
    for r in range(1,int(sys.argv[1])+1):
        orb=list(enumerate_orbits(r)); s=sorted({len(a)-1 for a,c in orb})
        print(r, len(orb), s, flush=True)
