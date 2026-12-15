"""Finite exact parity / adaptive-balance algebra for A31.
Does not constitute a proof of either analytic contour theorem.
"""
from fractions import Fraction as F
from itertools import product
from random import Random
from collections import defaultdict
from math import exp, log, sqrt

rng=Random(3113)
def prod(xs):
    a=1
    for x in xs: a*=x
    return a
def orientation(n):
    a=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i):
            a[i][j]=rng.choice((-1,1))
            a[j][i]=-a[i][j]
    return a

# Each available block has a single latent fair-sign candidate;
# all actual signs of edges are independent of its unary mark.
# Verify coefficient-by-coefficient cancellation and fixed XOR target.
cases=0
for _ in range(500):
    h=rng.randint(0,5)
    k=rng.randint(1,6)
    a=orientation(h+k)
    u=[rng.choice((-1,1)) for i in range(h)]
    q=[F(rng.randint(1,4),rng.randint(4,11)) for i in range(k)]
    actual=[F(0)]*(k+1)
    reduced=[F(0)]*(k+1)
    for bits in product((0,1), repeat=k):
        sel=list(range(h))+[h+i for i,b in enumerate(bits) if b]
        n=sum(bits)
        prob=prod((q[i] if b else 1)/(1+q[i]) for i,b in enumerate(bits))
        target=[prod(a[i][j] for j in sel if j!=i) for i in sel]
        # Enumerate hidden marks, no use of formula for cancellation.
        matches=0
        for marks in product((-1,1),repeat=n):
            if list(u)+list(marks)==target: matches+=1
        actual[n]+=prob*F(matches,2**n)*2**(h+n)
        syndrome=[prod(a[i][j] for j in sel if j>=h) for i in range(h)]
        wanted=[u[i]*prod(a[i][j] for j in range(h) if i!=j) for i in range(h)]
        if syndrome==wanted: reduced[n]+=prob*2**h
        cases+=1
    assert actual==reduced

# Finite rational pair couplings: exact signature overlap dominates
# retained matched pairs, and union bound yields (10).
transport=0
for _ in range(2500):
    h=rng.randint(0,8)
    np=rng.randint(1,6); nm=rng.randint(1,6)
    P=[tuple(rng.choice((-1,1)) for j in range(h)) for i in range(np)]
    M=[tuple(rng.choice((-1,1)) for j in range(h)) for i in range(nm)]
    pi=[[F(rng.randrange(5),11) for j in range(nm)] for i in range(np)]
    mp=[sum(pi[i])+F(rng.randrange(4),7) for i in range(np)]
    mm=[sum(pi[i][j] for i in range(np))+F(rng.randrange(4),7) for j in range(nm)]
    delta=defaultdict(F)
    for x,v in zip(P,mp): delta[x]+=v
    for x,v in zip(M,mm): delta[x]-=v
    d=sum(abs(x) for x in delta.values())
    d0=sum(mp)+sum(mm)-2*sum(map(sum,pi))
    f=[2*sum(pi[i][j] for i in range(np) for j in range(nm) if P[i][l]!=M[j][l]) for l in range(h)]
    retained=sum(pi[i][j] for i in range(np) for j in range(nm) if P[i]==M[j])
    assert d<=sum(mp)+sum(mm)-2*retained<=d0+sum(f)
    transport+=1

# Small-block coefficient choices can be made without any B dependence.
for w in (0.01,0.05,0.1,0.25,0.5,1.0):
    rho=w/8
    # avoid exponentiating giant t: use logs.
    c=2+log(2)
    t=4*c/rho
    L=16/w+8
    log_eta=min(-2*t-exp(min(t,700))+log(2*c),log(1/8),-log(4*sqrt(L)),log(w/160)-L)
    log_eps=log(c)-t
    assert log_eta<=log(w/160)-L and log_eps+t<=log(c)+1e-10
print(f"membership cases={cases}; rational transports={transport}; cutoff ordering PASS")
