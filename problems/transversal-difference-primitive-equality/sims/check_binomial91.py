#!/usr/bin/env python3
"""Exact diagnostics for weighted-binomial cross-support theorem. No external deps."""
from itertools import product, combinations
from math import comb, prod
from random import Random

RNG = Random(910812)

def coeffs_1d(vals, p):
    out = []
    while vals:
        out.append(vals[0] % p)
        vals = [(b-a) % p for a,b in zip(vals, vals[1:])]
    return out

def valuation(u, p):
    k = 1
    while u % p == 0:
        u //= p
        k *= p
    return k

def carry_degree_checks():
    count=0
    for p,b in [(2,1),(2,2),(2,3),(2,4),(2,5),(2,6),(3,1),(3,2),(3,3),(3,4),(5,1),(5,2),(5,3),(7,1),(7,2),(11,1),(11,2)]:
        q=p**b
        for u in range(1,q):
            c=coeffs_1d([int(x+u>=q) for x in range(q)],p)
            k=valuation(u,p)
            d=max(j for j,a in enumerate(c) if a)
            assert d==q-k,(p,q,u,d,q-k)
            assert c[d] == (u//k)%p,(p,q,u,c[d])
            count+=1
    return count

def grid(qs): return list(product(*(range(q) for q in qs)))

def rank(mat,p):
    rows=[list(r) for r in mat]
    if not rows:return 0
    n=len(rows[0]); k=0
    for j in range(n):
        i=next((i for i in range(k,len(rows)) if rows[i][j]%p),None)
        if i is None:continue
        rows[k],rows[i]=rows[i],rows[k]
        v=pow(rows[k][j]%p,-1,p)
        rows[k]=[a*v%p for a in rows[k]]
        for i in range(k+1,len(rows)):
            a=rows[i][j]%p
            if a: rows[i]=[(x-a*y)%p for x,y in zip(rows[i],rows[k])]
        k+=1
        if k==len(rows):break
    return k

def prepare(p,qs,ws):
    X=grid(qs); L=[q-q//p for q in qs]; d=[w*l for w,l in zip(ws,L)]
    E=X
    B={a:[prod(comb(xi,ai)%p if ai<=xi else 0 for xi,ai in zip(x,a))%p for x in X] for a in E}
    bases=[[a for a in E if sum(w*v for w,v in zip(ws,a))<=di] for di in d]
    return X,B,bases,L

def make(p,qs,ws,prep,zero=False):
    X,B,bases,L=prep; r=len(qs)
    cs=[{a:(0 if zero else RNG.randrange(p)) for a in base} for base in bases]
    return {x:tuple(sum(c[a]*B[a][j] for a in c)%p for c in cs) for j,x in enumerate(X)}

def coeff_at(vals, a, qs,p):
    # Tensor Newton coefficient via forward differences at zero.
    return sum(((-1)**sum(ai-xi for ai,xi in zip(a,x)))*prod(comb(ai,xi) for ai,xi in zip(a,x))*vals[x] for x in product(*(range(ai+1) for ai in a)))%p

def cross(p,qs,ws,f,g,verify_rank=True):
    X=grid(qs);r=len(qs);L=[q-q//p for q in qs];d=[w*l for w,l in zip(ws,L)]
    subsets=[J for t in range(r+1) for J in combinations(range(r),t)]
    M=prod(2*q-1 for q in qs)
    counts=0; rk=0; blocks={}; dirs={}
    for u in X:
        A={x:tuple((f[tuple((a+b)%q for a,b,q in zip(x,u,qs))][i]-g[x][i]-int(x[i]+u[i]>=qs[i]))%p for i in range(r)) for x in X}
        m=len(set(A.values()));counts+=m;dirs[u]=m
        if not verify_rank:continue
        low=tuple(a%(q//p) for a,q in zip(u,qs));W={i for i,a in enumerate(low) if not a}
        js=[L[i] if i in W else qs[i]-valuation(u[i],p) for i in range(r)]
        # Raw carry coefficient nonzero on outside coordinates; row normalization
        # does not change rank. For W, the leading term depends on high digit.
        groups={}
        for J in subsets:
            groups.setdefault(sum(ws[i]*js[i] for i in J),[]).append(J)
        ru=0
        for D,G in groups.items():
            mat=[]
            for J in G:
                vals={x:prod(A[x][i] for i in J)%p for x in X}
                mat.append([coeff_at(vals,tuple(js[i] if i in K else 0 for i in range(r)),qs,p) for K in G])
            v=rank(mat,p);ru+=v
            blocks[low,D]=blocks.get((low,D),0)+v
        assert m>=ru,(p,qs,ws,u,m,ru)
        rk+=ru
    if verify_rank:
        for low in product(*(range(q//p) for q in qs)):
            W={i for i,a in enumerate(low) if not a}
            js=[L[i] if i in W else qs[i]-valuation(low[i],p) for i in range(r)]
            lo={}
            for J in subsets:
                D=sum(ws[i]*js[i] for i in J);k=len(set(J)&W)
                lo[D]=lo.get(D,0)+(p-1)**k*p**(r-k)
            for D,z in lo.items():assert blocks[low,D]>=z,(p,qs,ws,low,D,blocks[low,D],z)
        assert counts>=rk>=M
    assert counts>=M
    return counts,dirs

def literal_cross(p,qs,f,g):
    X=grid(qs);mods=[p*q for q in qs]
    F=[tuple(xi+qi*v for xi,qi,v in zip(x,qs,f[x])) for x in X]
    G=[tuple(xi+qi*v for xi,qi,v in zip(x,qs,g[x])) for x in X]
    return len({tuple((a-b)%m for a,b,m in zip(x,y,mods)) for x in F for y in G})

if __name__=='__main__':
    c=carry_degree_checks();tested=0;eq=0;diag=0
    for p,qs,ws,reps in [(2,(2,2),(1,1),30),(2,(4,2),(1,1),40),(2,(4,4),(1,3),30),(2,(8,2),(1,2),20),(3,(3,3),(1,1),100),(3,(3,3),(1,3),50),(3,(9,3),(1,3),20),(3,(3,3,3),(1,1,1),15),(5,(5,5),(1,1),20)]:
        prep=prepare(p,qs,ws)
        for k in range(reps):
            f=make(p,qs,ws,prep,zero=(k==0));g=f if k%4==0 else make(p,qs,ws,prep)
            z,dirs=cross(p,qs,ws,f,g)
            assert z==literal_cross(p,qs,f,g)
            if f is g:
                assert all(v>=2**sum(ui!=0 for ui in u) for u,v in dirs.items());diag+=1
            if z==prod(2*q-1 for q in qs):
                assert 1 in dirs.values();eq+=1
            tested+=1
    print(f'PASS carry coefficients {c}; cross rank/literal {tested}; diagonal fibre checks {diag}; equality singleton {eq}')
