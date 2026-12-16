"""Exact diagnostics for outside-target fiber counting; theorem is analytic."""
from random import Random
from math import gcd

def count(n, a, x, k, y):
    g = gcd(a,n); q=n//g; inv2=(q+1)//2
    ans=0
    for t in range(1,k+1):
        d=(x-t*y)%n
        if d%g: continue
        j=((k-t-d//g)*inv2)%q
        if j<=k-t: ans += 1+(k-t-j)//q
    return ans

def check():
    rows=0; raw=0; rng=Random(81)
    for p in (3,5,7,11,13,17,19):
      for A in (p,p*p):
        for S in range(p):
          for r in range(A):
            k=A*S+r
            ok=all(((S+int(t<=r))*(k-t+1))%p==0
                   for t in range(1,A) if t%p)
            assert ok == (k%(p*A) in (0,p*A-2,p*A-1))
            rows+=1
    for _ in range(1200):
        p,E=rng.choice(((3,3),(3,4),(3,5),(5,2),(5,3),(7,2),(7,3)))
        n=p**E; v=rng.randrange(1,E); w=rng.randrange(v)
        a=p**v; g=p**w; A=a//g; M=n//a
        X=rng.randrange(1,n//g)
        while X%p==0: X=rng.randrange(1,n//g)
        x=g*X; k=rng.randrange(2,(n-3)//2+1)
        t=rng.randrange(1,A)
        while t%p==0: t=rng.randrange(1,A)
        y0=X*pow(t,-1,A)%A
        vals=[count(n,a,x,k,g*(y0+A*u)) for u in range(M)]
        s=(k-t)//A
        want=(s+1)*(k-t+1)-A*s*(s+1)//2
        assert sum(vals)==want
        if all(vals[u]==vals[(u+M//p)%M] for u in range(M)):
            assert want%p==0
        raw+=1
    print(f'PASS: {rows} exact sieve profiles; {raw} literal modular fiber sums')

if __name__=='__main__': check()
