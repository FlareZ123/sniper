"""Deterministic diagnostic for modular capped transversals, Agent46.
The analytic proof does not depend on these tests.
"""
from collections import defaultdict, deque
from math import gcd, factorial, isqrt
from itertools import combinations

def coprime_at_least(x, M):
    while gcd(x,M)>1: x+=1
    return x

def construct(D,n):
    assert D>=2 and D&(D-1)==0
    M=factorial(D-1)
    q=coprime_at_least(isqrt(n-1)+1,M)
    r=coprime_at_least(isqrt(q-1)+1,M)
    hubs=[('h',g,x) for g in range(D) for x in range(q)]
    right={}
    for g in range(D):
        for t in range(D-1):
            for x in range(q):
                u,v=divmod(x,r)
                j=(u+t*v)%r
                right.setdefault(('c',g,t,j),[]).append(('h',g,x))
    m=n-len(hubs)-len(right)
    assert 2*q<=m<=q*q, (D,n,q,r,m)
    for i in range(m):
        t,s=divmod(i,q)
        right[('b',s,t)]=[('h',g,(s+g*t)%q) for g in range(D)]
    return q,r,hubs,right

def check(D,n):
    q,r,hubs,right=construct(D,n)
    assert len(hubs)+len(right)==n
    index={v:i for i,v in enumerate(hubs)}
    adj=defaultdict(set); pairs=set(); E=0
    for y,neigh in right.items():
        assert len(neigh)==len(set(neigh))
        for a,b in combinations(sorted(index[v] for v in neigh),2):
            z=a*len(hubs)+b
            assert z not in pairs, ('C4',y,a,b)
            pairs.add(z)
        for h in neigh: adj[h].add(y); adj[y].add(h); E+=1
    assert len(adj)==n
    visited={hubs[0]}; queue=deque(visited)
    while queue:
        v=queue.popleft()
        for w in adj[v]-visited: visited.add(w);queue.append(w)
    assert len(visited)==n
    caps=sum(y[0]=='c' for y in right)
    assert D*n-E==D*q+D*caps
    assert D*n-E<=D*q+D*D*(D-1)*r
    # Check edge-layer maps and terminal star-forest conditions.
    def color_cert(groups,hs,rs):
        if len(groups)==1:
            assert all(len(adj[h]&rs)<=1 for h in hs)
            return
        d=len(groups)//2; first=set(groups[:d]); second=set(groups[d:])
        layer={h:1 for h in hs}
        layer.update({c:0 if c[2] in first else 2 for c in rs})
        assert all(abs(layer[h]-layer[c])<=1 for h in hs for c in adj[h]&rs)
        color_cert(groups[:d],hs,{c for c in rs if c[2] in first})
        color_cert(groups[d:],hs,{c for c in rs if c[2] in second})
    def family_cert(groups,hs,rs):
        m=len(groups)
        if m==1:
            assert all(y[0]=='b' and len(adj[y]&hs)<=1 for y in rs)
            return
        d=m//2; L=set(groups[:d]); R=set(groups[d:])
        layer={h:1 if h[1] in L else 3 for h in hs}
        layer.update({y:2 if y[0]=='b' or y[2]<d-1 else (0 if y[1] in L else 4) for y in rs})
        assert all(abs(layer[h]-layer[y])<=1 for h in hs for y in adj[h]&rs)
        for subset,outer in ((L,0),(R,4)):
            hh={h for h in hs if h[1] in subset}
            rr={y for y in rs if layer[y]==2 and (y[0]=='b' or y[1] in subset)}
            family_cert(sorted(subset),hh,rr)
            for g in subset:
                color_cert(list(range(d-1,m-1)),{h for h in hh if h[1]==g},{y for y in rs if layer[y]==outer and y[1]==g})
    family_cert(list(range(D)),set(hubs),set(right))
    return D,n,q,r,E,D*n-E,len(pairs)

if __name__=='__main__':
    cases=[(2,100),(2,999),(4,500),(4,2048),(4,10000),(8,4096),(8,10000),(16,32768)]
    for D,n in cases:
        print('PASS',check(D,n))
