#!/usr/bin/env python3
"""Exact replay of the transport-forest root-gauge construction."""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random
from importlib.machinery import SourceFileLoader
from pathlib import Path
M=SourceFileLoader('modular_join',str(Path(__file__).with_name('check-modular-join-agent30.py'))).load_module()
put,get,total,div,local,make_edges,verify_rank=M.put,M.get,M.total,M.div,M.local,M.make_edges,M.verify_rank


def construct(P,B,b,w,mode):
    X=[i for C,a,kind in P for i in C];Y=[i for C,a,kind in B for i in C]
    UP,UB=total(w,X),total(w,Y);D=-UP/UB;y={}
    if mode=='forest':
        rows=[total(w,C) for C,a,kind in P];cols=[-D*total(w,C) for C,a,kind in B]
        i=j=0
        while i<len(P) and j<len(B):
            flow=min(rows[i],cols[j]);a=P[i][1];r=B[j][1];put(y,a,r,flow/(w[a]*w[r]));rows[i]-=flow;cols[j]-=flow
            if rows[i]==0:i+=1
            if cols[j]==0:j+=1
        assert all(z==0 for z in rows+cols)
        # Fix the root weight, after the transport, strictly above all bad thresholds.
        w[b]=1+max([Q(0)]+[(1-D)/z-(UP+UB) for z in y.values() if z>0])
    else:
        LP=[total(w,C)/w[a] for C,a,kind in P];LB=[total(w,C)/w[a] for C,a,kind in B]
        assert len(set(LP))==1 or len(set(LB))==1
        for i,(_,a,_) in enumerate(P):
            for j,(_,r,_) in enumerate(B):put(y,a,r,LP[i]*LB[j]/UB)
    for C,a,kind in P:
        r=next(r for _,r,_ in B if get(y,a,r));y.update(local(C,a,kind,w,get(y,a,r)))
    for C,r,kind in B:
        a=next(a for _,a,_ in P if get(y,a,r));alpha=get(y,r,a)/D
        for (i,j),z in local(C,r,kind,w,alpha).items():put(y,i,j,D*z)
    V=X+Y;dv={i:div(y,w,i,V) for i in V};assert all(dv[i]==1 for i in X);assert all(dv[i]==D for i in Y)
    W=UP+UB+w[b];v={}
    for i,j in combinations(V,2):put(v,i,j,W/w[b]*(get(y,i,j)-(dv[i]-dv[j])/W))
    for i in Y:put(v,i,b,(1-D)/w[b])
    F={tuple(sorted(e)) for e in product(X+[b],Y)}
    for C,a,kind in P+B:F.update(make_edges(C,kind))
    assert set(v)==F;assert all(div(v,w,i,V+[b])==1 for i in V);assert div(v,w,b,V+[b])<0
    return V+[b],F,v


def main():
    rng=Random(301205);count=0
    for case in range(120):
        nextid=0
        def comp(n):
            nonlocal nextid
            C=list(range(nextid,nextid+n));nextid+=n;return C,C[0],'path' if n>=4 and rng.randrange(2) else 'clique'
        mode='forest' if case%2==0 else 'product'
        P=[comp(rng.randrange(1,5)) for _ in range(rng.randrange(1,4))]
        B=[comp(rng.randrange(1,5)) for _ in range(rng.randrange(2,4))]
        if mode=='product':
            if case%4==1:P=[comp(1) for _ in range(rng.randrange(1,4))]
            else:B=[comp(1) for _ in range(rng.randrange(2,4))]
        b=nextid;w={i:Q(rng.randrange(1,20)) for i in range(nextid+1)}
        V,F,v=construct(P,B,b,w,mode);verify_rank(V,F,v,w,b);count+=1
    print('PASS',count,'transport forest and product-flow constructions, exact rational and full modular rank')
if __name__=='__main__':main()
