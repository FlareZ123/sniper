#!/usr/bin/env python3
"""Exact diagnostics for the tree cut formula and universal identification constructions.
Run Python 3; no dependencies. Counts and graph construction independent of the proof.
"""
from collections import Counter
from itertools import product
from math import gcd, prod
import random


def parts(a, cap=None):
    if a == 0:
        yield ()
    else:
        for k in range(min(a, a if cap is None else cap), 0, -1):
            for tail in parts(a-k, k):
                yield (k,) + tail


def groups(factors):
    for pp in product(*(list(parts(a)) for p,a in factors)):
        yield tuple(p**e for (p,a),v in zip(factors,pp) for e in v)


def torsion(g, d):
    return prod(gcd(x,d) for x in g)


def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]


def order_hist(g, ds=None):
    h=prod(g)
    if ds is None: ds=divisors(h)
    hist={}
    for d in ds:
        hist[d]=torsion(g,d)-sum(v for e,v in hist.items() if d%e==0)
        assert hist[d]>=0
    return hist


def cut_data(edges):
    n=len(edges)+1
    adj=[[] for _ in range(n)]
    for u,v in edges: adj[u].append(v); adj[v].append(u)
    par=[-2]*n; par[0]=-1; order=[0]; sign=[0]*n; sign[0]=1
    for u in order:
        for v in adj[u]:
            if v!=par[u]:
                assert par[v]==-2
                par[v]=u; sign[v]=-sign[u]; order.append(v)
    assert len(order)==n
    w=sign[:]
    for u in reversed(order[1:]): w[par[u]]+=w[u]
    return w[0],w[1:],sign


def formula(edges,g,ds=None):
    n=len(edges)+1; h=prod(g); D,w,_=cut_data(edges)
    hist=order_hist(g,ds)
    return (-1)**(n-1)*sum(a*(1-h)**sum(x%d==0 for x in w)
                             for d,a in hist.items() if D%d==0)


def inclusion(edges,g):
    n=len(edges)+1; h=prod(g); _,_,s=cut_data(edges); total=0
    for mask in range(1<<len(edges)):
        p=list(range(n)); k=n
        def find(x):
            while p[x]!=x:x=p[x]
            return x
        for i,(u,v) in enumerate(edges):
            if mask>>i&1:p[find(u)]=find(v); k-=1
        C=Counter()
        for i in range(n):C[find(i)]+=s[i]
        d=0
        for a in C.values():d=gcd(d,a)
        total+=(-1)**mask.bit_count()*h**(k-1)*torsion(g,d)
    return total


def literal(edges,g):
    n=len(edges)+1; A=list(product(*(range(x) for x in g))); result=0
    for f in product(A,repeat=n-1):
        w=[[0]*len(g) for _ in range(n)]
        for (u,v),a in zip(edges,f):
            for j,x in enumerate(a):
                w[u][j]=(w[u][j]+x)%g[j]; w[v][j]=(w[v][j]+x)%g[j]
        result+=all(w[u]!=w[v] for u,v in edges)
    return result


def unbalanced(factors):
    bs=[(p,a//2) for p,a in factors if a>=2]
    b=max(k for p,k in bs); R=prod(p**k for p,k in bs)
    markers=[prod(p**min(i,k) for p,k in bs) for i in range(1,b)]
    r=R-1-sum(markers)
    assert r>=1 and gcd(r,R)==1
    markers.append(r)
    E=[]; v=1
    for m in markers:
        u=v; E.append((0,u)); v+=1
        for _ in range(m+1):E.append((u,v)); v+=1
    assert v==R+2*b
    D,w,_=cut_data(E); assert D==R
    return E


def balanced(factors):
    bs=[(p,a//2) for p,a in factors if a>=2]
    Q=sorted(p**i for p,b in bs for i in range(1,b+1)); M={q:len(Q)-i for i,q in enumerate(Q)}
    marks=[]
    for p,b in bs:
        for i in range(1,b+1):
            q=p**i; f=M[q]-M.get(q*p,0)
            assert f>0; marks += [q]*f
    marks.sort(); L=len(marks); J=marks[-1]
    E=[(i,i+1) for i in range(2*L-1)]; v=2*L; prev=0
    for i,d in enumerate(marks):
        for u,ell in ((2*i,1+d-prev),(2*i+1,1 if i<L-1 else 1+J)):
            for _ in range(ell):E.append((u,v)); v+=1
        prev=d
    assert v==2*J+4*L
    D,w,_=cut_data(E); assert D==0
    m={q:sum(x%q==0 for x in w) for q in Q}
    assert len(set(m.values()))==len(Q) and min(m.values())>=1
    assert all(m[q]==2*M[q]-(J%q==0) for q in Q)
    return E


def balanced_prime_power(p,a):
    A=unbalanced([(p,a)]); n=len(A)+1; q=p**(a//2)
    # Attach a leaf of the second star to root 0.  Center n+1, all other leaves n+2..n+q+1.
    E=A+[(0,n),(n,n+1)]+[(n+1,n+2+i) for i in range(q)]
    D,w,_=cut_data(E); assert D==0
    assert len(E)+1==2*q+2*(a//2)+2
    for i in range(1,a+1): assert sum(x%p**i==0 for x in w)==max(0,a//2+1-i)
    return E


def divs_from_factors(fs):
    return sorted(prod(p**e for (p,a),e in zip(fs,exps)) for exps in product(*(range(a+1) for p,a in fs)))


def verify_identification(fs,E):
    ds=divs_from_factors(fs)
    h=prod(p**a for p,a in fs)
    D,w,_=cut_data(E)
    exps={d:sum(x%d==0 for x in w) for d in ds if D%d==0}
    powers={m:(1-h)**m for m in set(exps.values())}
    vals=set()
    for g in groups(fs):
        a=order_hist(g,ds)
        v=sum(a[d]*powers[m] for d,m in exps.items())
        assert v not in vals,(fs,g)
        vals.add(v)
    return len(vals)


def main():
    rng=random.Random(408515)
    gs=[(2,),(3,),(4,),(2,2),(5,),(6,),(2,3),(8,),(4,2),(2,2,2),(9,),(3,3),(12,),(2,6)]
    ni=nl=0
    for n in range(2,12):
        for trial in range(30):
            E=[(rng.randrange(v),v) for v in range(1,n)]
            for g in gs:
                x=formula(E,g); assert x==inclusion(E,g),(E,g)
                ni+=1
                if n<=5 and prod(g)<=6 and trial<6:
                    assert x==literal(E,g); nl+=1
    cases=0; types=0
    # Prime-power exact constructions, including high ranks, and mixed-primary sizes.
    for p,amax in [(2,16),(3,12),(5,8),(7,6),(11,4)]:
        for a in range(2,amax+1):
            fs=[(p,a)]
            for E in (unbalanced(fs),balanced(fs),balanced_prime_power(p,a)):
                types+=verify_identification(fs,E); cases+=1
    for a,b,c in product(range(1,7),range(1,5),range(1,4)):
        fs=[(2,a),(3,b),(5,c)]
        if max(a,b,c)<2:continue
        for E in (unbalanced(fs),balanced(fs)):
            types+=verify_identification(fs,E); cases+=1
    print(f'PASS {ni} formula/IE comparisons; {nl} literal counts; {cases} universal trees; {types} group-type counts')

if __name__=='__main__':main()
