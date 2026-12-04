#!/usr/bin/env python3
"""Exact all-weight two-side water-filling transport and actual missing-row ranks."""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random
from importlib.machinery import SourceFileLoader
from pathlib import Path
M=SourceFileLoader('modular_join',str(Path(__file__).with_name('check-modular-join-agent30.py'))).load_module()
put,get,total,div,local,make_edges,verify_rank=M.put,M.get,M.total,M.div,M.local,M.make_edges,M.verify_rank


def waterfill(P,B,w):
    U=sum(total(w,C) for C,a,kind in P);V=sum(total(w,C) for C,a,kind in B)
    A={a:total(w,C)/w[a] for C,a,kind in P};R={r:U/V*total(w,C)/w[r] for C,r,kind in B}
    y={};last=Q(0)
    while A and R:
        WA=total(w,A);WR=total(w,R)
        t,side,i=min([(A[a]/WR,0,a) for a in A]+[(R[r]/WA,1,r) for r in R])
        assert t>=last and t>=1/V;last=t
        if side==0:
            for r in R:put(y,i,r,t);R[r]-=w[i]*t
            del A[i]
        else:
            for a in A:put(y,a,i,t);A[a]-=w[i]*t
            del R[i]
    assert all(x==0 for x in A.values()) and all(x==0 for x in R.values())
    return y,U,V


def construct(P,B,b,w):
    X=[i for C,a,kind in P for i in C];Y=[i for C,a,kind in B for i in C]
    y,U,V=waterfill(P,B,w);D=-U/V;W=U+V+w[b]
    assert all(get(y,a,r)>=1/V>(1-D)/W for _,a,_ in P for _,r,_ in B)
    for C,a,kind in P:
        r=B[0][1];y.update(local(C,a,kind,w,get(y,a,r)))
    for C,r,kind in B:
        a=P[0][1];alpha=get(y,r,a)/D
        for (i,j),z in local(C,r,kind,w,alpha).items():put(y,i,j,D*z)
    Vtx=X+Y;dv={i:div(y,w,i,Vtx) for i in Vtx};assert all(dv[i]==1 for i in X);assert all(dv[i]==D for i in Y)
    v={}
    for i,j in combinations(Vtx,2):put(v,i,j,W/w[b]*(get(y,i,j)-(dv[i]-dv[j])/W))
    for i in Y:put(v,i,b,(1-D)/w[b])
    F={tuple(sorted(e)) for e in product(X+[b],Y)}
    for C,a,kind in P+B:F.update(make_edges(C,kind))
    assert set(v)==F;assert all(div(v,w,i,Vtx+[b])==1 for i in Vtx);assert div(v,w,b,Vtx+[b])<0
    return Vtx+[b],F,v


def main():
    rng=Random(301206);count=0
    for case in range(240):
        nextid=0
        def comp(n):
            nonlocal nextid
            C=list(range(nextid,nextid+n));nextid+=n;return C,C[0],'path' if n>=4 and rng.randrange(2) else 'clique'
        P=[comp(rng.randrange(1,6)) for _ in range(rng.randrange(1,5))]
        B=[comp(rng.randrange(1,6)) for _ in range(rng.randrange(2,5))]
        b=nextid;w={i:Q(1 if case%3==0 else rng.randrange(1,40)) for i in range(nextid+1)}
        if case%5==0:w[b]=Q(1,1000)
        V,F,v=construct(P,B,b,w);verify_rank(V,F,v,w,b);count+=1
    print('PASS',count,'all-weight water-fill constructions and full modular rank')
if __name__=='__main__':main()
