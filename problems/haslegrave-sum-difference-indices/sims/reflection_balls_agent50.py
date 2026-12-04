#!/usr/bin/env python3
"""Exact diagnostics for full-reflection-ball sum/difference trees.
The manuscript supplies all-order proofs; no finite check is a proof premise.
"""
from fractions import Fraction
from itertools import product
from math import comb, ceil, factorial
import json

def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def A(r,a,b):
    return sum(comb(r,p)*choose(a,p)*comb(b+r-p,r-p) for p in range(r+1))

def F(r,n): return A(r,n,n)
def G(r,n): return A(r,n,n-1)
def C(k,R): return sum((1<<j)*comb(k,j)*choose(R,j) for j in range(k+1))

def sufficient_N(r):
    if r==1: return 1
    H=Fraction(r*4**(r-1),comb(2*r,r))
    return ceil((H+r-1)/2)

def masses(z):
    return sum(max(v,0) for v in z),sum(max(-v,0) for v in z)

def level(v):
    side,z=v; p,q=masses(z)
    return 2*max(p,q) if side==0 else 2*max(p-1,q)+1

def parent(v):
    side,z=v
    w=list(z)
    if side==0:
        assert any(z)
        neg=next((i for i,a in enumerate(z) if a<0),None)
        if neg is not None: w[neg]+=1
        return 1,tuple(w)
    pos=next((i for i,a in enumerate(z) if a>0),None)
    if pos is not None: w[pos]-=1
    return 0,tuple(w)

def construct(r,n):
    vs=[]
    for z in product(range(-n,n+1),repeat=r):
        p,q=masses(z)
        if p<=n and q<=n: vs.append((0,z))
        if p<=n and q<=n-1: vs.append((1,z))
    vertices=set(vs); root=(0,(0,)*r)
    assert len(vertices)==F(r,n)+G(r,n)
    edges=[]
    for v in vs:
        if v==root: continue
        w=parent(v)
        assert w in vertices
        assert level(w)==level(v)-1
        assert level(v)<=2*n
        x,y=(v,w) if v[0]==0 else (w,v)
        d=tuple(b-a for a,b in zip(x[1],y[1]))
        assert d==(0,)*r or (sum(d)==1 and all(a in (0,1) for a in d))
        edges.append((v,w))
    assert len(edges)==len(vs)-1
    degree={v:0 for v in vs}
    for u,v in edges: degree[u]+=1;degree[v]+=1
    assert degree[root]==r+1 and max(degree.values())==r+1
    B=2*n+1
    def linear(z):return sum((a+n)*B**i for i,a in enumerate(z))
    sums={v:2*linear(v[1]) if v[0]==0 else 1-2*linear(v[1]) for v in vs}
    difs={v:2*linear(v[1])-v[0] for v in vs}
    assert len(set(sums.values()))==len(vs)
    assert len(set(difs.values()))==len(vs)
    sp={sums[u]+sums[v] for u,v in edges}
    dp={abs(difs[u]-difs[v]) for u,v in edges}
    assert len(sp)==r+1 and len(dp)==r
    return {'r':r,'N':n,'order':len(vs),'edges':len(edges),'sum_palette_size':len(sp),'difference_palette_size':len(dp),'capacity':C(r-1,2*n),'count_certificate':len(vs)>C(r-1,2*n)}

def main():
    recurrence_cases=0
    for r in range(1,51):
        for n in range(16):
            assert (r+1)**2*F(r+1,n)==(2*r+1)*(2*n+1)*F(r,n)+r*r*F(r-1,n)
            assert (r+1)*C(r+1,n)==(2*n+1)*C(r,n)+r*C(r-1,n)
            recurrence_cases+=2
    inequality_cases=0
    for r in range(2,81):
        K=Fraction(comb(2*r,r),r*4**(r-1))
        ns=set(range(12))|{sufficient_N(r)}
        for n in ns:
            assert F(r,n)>K*Fraction(2*n+1,2)*C(r-1,2*n)
            if n:
                assert F(r,n)+G(r,n)>K*(2*n-r+1)*C(r-1,2*n)
            inequality_cases+=1
        n=sufficient_N(r)
        assert F(r,n)+G(r,n)>C(r-1,2*n)
    constructed=[construct(r,n) for r,n in [(1,1),(2,1),(3,1),(4,1),(5,2),(6,3),(7,2)]]
    # The final illustration is deliberately below threshold: labels exist,
    # but the count is not presented as a lower-bound certificate.
    table=[]
    for r in range(1,21):
        n=1
        while F(r,n)+G(r,n)<=C(r-1,2*n):n+=1
        table.append({'r':r,'first_even_radius_parameter':n,'closed_parameter':sufficient_N(r),'order':F(r,n)+G(r,n),'capacity':C(r-1,2*n)})
    print(json.dumps({'status':'PASS','recurrence_cases':recurrence_cases,'comparison_cases':inequality_cases,'explicit_constructions':constructed,'exact_count_table':table},indent=2))

if __name__=='__main__':main()
