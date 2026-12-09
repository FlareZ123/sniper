#!/usr/bin/env python3
"""Exact rational certificates for the weighted local ordering theorems.
No external libraries. Finite tests are diagnostics, not the proof.
"""
from fractions import Fraction as F
from itertools import combinations
from math import prod, factorial
from functools import lru_cache
import random

P=F(632121,10**6)
e_upper=sum(F(1,factorial(i)) for i in range(11))+F(12,11*factorial(11))
assert e_upper < 1/(1-P)
C=F(543,1000); D=F(797387,10**6)
q=[F(1),F(3,4),F(19,27),F(175,256)]
# At the rational interior tangent point, log product F has a globally
# supporting tangent on the feasible capped simplex. Its lower exponential
# bound is F(v)*(1 - .5*sum_i |d_i log F(v)|).
v=[F(341354,10**6),F(277977,10**6),F(277977,10**6)]
assert sum(v)<1 and all(0<=a<=F(1,2) for a in v)
terms=[((0,),2),((0,1),1),((0,2),1),((1,2),3),((0,1,2),5)]
f=F(1);g=[F(0)]*3
for S,k in terms:
    mass=sum(v[i] for i in S); A=prod(1-v[i] for i in S); z=1-mass*A
    f*=z**k
    for i in S:g[i]+=k*A*(mass/(1-v[i])-1)/z
err=sum(abs(x) for x in g)/2
assert 0<=err<1
assert f*(1-err)>D**18
# All other color-neighbor count patterns, using uniform q_h constants.
from math import lcm
for d in range(4):
    for k in range(d+1):
        if d==3 and k in (1,2):continue
        L=lcm(3*(d-k+1),3*(k+1))
        z=prod(q[i]**(L//(3*(d-k+1))) for i in range(k,d+1))*prod(q[i]**(L//(3*(k+1))) for i in range(d-k,d+1))
        assert z>D**L
assert C*C>P**3 and D*D>P
# Odd-order residual after combining existing deficit<=5 certificate and
# triangle-free all-order theorem. W>=C^t D^s, n=3t+s.
assert C**3>P**4
assert C**3*D**2>P**5 # base n=11 with three triangles is more than needed
# For t>=3 odd n, compare squared bound: C^(2t) D^(2s) > P^(n-1).
assert C**6>P**8 and D**2>P
# If t>=3, t=3,s=0 base (n=9); each triangle adds C^2/P^3>1.
assert C**6>P**8
for t in (1,2):
    fail=[]
    for n in range(13,201,2):
        s=n-3*t
        if C**t*D**s <= P**((n-1)//2):fail.append(n)
    print('odd residual t=',t,'n=',fail)
assert C*D**54>P**28 # n=57, t=1
assert C**2*D**27>P**16 # n=33, t=2
assert F(634,1000)>P and F(638,1000)>P
print('singleton tangent, all simpler color patterns and mixed-core constants PASS')

# Exact minimal weighted star covers by vertex-mask recursion.
def weight(mat, ids=None):
    n=len(mat); y=[1-sum(row) for row in mat]
    if ids is None:ids=list(range(n))
    # Restriction: edges to deleted rows become private.
    y=[1-sum(mat[i][j] for j in ids) for i in range(n)]
    @lru_cache(None)
    def go(mask):
        if not mask:return F(1)
        i=(mask&-mask).bit_length()-1
        rest=mask^(1<<i);ans=y[i]*go(rest)
        vs=[j for j in ids if rest>>j&1]
        for j in vs:
            if mat[i][j]:ans+=mat[i][j]*go(rest^(1<<j))
        # Larger stars centered at i or any j with i a leaf.
        for k in range(2,len(vs)+1):
            for S in combinations(vs,k):
                c=prod(mat[i][j] for j in S)
                if c:ans+=c*go(rest^sum(1<<j for j in S))
        for j in vs:
            if not mat[i][j]:continue
            others=[k for k in vs if k!=j and mat[j][k]]
            for m in range(1,len(others)+1):
                for S in combinations(others,m):
                    ans+=mat[i][j]*prod(mat[j][k] for k in S)*go(rest^(1<<j)^sum(1<<k for k in S))
        return ans
    return go(sum(1<<i for i in ids))

def charge_product(z,graph):
    @lru_cache(None)
    def mn(S):
        if not S:return F(1)
        i=S[0];rest=S[1:];b=mn(rest)
        for j in rest:
            if graph[i][j]:b=min(b,(1-z[i]*z[j])*mn(tuple(k for k in rest if k!=j)))
        return b
    return prod(1-a for a in z)/mn(tuple(range(len(z))))

def pair_factor(mat,u,v):
    x=mat[u][v];old=[i for i in range(len(mat)) if i not in (u,v)]
    S=[i for i in old if mat[u][i]];T=[i for i in old if mat[v][i]]
    if set(S)&set(T):return None
    def info(w,U):
        z=[mat[w][i] for i in U]
        conflict=[[i!=j and any(k not in (i,j) and mat[i][k] and mat[j][k] for k in old) for j in U] for i in U]
        return sum(z),charge_product(z,conflict)
    a,pa=info(u,S);b,pb=info(v,T)
    qa=1-a*pa;qb=1-b*pb
    return qa*qb+x*pa*pb*(a+b-1+x)

rng=random.Random(510512)
checked=conflicts=0
for _ in range(2500):
    n=rng.randrange(3,8); mat=[[F(0) for _ in range(n)] for _ in range(n)]
    u,v=n-2,n-1
    # Force matched edge; disjoint old-neighbor sets by construction.
    mat[u][v]=mat[v][u]=F(rng.randrange(1,7),12)
    edges=list(combinations(range(n),2));rng.shuffle(edges)
    for i,j in edges:
        if (i,j)==(u,v) or rng.random()<.35:continue
        if j==v and mat[i][u] or j==u and mat[i][v]:continue
        cap=min(F(1,2),1-sum(mat[i]),1-sum(mat[j]))
        m=int(cap*12)
        if m>0:
            a=F(rng.randrange(m+1),12);mat[i][j]=mat[j][i]=a
    fac=pair_factor(mat,u,v)
    if fac is None:continue
    old=weight(mat,list(range(n-2)));new=weight(mat)
    assert new>=fac*old, (mat,new,fac,old)
    checked+=1
    for w in (u,v):
        S=[i for i in range(n-2) if mat[w][i]]
        if any(any(k not in (i,j) and mat[i][k] and mat[j][k] for k in range(n-2)) for i,j in combinations(S,2)):conflicts+=1
print('weighted pair inequality: exact star-cover diagnostics',checked,'instances,',conflicts,'within-side conflict sets PASS')
