"""Literal simulation of the identity-and-controller reduction."""
from collections import deque
from itertools import product, combinations
import random

def construct(n, clauses):
    variables = [[(i,0,(0,i)),(i,1,(1,i,1)),(i,2,(1,i,-1)),(i,3,(0,i))] for i in range(n)]
    Q=(2,0)
    groups=[[(n,0,Q)]]
    def add(parts):
        if groups[-1][0][2]!=Q: raise AssertionError('not at separator')
        groups.append([(n,len(groups),p) for p in sorted(set(parts))])
        groups.append([(n,len(groups),Q)])
    for i in range(n): add([(0,i)])
    for _ in range(n+1):
        for C in clauses: add([(1,abs(l)-1,1 if l>0 else -1) for l in C])
    for i in range(n): add([(0,i)])
    V=[v for w in variables+groups for v in w]
    def arc(u,v):
        if u[2]==v[2]: return False
        if u[0]!=v[0]: return u[0]<v[0]
        if u[0]<n: return u[1]<v[1]
        if u[1]==v[1]:return u[2]<v[2]
        if abs(u[1]-v[1])==1:return u[1]<v[1]
        return u[1]>v[1]
    assert all(arc(u,v)^arc(v,u) for u,v in combinations(V,2) if u[2]!=v[2])
    assert len(set(V))==len(V)
    return V,arc,tuple(v[0] for v in variables)+(groups[0][0],),tuple(v[-1] for v in variables)+(groups[-1][0],)

def reachable(n,clauses):
    V,arc,S,T=construct(n,clauses)
    out={u:[v for v in V if u[0]==v[0] and arc(u,v)] for u in V}
    q=deque([S]); seen={S}
    while q:
        C=q.popleft()
        if C==T:return True
        occ={v[2] for v in C}
        for i,u in enumerate(C):
            for v in out[u]:
                if v[2] in occ:continue
                D=C[:i]+(v,)+C[i+1:]
                if D not in seen:seen.add(D);q.append(D)
    return False

def sat(n,clauses):
    return any(all(any(bool(x[abs(l)-1])==(l>0) for l in C) for C in clauses) for x in product((False,True),repeat=n))

if __name__=='__main__':
    rng=random.Random(3107); tested=0
    for n in range(1,5):
        L=[l for i in range(1,n+1) for l in (i,-i)]
        instances=[]
        if n==1:
            Cs=[(1,),(-1,),(1,-1)]
            for mask in range(1,8):instances.append([C for j,C in enumerate(Cs) if mask>>j&1])
        else:
            for _ in range(30):
                instances.append([tuple(rng.sample(L,rng.randint(1,min(3,len(L))))) for _ in range(rng.randint(1,8))])
            instances.extend([[(i,),(-i,)] for i in range(1,n+1)])
        for C in instances:
            a,b=sat(n,C),reachable(n,C)
            assert a==b,(n,C,a,b)
            tested+=1
    print('Exact reachability agrees with truth tables on',tested,'CNFs.')
