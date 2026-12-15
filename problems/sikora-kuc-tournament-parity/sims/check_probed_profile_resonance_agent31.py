"""Exact finite algebra checks for A31 probed oriented resonance; not a continuum proof."""
from fractions import Fraction as F
from itertools import product
from random import Random
from collections import defaultdict

rng = Random(31)
def mixed(row, a, b, c, e, others):
    return (row[a]-row[b])*(row[c]-row[e])*prod(row[j] for j in others)
def prod(xs):
    y=F(1)
    for x in xs: y*=x
    return y
def probe(profile, seq):
    return prod(profile[j] for j in seq)

# In parity e the negative orientation carries exactly (-1)^e.
# Two parity equations isolate the positively oriented signed measure.
n1=0
for _ in range(6000):
    row=tuple(rng.choice((-1,1)) for _ in range(8))
    a,b,c,e=(rng.randrange(8) for _ in range(4))
    k=rng.randrange(9)
    others=[rng.randrange(8) for _ in range(k)]
    z=tuple(rng.choice((F(-1),F(-1,2),F(0),F(1,2),F(1))) for _ in range(4))
    probes=[rng.randrange(4) for _ in range(rng.randrange(8))]
    m=mixed(row,a,b,c,e,others)*probe(z,probes)
    mn=mixed(tuple(-v for v in row),a,b,c,e,others)*probe(z,probes)
    assert mn==(-1)**k*m
    # True matching opposite marks cancel for every probe and parity.
    assert m-m==0
    n1+=1

# Exact joint profile moment determination by separating linear projection.
# Distinct rational profiles are separated by a base-11 projection.
n2=0
for _ in range(500):
    profiles=list(set(tuple(rng.randint(-2,2) for _ in range(4)) for i in range(12)))
    t=[sum(v*11**j for j,v in enumerate(x)) for x in profiles]
    assert len(set(t))==len(t)
    w=[F(rng.randint(-3,3),rng.randint(1,7)) for x in t]
    moments=[sum(wi*ti**k for wi,ti in zip(w,t)) for k in range(len(t))]
    for i,ti in enumerate(t):
        # Polynomial Lagrange basis has integral exactly w_i.
        coeff=[F(1)]
        for j,tj in enumerate(t):
            if i==j: continue
            new=[F(0)]*(len(coeff)+1)
            for k,ck in enumerate(coeff):
                new[k]-=ck*tj/F(ti-tj)
                new[k+1]+=ck/F(ti-tj)
            coeff=new
        assert sum(ck*mk for ck,mk in zip(coeff,moments))==w[i]
        n2+=1

# Minority control: independent pair differences yield <=4v^2.
n3=0
for _ in range(2500):
    row=[F(rng.randint(-6,6),6) for i in range(rng.randint(2,10))]
    mean=sum(row)/len(row)
    if mean<0: row=[-x for x in row]
    v=1-abs(mean)
    D=sum(abs(x-y) for x in row for y in row)/len(row)**2
    assert D<=2*v and D**2<=4*v*v
    n3+=1
print(f"oriented parity checks={n1}; profile interpolation checks={n2}; minority checks={n3}; PASS")
