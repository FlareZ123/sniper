#!/usr/bin/env python3
"""Finite regressions for sparse conditional phase proof (not a formalization)."""
from fractions import Fraction as F
from itertools import product
from math import exp, e, cos, pi
from cmath import exp as cexp
import random

rng=random.Random(3106611)

def law_for(x,theta):
    # inactive or either of two finite support sets
    return [(None,1-theta),(x[0],theta/2),(x[1],theta/2)]

n_mgf=0; n_influence=0
for trial in range(160):
    k=rng.randrange(2,7)
    weights=[F(rng.randrange(1,8),8) for _ in range(5)]
    supports=[(frozenset(j for j in range(5) if rng.randrange(2)),
               frozenset(j for j in range(5) if rng.randrange(2))) for _ in range(k)]
    theta=F(rng.randrange(1,6),10)
    laws=[law_for(x,theta) for x in supports]
    def J(xs):
        counts=[sum(x is not None and j in x for x in xs) for j in range(5)]
        return sum(w*n for w,n in zip(weights,counts) if n>=2)
    D=2*sum(weights)
    values=[]
    for xs in product(*laws):
        p=F(1)
        for x,q in xs:p*=q
        X=tuple(x for x,q in xs)
        f=J(X)
        values.append((p,f))
        for i in range(k):
            assert abs(f-J(X[:i]+(None,)+X[i+1:]))<=D
            n_influence+=1
    mu=sum(p*f for p,f in values)
    for s in [1/(4*float(D)), 1/(2*float(D)), -1/(2*float(D))]:
        mgf=sum(float(p)*exp(s*float(f-mu)) for p,f in values)
        assert mgf<=exp(e*s*s*float(theta)*float(D)**2*k/2)+1e-12
        n_mgf+=1

# Test full selected-list factors including arbitrary base-label product.
signs=list(product((-1,1),repeat=2))
def rankone(a,b,base,x): return base*a[x//2]*b[x%2]
def max_rankone(h):
    return max(abs(sum(cexp(1j*h[x])*a[x//2]*b[x%2]
                       for x in range(4))/4) for a,b in product(signs,repeat=2))
n_expansion=0
for k in range(2,6):
    for trial in range(80):
        phase=[[rng.uniform(-4,4) for _ in range(4)] for i in range(k)]
        targets=[]
        for _ in range(rng.randrange(1,7)):
            touched=sorted(rng.sample(range(k),rng.randrange(k+1)))
            rows={i:(rng.choice(signs),rng.choice(signs),
                     (-1)**sum(rng.randrange(2) for _ in range(rng.randrange(0,7))))
                  for i in touched}
            targets.append((F(rng.randrange(1,8),40),rng.choice((-1,1)),rows))
        high=[]
        for _ in range(rng.randrange(0,3)):
            high.append((F(rng.randrange(1,8),40),rng.choice((-1,1)),
                {i:(rng.choice(signs),rng.choice(signs),rng.choice((-1,1))) for i in range(k)}))
        local=[h[:] for h in phase]
        C=sum(w*f for w,f,rows in targets)
        J=sum(w*len(rows) for w,f,rows in targets if len(rows)>=2)
        H=sum(w for w,f,rows in high)
        for w,f,rows in targets:
            for i,(a,b,base) in rows.items():
                for x in range(4):
                    local[i][x]+=float(w*f*(rankone(a,b,base,x)-1))
        char=0j
        for X in product(range(4),repeat=k):
            direct=sum(phase[i][X[i]] for i in range(k))
            interaction=F(0)
            for w,f,rows in targets:
                zs=[rankone(a,b,base,X[i]) for i,(a,b,base) in rows.items()]
                p=1
                for z in zs:p*=z
                direct+=float(w*f*p)
                if len(zs)>=2:
                    interaction+=w*f*(p-sum(zs)+len(zs)-1)
            for w,f,rows in high:
                p=1
                for i,(a,b,base) in rows.items():p*=rankone(a,b,base,X[i])
                direct+=float(w*f*p)
                interaction+=w*f*p
            assert abs(direct-float(C)-sum(local[i][X[i]] for i in range(k))-float(interaction))<=1e-11
            char+=cexp(1j*direct)
        q=1
        for h in local:q*=max_rankone(h)
        assert abs(char)/(4**k)<=q*exp(float(2*J+H))+1e-11
        n_expansion+=1
print(f"PASS sparse influence={n_influence} mgf={n_mgf} full-list expansions={n_expansion}")
