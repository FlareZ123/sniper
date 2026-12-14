"""Exact BFS of the cograph reduction, with all directed arcs literal."""
from itertools import product, combinations
from collections import deque
from random import Random

def states(n, cs):
    V=[(i,l,c,True) for i in range(n) for l in (i+1,-i-1) for c in (0,1)]
    V += [(n+j,l,c,False) for j,C in enumerate(cs) for l in set(C) for c in (0,1)]
    def adjacent(u,v):return u!=v and (u[1]!=v[1] or u[3]==v[3])
    def arc(u,v):
        if not adjacent(u,v):return False
        if u[0]!=v[0]:return u[0]<v[0]
        if u[1]==v[1]:return u[2]<v[2]
        if u[2]!=v[2]:return u[2]>v[2]
        return u[1]<v[1]
    def sat(a):return all(any(a[abs(l)-1]==(l>0) for l in C) for C in cs)
    def canonical(a):
        assert sat(a)
        X=tuple((i,(-i-1 if a[i] else i+1),0,True) for i in range(n))
        return X+tuple((n+j,next(l for l in C if a[abs(l)-1]==(l>0)),0,False) for j,C in enumerate(cs))
    assert all(arc(u,v)^arc(v,u) for u,v in combinations(V,2) if adjacent(u,v))
    def reach(start):
        s=canonical(start);q=deque([s]);seen={s}
        while q:
            x=q.popleft()
            for i,u in enumerate(x):
                for v in V:
                    if v[0]!=u[0] or not arc(u,v):continue # equal endpoint rank sum
                    if not all(adjacent(v,w) for j,w in enumerate(x) if j!=i):continue
                    y=x[:i]+(v,)+x[i+1:]
                    if y not in seen:seen.add(y);q.append(y)
        return seen
    A=[a for a in product((False,True),repeat=n) if sat(a)]
    for a in A:
        q=deque([a]);good={a}
        while q:
            x=q.popleft()
            for i in range(n):
                y=x[:i]+(not x[i],)+x[i+1:]
                if y not in good and sat(y):good.add(y);q.append(y)
        seen=reach(a)
        assert {b for b in A if canonical(b) in seen}==good,(cs,a)
    return len(A)**2

if __name__=='__main__':
    rng=Random(1703);count=0;pairs=0
    for n in range(1,5):
        for _ in range(20):
            cs=[]
            for j in range(rng.randint(1,4)):
                cs.append(tuple((i+1)*rng.choice([-1,1]) for i in rng.sample(range(n),rng.randint(1,min(3,n)))))
            count+=1;pairs+=states(n,cs)
    count+=1;pairs+=states(2,[(1,-2),(-1,2)])
    print('Exact cograph reachability agrees on',count,'formulas and',pairs,'ordered satisfying endpoint pairs.')
