#!/usr/bin/env python3
"""Exact finite checks for Agent 129's B(3,3) side correction and B(5,2) witness."""
from collections import deque
from itertools import product

def projective_points(q, d):
    out = []
    for v in product(range(q), repeat=d):
        if any(v) and next(x for x in v if x) == 1:
            out.append(v)
    return out

def dot(a, b, q):
    return sum(x*y for x,y in zip(a,b)) % q

def graph(q, d):
    pts = projective_points(q, d); m = len(pts); adj = [[] for _ in range(2*m)]
    for i, a in enumerate(pts):
        for j, b in enumerate(pts):
            if dot(a,b,q): adj[i].append(m+j); adj[m+j].append(i)
    return pts, adj

def connected(adj):
    seen={0}; todo=deque([0])
    while todo:
        v=todo.popleft()
        for w in adj[v]:
            if w not in seen: seen.add(w); todo.append(w)
    return len(seen)==len(adj)

def check_drd(q,d,left,right):
    pts,adj=graph(q,d); m=len(pts); labels={pts.index(p):v for p,v in left.items()}
    labels.update({m+pts.index(p):v for p,v in right.items()})
    witnesses={v:[] for v in labels}
    for v,nbrs in enumerate(adj):
        if v in labels: continue
        pos=[w for w in nbrs if w in labels]
        assert any(labels[w]==3 for w in pos) or sum(labels[w]==2 for w in pos)>=2, (v,pos)
        if len(pos)==1: witnesses[pos[0]].append(v)
    return pts,adj,sum(labels.values()),witnesses

def main():
    q,d=2,5; pts=projective_points(q,d)
    e3=(0,0,1,0,0)
    left={p:2 for p in pts if p[2:]==(0,0,0)}
    right={p:2 for p in pts if p[:3]==(0,0,0)}
    left[e3]=3; right[e3]=3
    pts5,adj5=graph(q,d)
    assert len(pts5)==31 and len(adj5)==62 and all(len(x)==16 for x in adj5) and connected(adj5)
    _,_,w5,_=check_drd(q,d,left,right)
    assert len(left)+len(right)==8 and w5==18
    slater=(62+16)//17
    assert slater==4 and 18>4*slater

    q,d=3,3; e1=(1,0,0); e2=(0,1,0); f3=(0,0,1); f2=(0,1,0); f2f3=(0,1,1)
    left={e1:3,e2:3}; right={f3:2,f2:2,f2f3:2}
    pts3,adj3,w3,witnesses=check_drd(q,d,left,right)
    assert len(pts3)==13 and len(adj3)==26 and all(len(x)==9 for x in adj3) and connected(adj3)
    assert w3==12 and witnesses[pts3.index(e1)] and witnesses[pts3.index(e2)]
    assert not witnesses[13+pts3.index(f3)]
    print("PASS B(5,2): 62 vertices, 16-regular, connected, Slater=4, DR labeling weight=18")
    print("PASS B(3,3): valid one-surplus labeling, weight=12")
    print("PASS B(3,3): K_R=(0,0,1) has no unique-neighbor zero witness")
    print("PASS B(3,3): e1 and e2 are the actual forced-3 vertices")

if __name__ == '__main__': main()
