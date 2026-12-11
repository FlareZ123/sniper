#!/usr/bin/env python3
"""Exact whole walk-distance-array defect measures on 5-sector cones.

All coordinates, gluing, path counts, graph distances and TV norms integral.
Finite truncation is certified by the cone inradius and length-m graph ball.
At m steps every shortest path between visits is in the root m-ball (the
walk prefix to the earlier visit plus a geodesic uses <=m steps).
A cone root at PE radius >m+2 has a regular developed m-ball.
"""
from collections import defaultdict, Counter, deque
from fractions import Fraction
from itertools import combinations
import argparse
import json


def patch(nsectors, q):
    """Dual graph of nsectors triangular wedges, with exact ray gluing."""
    ids = {}
    faces = []
    centroids = []
    def vertex(s,i,j):
        keys = (0,s+1,(s+1)%nsectors+1)
        key = tuple(sorted((k,w) for k,w in zip(keys,(q-i-j,i,j)) if w))
        return ids.setdefault(key,len(ids))
    for s in range(nsectors):
        def add(vs):
            a = sum(i for i,j in vs)
            b = sum(j for i,j in vs)
            faces.append(tuple(vertex(s,i,j) for i,j in vs))
            centroids.append((s,a,b))
        for i in range(q):
            for j in range(q-i):
                add(((i,j),(i+1,j),(i,j+1)))
                if i+j<=q-2:
                    add(((i+1,j),(i+1,j+1),(i,j+1)))
    return dual_graph(faces),centroids


def dual_graph(faces):
    edges = defaultdict(list)
    for i,f in enumerate(faces):
        for j in range(3):
            edges[tuple(sorted((f[j],f[(j+1)%3])))].append(i)
    G=[[] for _ in faces]
    for fs in edges.values():
        assert 1<=len(fs)<=2
        if len(fs)==2:
            a,b=fs
            G[a].append(b)
            G[b].append(a)
    assert all(len(v)<=3 for v in G)
    return G


def bfs(G,v,cap=None,allowed=None):
    d={v:0}
    q=deque([v])
    while q:
        x=q.popleft()
        if cap is not None and d[x]==cap:
            continue
        for y in G[x]:
            if y not in d and (allowed is None or y in allowed):
                d[y]=d[x]+1
                q.append(y)
    return d


def walk_counts(G,root,m):
    """Count entire ordered distance matrices, by upper-triangle columns."""
    ball=bfs(G,root,m)
    assert all(len(G[v])==3 for v,d in ball.items() if d<m)
    D={v:bfs(G,v,m,ball) for v in ball}
    out=Counter()
    path=[root]
    def visit(v,k,word):
        if k==m:
            out[word]+=1
            return
        for w in G[v]:
            # Every distance below is available inside the root m-ball.
            col=bytes(D[w][u] for u in path)
            path.append(w)
            visit(w,k+1,word+col)
            path.pop()
    visit(root,0,b'')
    assert sum(out.values())==3**m
    return out


def parity_bad(word,m):
    k=0
    for j in range(1,m+1):
        for i in range(j):
            if (word[k]-(j-i))%2:
                return True
            k+=1
    return False


def compute(m):
    # The truncated cone contains the radial disk of radius q*sqrt(3)/2.
    # Roots below m+2 and paths of <=m steps remain strictly inside it.
    q=4*m+12
    H,_=patch(6,q)
    plane=walk_counts(H,0,m)
    C,coords=patch(5,q)
    reps=[]
    nr=0
    for v,(s,a,b) in enumerate(coords):
        if a*a+a*b+b*b <= 9*(m+2)**2:
            nr+=1
            if s==0 and a<=b:
                reps.append((v,5 if a==b else 10))
    assert sum(w for _,w in reps)==nr
    # Check radial drift everywhere in the retained root region, including seams.
    Q=lambda v:coords[v][1]**2+coords[v][1]*coords[v][2]+coords[v][2]**2
    for v,(s,a,b) in enumerate(coords):
        if len(C[v])==3:
            assert sum(Q(w) for w in C[v])==3*Q(v)+9
    signed=Counter()
    for v,w in reps:
        d=walk_counts(C,v,m)
        for z,c in d.items(): signed[z]+=w*c
        for z,c in plane.items(): signed[z]-=w*c
    signed=Counter({z:c for z,c in signed.items() if c})
    assert sum(signed.values())==0
    pos=sum(c for c in signed.values() if c>0)
    bad=sum(c for z,c in signed.items() if parity_bad(z,m))
    assert 0<=bad<=pos
    if m<3: assert pos==0
    if m==3: assert pos==10 and bad==10
    return dict(m=m,denominator=3**m,roots=nr,orbits=len(reps),
                changed_arrays=len(signed),positive_mass=pos,parity_bad_mass=bad,
                local_tv=str(Fraction(pos,3**m)),
                global_tv_coefficient=str(Fraction(12*pos,3**m)),
                global_parity_coefficient=str(Fraction(12*bad,3**m)))


def ico(k):
    """Frequency-k equilateral subdivision of an icosahedral triangulation."""
    # Two pentagon rings u_i,v_i and poles A,B.
    A,B=10,11
    faces=[]
    for i in range(5):
        j=(i+1)%5
        faces.extend([(A,i,j),(i,i+5,j),(j,i+5,j+5),(B,j+5,i+5)])
    # The orientation of the faces is irrelevant to edge gluing.
    ids={}
    small=[]
    for f in faces:
        def vertex(i,j):
            key=tuple(sorted((v,w) for v,w in zip(f,(k-i-j,i,j)) if w))
            return ids.setdefault(key,len(ids))
        for i in range(k):
            for j in range(k-i):
                small.append(tuple(vertex(a,b) for a,b in ((i,j),(i+1,j),(i,j+1))))
                if i+j<=k-2:
                    small.append(tuple(vertex(a,b) for a,b in ((i+1,j),(i+1,j+1),(i,j+1))))
    G=dual_graph(small)
    assert len(G)==20*k*k and all(len(v)==3 for v in G)
    return G


def finite_checks():
    H,_=patch(6,24)
    base=walk_counts(H,0,3)
    for k in range(1,7):
        G=ico(k)
        N=len(G)
        counts=Counter()
        for v in range(N): counts.update(walk_counts(G,v,3))
        diff={z:counts[z]-N*base[z] for z in set(base)|set(counts)}
        pos=sum(c for c in diff.values() if c>0)
        bad=sum(c for z,c in diff.items() if parity_bad(z,3))
        assert pos==bad==120,(k,pos,bad)
        print(json.dumps(dict(frequency=k,N=N,exact_tv=str(Fraction(pos,27*N)))),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-m',type=int,default=8)
    p.add_argument('--skip-finite',action='store_true')
    a=p.parse_args()
    if not a.skip_finite: finite_checks()
    for m in range(a.max_m+1): print(json.dumps(compute(m)),flush=True)
