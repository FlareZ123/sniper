#!/usr/bin/env python3
"""Finite illustrations of the support-preserving shifted wheel lift."""
from itertools import product
import random


def rank(cols,q):
    p={}
    for c in cols:
        x=list(c)
        for j in sorted(p,reverse=True):
            if x[j]:
                b=x[j]; x=[(u-b*v)%q for u,v in zip(x,p[j])]
        if any(x):
            j=max(i for i,u in enumerate(x) if u)
            b=pow(x[j],-1,q); p[j]=tuple(b*u%q for u in x)
    return len(p)


def norm(c,q):
    b=next(u for u in c if u)
    return tuple(u*pow(b,-1,q)%q for u in c)


def wt(x): return sum(t!=0 for t in x)


def lift(cols,q):
    n=len(cols); r=len(cols[0]); d=r+3*n
    assert n>=2 and len({norm(c,q) for c in cols})==n
    C=[c+(0,)*(3*n) for c in cols]
    U=[]; V=[]; W=[]; shifts=[0]*r
    for i,c in enumerate(cols):
        u=[0]*d; v=[0]*d; w=[0]*d
        u[r+3*i]=1; v[r+3*i+1]=1; w[r+3*i+2]=1
        if wt(c)>=3:
            j=next(j for j,a in enumerate(c) if a)
            u[j]=v[j]=-c[j]%q; shifts[j]+=1
        U.append(tuple(u)); V.append(tuple(v)); W.append(tuple(w))
    add=lambda a,b: tuple((x+y)%q for x,y in zip(a,b))
    sub=lambda a,b: tuple((x-y)%q for x,y in zip(a,b))
    out=[]
    for i,c in enumerate(C):
        u,v,w=U[i],V[i],W[i]
        out.extend([u,v,w,sub(u,v),sub(v,w),sub(w,U[(i+1)%n]),c,add(c,u),add(c,v)])
    assert len(out)==9*n and all(any(c) for c in out)
    assert len({norm(c,q) for c in out})==len(out)
    assert max(map(wt,out))<=max(3,max(map(wt,cols)))
    oldrows=list(zip(*cols)); newrows=list(zip(*out))
    assert all(wt(newrows[j])==3*wt(oldrows[j])+2*shifts[j] for j in range(r))
    assert all(wt(row) in (3,4) for row in newrows[r:])
    assert rank(out,q)==rank(cols,q)+3*n
    return out


def bottleneck(cols,q):
    r=len(cols[0]); rr=rank(cols,q); n=len(cols)
    # Row-space words computed by literal linear functionals, all field labels.
    words=set()
    for x in product(range(q),repeat=r):
        words.add(tuple(sum(a*b for a,b in zip(x,c))%q for c in cols))
    p=[]
    for w in sorted(words,key=wt):
        if rank(p+[w],q)>len(p):
            p.append(w)
            if len(p)==rr: return wt(w)
    assert not rr
    return 0


def main():
    count=0
    for q in (2,3,5,7):
        for a,x,y in product(range(q),repeat=3):
            assert wt((a,x,(a+x)%q,y,(a+y)%q,(x-y)%q))>=3*(a!=0)
            if x==y==0: assert wt((a,x,(a+x)%q,y,(a+y)%q,(x-y)%q))==3*(a!=0)
            count+=1
    print('PASS general-field local support:',count,'triples')
    exact=0; partitions=0
    rng=random.Random(310252)
    for q,C in [(2,[(1,0),(0,1)]),(2,[(1,0),(0,1),(1,1)]),
                (2,[(1,1,1),(1,0,1)]),(2,[(1,1,1),(0,1,1),(1,0,1)]),
                (3,[(1,0),(0,1)]),(3,[(1,2,1),(1,0,2)])]:
        D=lift(C,q)
        L=bottleneck(C,q); K=bottleneck(D,q)
        assert 3*L<=K<=max(3*L,4)
        if L>=2: assert K==3*L
        R=rank(D,q)
        for _ in range(500):
            b=rng.randrange(1,(1<<len(D))-1)
            X=[c for i,c in enumerate(D) if b>>i&1]
            Y=[c for i,c in enumerate(D) if not b>>i&1]
            assert rank(X,q)+rank(Y,q)-R>=min(2,len(X),len(Y)); partitions+=1
        exact+=1
    print('PASS shifted wheel:',exact,'literal code spaces;',partitions,'random rank partitions')
    from check_hardness31 import torus_edges
    cnt=0
    for q in (2,3,5):
        for s in (1,2,3):
            if q==5 and s==3: continue
            n,E=torus_edges(s*s)
            for x in product(range(q),repeat=n):
                m=max(x.count(a) for a in range(q))
                cross=sum(x[u]!=x[v] for u,v in E)
                assert 8*cross>=3*(n-m) and 3*cross>=n-m
                cnt+=1
    print('PASS multicolour plurality:',cnt,'assignments on small tori')

if __name__=='__main__': main()
