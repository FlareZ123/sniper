#!/usr/bin/env python3
"""Independent exact section check, using graph edges and inverse rows."""
from collections import defaultdict
from fractions import Fraction as F
from math import prod
from count321_agent46 import avoiders, std


def clean(a):
    return {i:x for i,x in a.items() if x}


def add(a,b,c=1):
    for i,x in b.items():
        a[i]=a.get(i,0)+c*x
    return clean(a)


def mul(a,b):
    result={}
    for i,row in a.items():
        v=defaultdict(int)
        for j,c in row.items():
            for k,x in b[j].items():v[k]+=c*x
        result[i]=clean(v)
    return result


def hi(p):
    t=max((p[j] for i in range(len(p)) for j in range(i+1,len(p)) if p[i]>p[j]),default=0)
    return sum((x>t)<<(len(p)-1-i) for i,x in enumerate(p))


def canonical(n,m):
    lo=1;high=n-m.bit_count()+1;p=[]
    for i in range(n-1,-1,-1):
        if m>>i&1:p.append(high);high+=1
        else:p.append(lo);lo+=1
    return tuple(p)


def check(n,z):
    h=1<<(n-1);full=2*h-1;E=[(1<<j)-1 for j in range(n)];exc=set(E)
    states=[m for m in range(2*h) if m not in exc];ss=set(states)
    ps=avoiders(n);ix={p:i for i,p in enumerate(ps)}
    M={i:{} for i in range(len(ps))}
    for p in avoiders(n+1):
        a,b=ix[std(p[:-1])],ix[std(p[1:])]
        w=prod(z[j-1] for j in range(1,n+1) if p[n-j]>p[n]);M[a][b]=M[a].get(b,0)+w
    pi={i:{hi(p):1} for i,p in enumerate(ps)}
    J={m:{ix[canonical(n,m)]:1} for m in states}
    JM=mul(J,M);Q=mul(JM,pi);assert mul(M,pi)==mul(pi,Q)
    def w(u):return prod(z[i] for i in range(n) if u>>i&1)
    t=z[-1]; inv={full:{h:F(1,1+t)}}
    for j in range(1,n):
        a=h+E[j];c=2*E[j];row={a:F(1)}
        for b,v in Q[a].items():
            if b!=c:row=add(row,inv[b],-v)
        inv[c]={m:x/F((1+t)*w(E[j])) for m,x in row.items()}
    for u in range(h):
        if u in exc:continue
        inv[2*u]={h+u:F(1,t*w(u)),u:F(-1,t*w(u))}
    for u in range(h):
        if u in exc:continue
        c=2*u+1;row={u:F(1)}
        for b,v in Q[u].items():
            if b!=c:row=add(row,inv[b],-v)
        inv[c]=row
    identity={m:{m:1} for m in states}
    assert set(inv)==ss and mul(inv,Q)==identity
    QJ=mul(Q,J)
    D={m:add(JM[m].copy(),QJ[m],-1) for m in states}
    S={m:row.copy() for m,row in J.items()};T=D;reach={h+e for e in E}
    # Iterate the telescoping corrections.  The support condition gives a
    # separate check of the cancellation argument, not just of final values.
    power=identity
    for j in range(1,n+1):
        assert all(not T[m] for m in reach),(n,j)
        power=mul(inv,power);cor=mul(power,T)
        for m in states:S[m]=add(S[m],cor[m])
        T=mul(T,M);reach |= {b for a in reach for b in inv[a]}
    assert all(not row for row in T.values())
    assert mul(S,pi)==identity and mul(S,M)==mul(Q,S)
    # All denominators allowed by the theorem divide a power of prod(z).
    for row in S.values():
        for a in row.values():
            d=F(a).denominator
            from math import gcd
            while d>1 and gcd(d,prod(z))>1:d//=gcd(d,prod(z))
            assert d==1
    return len(ps),len(states),sum(map(len,S.values())),max(abs(x) for row in S.values() for x in row.values())


if __name__=='__main__':
    for n in range(1,9):
        for z in [[1]*n,[2]*n]:
            print('integral section',n,z,check(n,z),flush=True)
    print('PASS: exact invariant sections and pole-support cancellation')
