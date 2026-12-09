"""Exact diagnostics for arbitrary-p maximal subfrontier and cycle compression."""
from collections import Counter
from math import comb
from random import Random
from pareto_max_three_leaf_agent24 import poly, dominates, add as pa, mul as pm, neg as pn, U

def add(*ps):
    z=Counter()
    for p in ps:z.update(p)
    return {k:v for k,v in z.items() if v}
def neg(p):return {k:-v for k,v in p.items()}
def mul(a,b):
    z=Counter()
    for (i,j),v in a.items():
        for (k,l),w in b.items():z[i+k,j+l]+=v*w
    return {k:v for k,v in z.items() if v}
def power(p,k):
    z={(0,0):1}
    for _ in range(k):z=mul(z,p)
    return z
P={(0,0):1,(0,1):1}
def T(b):return add(mul(P,{(i,0):1 for i in range(b+1)}),{(b,1):-1})
def E(b):return T(b) if b else P

def reduced(bs):
    k=len(bs);v={}
    for i,b in enumerate(bs):
        a=bs[i-1];d=bs[(i+1)%k]
        if b:
            v=add(v,mul(power(P,4),{(m,0):b-m+1 for m in range(1,b+1)}),mul(power(P,2),{(b,2):-1}))
        v=add(v,mul({(1,1):1},mul(P,mul(E(a),E(b)))))
        if a==b==0:v=add(v,mul(P,{(1,3):-1}))
        if b==0:v=add(v,mul({(2,2):1},mul(T(a),T(d))))
    return v
D=[[1],[1,2,2],[0,2,5,2,2],[0,0,5,4,6],[0,0,4,4,8]]
W=[[0],[0],[0,0,1,2,1],[0,0,1,4,3],[0,0,1,4,4]]
N=[[0],[0],[0,0,0,0,1,1],[0,0,0,0,2,3],[0,0,0,0,2,4]]
F=[[0],[0,0,0,0,-1],[0,0,0,0,-3,-1],[0,0,0,0,-4,-3],[0,0,0,0,-4,-4]]
C=[[0],[0],[0,0,0,0,0,0,-1],[0,0,0,0,0,0,-3],[0,0,0,0,0,0,-4]]
def g(b):return [0]+list(range(b,0,-1))
def stats(bs):
    k=len(bs);t=sum(b>0 for b in bs);G=pa(g(sum(bs)),*(pn(g(b)) for b in bs))
    L=[U(b-1) if b else [0] for b in bs]
    N=pa(*([L[i] for i in range(k) for j in (i-1,(i+1)%k) if bs[j]>0] or [[0]]))
    E=pa(*(pm(L[i],L[(i+1)%k]) for i in range(k)))
    C=pa(*([pm(L[i-1],L[(i+1)%k]) for i,b in enumerate(bs) if not b] or [[0]]))
    return G,[t-1],N,E,C

def certificate(bs):
    k=len(bs)
    if sum(b>0 for b in bs)<2:return
    d=add(reduced((sum(bs),)+(0,)*(k-1)),neg(reduced(bs)))
    for j in range(5):
        q=pa(*(pm(a,b) for a,b in zip((D[j],W[j],N[j],F[j],C[j]),stats(bs))))
        assert min(q)>=0,(bs,j,q)
        n=max(len(q),1+max((i+u for i,u in d),default=0))
        assert all((q[i] if i<len(q) else 0)==sum(d.get((i-u,u),0) for u in range(j+1)) for i in range(n)),(bs,j)

def threshold_test(p,h):
    H=h-2
    return comb(H,p)>sum(comb(p,z)*(comb(H,p-z+1)+2*comb(H,p-z)) for z in range(2,p+1))+(p-1)*h

def roots(bs):
    r=[];t=0
    for b in bs:r.append(t);t+=b+1
    return t,r

if __name__=='__main__':
    from itertools import product
    for p in range(3,31):assert threshold_test(p,16*p**3)
    for p,h in zip(range(3,8),(18,36,67,112,176)):assert threshold_test(p,h)
    print('binomial thresholds PASS',flush=True)
    ct=0
    for k in range(4,9):
        for bs in product(range(4),repeat=k):
            if bs[0]!=max(bs) or sum(bs)>10 or sum(b>0 for b in bs)<2:continue
            certificate(bs);ct+=1
    rng=Random(471)
    for _ in range(3000):
        k=rng.randrange(4,17);bs=tuple(rng.randrange(0,14) for _ in range(k))
        certificate(bs);ct+=1
    print('symbolic formula and coefficient certificate',ct,'PASS',flush=True)
    for _ in range(240):
        k=rng.randrange(4,8);bs=tuple(rng.randrange(0,5) for _ in range(k));c,rs=roots(bs);l=rng.randrange(1,5)
        g={r:[l] for r in rs};f={i:[l] for i in range(k)}
        assert dominates(poly(c,f),poly(c,g))
    print('equal singleton direct mask comparisons 240 PASS',flush=True)
    hard_checked=0
    for _ in range(240):
        k=rng.randrange(2,7);bs=tuple(rng.randrange(0,5) for _ in range(k));c,rs=roots(bs)
        if c<3 or sum(b>0 for b in bs)<2:continue
        ls=[[rng.randrange(1,5) for _ in range(rng.randrange(2,5))] for _ in rs]
        g=dict(zip(rs,ls));f=dict(enumerate(ls))
        assert dominates(poly(c,f),poly(c,g));hard_checked+=1
    print('hard root compression',hard_checked,'sampled PASS',flush=True)
