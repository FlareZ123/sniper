"""Exact degree arithmetic and independent finite-field rank checks."""
from math import gcd
from itertools import combinations
from functools import reduce
from random import Random

def phis(n):
    v=list(range(n+1))
    for p in range(2,n+1):
        if v[p]==p:
            for j in range(p,n+1,p):v[j]-=v[j]//p
    return v

def ell(ds):
    v=phis(max(ds));return sum(v[e] for e in range(1,len(v)) if any(d%e==0 for d in ds))

def rank(n,ds,p,U=()):
    U=set(U);b={}
    for d in ds:
        rows=[list(range(a,n,d)) for a in range(d) if not U.intersection(range(a,n,d))]
        if not rows:continue
        for row in rows[1:]:
            v=[0]*n
            for x in row:v[x]=(v[x]+1)%p
            for x in rows[0]:v[x]=(v[x]-1)%p
            for i in range(n-1,-1,-1):
                if not v[i]:continue
                if i not in b:
                    inv=pow(v[i],-1,p);b[i]=[x*inv%p for x in v];break
                c=v[i];v=[(x-c*y)%p for x,y in zip(v,b[i])]
    return len(b)

D=list(range(251,501))
assert ell(D)==76116 and ell(list(range(251,400)))==41646
assert min(ell([d for d in D if d!=m]) for m in range(400,501))==75618
assert 37*1999+sum(phis(37)[1:])==74395
assert 20*1999+sum(phis(20)[1:])==40108
assert [ell(list(range(a,a+6))) for a in range(333,337)]==[2004,2010,2010,2020]
assert all(ell(list(range(a,a+6)))>2000 for a in range(333,395))

rng=Random(3502);checks=robust=0
for n in range(2,31):
    for _ in range(8):
        ds=sorted(rng.sample(range(1,n+1),rng.randint(1,min(n,7))))
        L=ell(ds)
        # Exact characteristic-independent lcm degree, using gcd inclusion-exclusion.
        assert L==sum((-1)**(j+1)*sum(reduce(gcd,T) for T in combinations(ds,j)) for j in range(1,len(ds)+1))
        for p in (2,3,5,7,101):
            assert rank(n,ds,p)==min(n,L-1),(n,ds,p,L)
            checks+=1
# Test robust theorem with arbitrary deleted sets (including residue collisions).
for n in range(8,28):
    ds=list(range(2,n+1));L=ell(ds)
    for r in range(1,min(n,5)):
        if L<=(r+1)*(n-1)+sum(phis(r+1)[1:]):continue
        for _ in range(3):
            U=rng.sample(range(n),r)
            for p in (2,3,5,101):
                assert rank(n,ds,p,U)==n-r,(n,U,p)
                robust+=1
print("PASS",checks,"full-rank formulas;",robust,"arbitrary-deletion ranks; 2000-point degree certificates")
