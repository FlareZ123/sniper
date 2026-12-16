"""Literal degree-seven presentation of A19's selected capped core.
Outputs exact primary orders and an integral order-four cyclic summand
certificate: 4u is a relation combination; f annihilates relations mod4;
f(u)=1 mod4. No global graph approximation or finite precision.
"""
from cactus72_path import *
from general72 import X
from math import lcm
import json

def core():
    modules=[interval(3),interval(3),A,interval(3),interval(3),X(3)]
    T=modules[0]
    for M in modules[1:]:T=tensor(T,M)
    E=[(0,1),(1,2),(2,0),(2,3),(3,4),(4,5),(5,2)]
    # Saturation at triangle: t^3 G_2=0 since cap t is x^3.
    assert len(T[0])==1944 and all(o==0 for d,o in T[0])
    relations=[c for a,b in E for c in edgepoly(T,a,b)]
    by=defaultdict(list);rel=defaultdict(list)
    for i,(d,o) in enumerate(T[0]):by[d].append(i)
    for c in relations:
        d=T[0][next(iter(c))][0];assert all(T[0][i][0]==d for i in c);rel[d].append(c)
    for d,inds in sorted(by.items()):
        idx={i:j for j,i in enumerate(inds)}
        cs=[{idx[i]:a for i,a in c.items()} for c in rel[d]]
        orders,U,V=diagonal(len(inds),cs)
        print('degree',d,'axes',len(inds),'cols',len(cs),'profile',dict(Counter(orders)),flush=True)
        if d!=7:
            assert all(o<4 for o in orders);continue
        assert orders.count(4)==1 and max(orders)==4
        k=orders.index(4);v=V[k];f={j:u[k] for j,u in enumerate(U) if k in u}
        cols=[mv(U,c) for c in cs];piv={}
        for j,c in enumerate(cols):
            if c:
                i=max(c)
                if orders[i] and c[i]==orders[i]:piv[i]=j
        assert set(piv)=={i for i,o in enumerate(orders) if o}
        target={k:4};comb={}
        for i in sorted(piv,reverse=True):
            c=target.get(i,0)
            if c:
                q=div(c,orders[i]);j=piv[i];comb[j]=q;axpy(target,cols[j],-q)
        assert not target
        D=lcm(*(a.denominator for a in list(v.values())+list(comb.values())))
        u={j:int(a*D) for j,a in v.items()};comb={j:int(a*D) for j,a in comb.items()}
        E=lcm(*(a.denominator for a in f.values()));f={j:int(a*E)%4 for j,a in f.items()}
        fu=sum(a*f.get(j,0) for j,a in u.items())%4;assert fu%2
        f={j:(a*pow(fu,-1,4))%4 for j,a in f.items() if a%4}
        lhs={}
        for j,c in comb.items():axpy(lhs,cs[j],c)
        assert lhs=={j:4*a for j,a in u.items()}
        assert all(sum(a*f.get(i,0) for i,a in c.items())%4==0 for c in cs)
        assert sum(a*f.get(i,0) for i,a in u.items())%4==1
        print('CERT',len(inds),len(cs),'u/f/comb support',len(u),len(f),len(comb),'D/E',D,E,flush=True)
        # Full generator columns and sparse cert, suitable for Lean replay.
        with open('witness72.json','w') as fp:json.dump({'rows':len(inds),'columns':[list(c.items()) for c in cs],'u':list(u.items()),'f':list(f.items()),'comb':list(comb.items())},fp)
if __name__=='__main__':core()
