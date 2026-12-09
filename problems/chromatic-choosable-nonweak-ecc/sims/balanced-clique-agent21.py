"""Exact deterministic diagnostics, not proof dependencies."""
from itertools import product
from collections import Counter
from math import prod
import random

def balanced(lists,m):
    if not lists:return [()]
    A=lists[0]; out=[]
    maps=[]
    for B in lists[1:]:
        maps.append({**{c:c for c in A&B},**dict(zip(sorted(A-B),sorted(B-A)))})
    for c in sorted(A):
        for f in balanced([B-{d[c]} for B,d in zip(lists[1:],maps)],m-1):
            out.append((c,)+f)
    assert len(out)==len(set(out))==prod(range(m-len(lists)+1,m+1))
    for i,B in enumerate(lists):
        assert Counter(f[i] for f in out)=={c:len(out)//m for c in B}
    assert all(len(set(f))==len(f) and all(c in B for c,B in zip(f,lists)) for f in out)
    return out

def count(ls,edges):return sum(all(f[u]!=f[v] for u,v in edges) for f in product(*ls))

def check(r,m,ls,neighbors,edges):
    n=len(neighbors);F=balanced(ls[:r],m)
    R=[[ls[r+j]-{f[i] for i in neighbors[j]} for j in range(n)] for f in F]
    O=[set(range(m))-set(N) for N in neighbors]
    for mask in range(1,1<<n):
        S=[j for j in range(n) if mask>>j&1]
        assert sum(len(set.union(*(A[j] for j in S))) for A in R)>=len(F)*len(set.union(*(O[j] for j in S)))
    a=[len(A) for A in O];N0=count(O,edges)
    if not N0:return False
    if n==2 or len(edges)<=1 or min(a)>=2 or (len(edges)==2 and a[1]>=2):
        assert sum(count(A,edges) for A in R)>=len(F)*N0
        return True
    return False

def cycle5(ls):
    k=len(ls[0]);D=[k-len(ls[i]&ls[(i+1)%5]) for i in range(5)]
    E=[k-len(ls[i]&ls[(i+1)%5]&ls[(i+2)%5]) for i in range(5)]
    F=[k-len(set.intersection(*(ls[j] for j in range(5) if j!=i))) for i in range(5)]
    g=k-len(set.intersection(*ls));delta=k*(k-1)**2*sum(D)-k*(k-1)*sum(E)+k*sum(D[i]*D[(i+2)%5] for i in range(5))-sum(E[i]*D[(i+3)%5] for i in range(5))+k*sum(F)-4*g
    assert delta>=0 and count(ls,[(i,(i+1)%5) for i in range(5)])==(k-1)**5-(k-1)+delta

if __name__=='__main__':
    rng=random.Random(21);done=0;cycles=0
    for _ in range(2500):
        r=rng.randrange(1,5);m=rng.randrange(r,r+3);n=rng.choice([2,3]);ls=[set(rng.sample(range(m+3),m)) for i in range(r+n)]
        ns=[{i for i in range(r) if rng.randrange(2)} for j in range(n)]
        es=[(0,1)] if n==2 else rng.choice([[],[(0,1)],[(0,1),(1,2)],[(0,1),(1,2),(0,2)]])
        done+=check(r,m,ls,ns,es)
    for _ in range(1000):
        k=rng.randrange(3,6);cycle5([set(rng.sample(range(k+4),k)) for i in range(5)]);cycles+=1
    print('PASS',done,'extension tests;',cycles,'C5 tests')
