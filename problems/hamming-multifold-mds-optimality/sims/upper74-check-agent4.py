"""Exact diagnostics for the two-coordinate projection bound (not a solver proof)."""
from itertools import product, combinations
from math import comb
from random import Random

def sq(x): return sum(t*t for t in x)

def check(n,q, f):
    V=list(product(range(q),repeat=n)); idx={v:i for i,v in enumerate(V)}
    def J(f,i):
        return [sum(f[idx[v[:i]+(a,)+v[i+1:]]] for a in range(q)) for v in V]
    def B(f):
        cols=[J(f,i) for i in range(n)]
        return [sum(c[k] for c in cols)-(n-1)*f[k] for k in range(len(V))]
    bf=B(f); bbf=B(bf)
    terms=[J(J(f,i),j) for i,j in combinations(range(n),2)]
    a=q-2*(n-1); beta=(n-1)*(q-n+1)
    assert bbf==[a*bf[k]+beta*f[k]+2*sum(c[k] for c in terms) for k in range(len(V))]
    marg2=0
    for i,j in combinations(range(n),2):
        keep=[k for k in range(n) if k not in (i,j)]
        d={}
        for v,w in zip(V,f):
            key=tuple(v[k] for k in keep);d[key]=d.get(key,0)+w
        marg2+=sq(d.values())
    assert sum(x*y for x,y in zip(f,bbf))==a*sum(x*y for x,y in zip(f,bf))+beta*sq(f)+2*marg2

rng=Random(20261205); trials=0
for n in range(2,5):
    for q in range(n,8):
        for _ in range(3):
            check(n,q,[rng.randrange(5) for i in range(q**n)]);trials+=1

profiles=[d for d in product(range(6),repeat=4) if sum(d)==5]
possible=[d for d in profiles if sum((24+x)%5 for x in d)<=1]
assert len(profiles)==56 and len(possible)==4
assert all(sorted(d)==[1,1,1,2] for d in possible)
M=75
min_pair_sq=11*25+5*16
Dmax=57*M-2*comb(4,2)*min_pair_sq
assert Dmax==15 and 6*3>Dmax
assert 3*3-3==6
print(f'PASS: {trials} operator identity checks; {len(profiles)} deficit profiles; D<=15 contradicts D>=18')
