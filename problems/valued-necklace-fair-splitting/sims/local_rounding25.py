"""Exact rational diagnostics for local degree-excess rounding (Agent 25).
Run with Python 3 + sympy. These are tests of the algorithm, not a proof.
"""
from collections import defaultdict, deque
from fractions import Fraction as F
import random
import sympy as sp


def basis(edges, colors):
    """Fundamental cycle vectors of bead--(color,recipient) graph."""
    parent = {}
    tree = defaultdict(list)
    deg = defaultdict(int)
    cycles = []
    def root(a):
        parent.setdefault(a,a)
        while a != parent[a]:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a
    for e, (b,i) in enumerate(edges):
        u,v = ('b',b),('q',colors[b],i)
        deg[u]+=1;deg[v]+=1
        ru,rv = root(u),root(v)
        if ru!=rv:
            parent[ru]=rv
            tree[u].append((v,e));tree[v].append((u,e))
        else:
            prev = {u:None}; todo=deque([u])
            while v not in prev:
                a=todo.popleft()
                for z,ee in tree[a]:
                    if z not in prev:prev[z]=(a,ee);todo.append(z)
            vec={e:1}; a=v; sign=-1
            while a!=u:
                a,ee=prev[a];vec[ee]=sign;sign=-sign
            cycles.append(vec)
    C=len({root(u) for u in deg})
    assert len(cycles)==len(edges)-len(deg)+C
    assert all(v>=2 for v in deg.values())
    return cycles,deg,C


def round_support(x, colors, vals, active):
    z=dict(x); active=[set(a) for a in active]; original=[set(a) for a in active]
    t=len(active);p=len(vals); ranges={}; freezes=drops=0
    def value(z,h,i):return sum(a*vals[h][b] for (b,j),a in z.items() if j==i)
    target={(h,i):value(x,h,i) for i in range(t) for h in active[i]}
    while True:
        edges=[e for e,a in z.items() if 0<a<1]
        if not edges:break
        cycles,deg,C=basis(edges,colors)
        forms=[(i,h) for i in range(t) for h in sorted(active[i])]
        if len(cycles)>len(forms):
            rows=[]
            for i,h in forms:
                rows.append([sum(s*vals[h][edges[e][0]] for e,s in c.items() if edges[e][1]==i) for c in cycles])
            A=sp.Matrix(rows) if rows else sp.zeros(0,len(cycles))
            coeff=A.nullspace()[0]
            direction=[F(0) for _ in edges]
            for a,c in zip(coeff,cycles):
                for e,s in c.items():direction[e]+=F(a)*s
            assert any(direction)
            step=min((1-z[e])/d if d>0 else z[e]/(-d) for e,d in zip(edges,direction) if d)
            assert step>0
            for e,d in zip(edges,direction):z[e]+=step*d
            assert any(z[e] in (0,1) for e in edges);freezes+=1
            for i,h in forms:assert value(z,h,i)==target[h,i]
        else:
            e_i=[sum(d-2 for u,d in deg.items() if u[0]=='q' and u[2]==i) for i in range(t)]
            i=next(i for i in range(t) if active[i] and e_i[i]<2*len(active[i]))
            available=defaultdict(list)
            for b,j in edges:
                if j==i:available[colors[b]].append(b)
            for h in active[i]:
                ds=[(len(B),max(vals[h][b] for b in B)-min(vals[h][b] for b in B)) for B in available.values()]
                local=sum(d//2*D for d,D in ds)
                bound=sum(D for d,D in ds)+(len(active[i])-1)*max([D for d,D in ds],default=0)
                assert local<=bound
                ranges[h,i]=local
                assert value(z,h,i)==target[h,i]
            active[i].clear();drops+=1
    assert all(a in (0,1) for a in z.values())
    for i in range(t):
        for h in original[i]:
            assert abs(value(z,h,i)-target[h,i])<=ranges.get((h,i),0)
    for b in range(len(colors)):assert sum(a for (bb,j),a in z.items() if bb==b)==1
    for i in range(t):
        for c in set(colors):
            assert sum(a for (b,j),a in z.items() if j==i and colors[b]==c)==sum(a for (b,j),a in x.items() if j==i and colors[b]==c)
    assert set(z)==set(x)
    return freezes,drops


def cases(seed=2520261209,ncase=100):
    rng=random.Random(seed);sf=sd=0
    for r in range(ncase):
        t=rng.randrange(2,8);k=rng.randrange(1,5);p=rng.randrange(1,5)
        color=[]; x=defaultdict(F)
        naver=rng.randrange(2,5)
        for c in range(k):
            q=rng.randrange(1,4);n=t*q;start=len(color);color += [c]*n
            for a in range(naver):
                owners=[i for i in range(t) for _ in range(q)];rng.shuffle(owners)
                for b,i in enumerate(owners,start):x[b,i]+=F(1,naver)
        vals=[[rng.randrange(-15,40) for b in color] for h in range(p)]
        active=[{h for h in range(p) if rng.random()<.75} for i in range(t)]
        f,d=round_support(x,color,vals,active);sf+=f;sd+=d
    print(f'PASS {ncase} exact rational support cases; {sf} endpoint steps; {sd} agent releases')

if __name__=='__main__':cases()
