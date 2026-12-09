#!/usr/bin/env python3
"""Independent exact reconstruction of the frozen Agent4 K11 witness.
Uses the separate exact_forest_partition.py metric routines.
"""
from itertools import combinations
from collections import deque
from exact_forest_partition import verify_balls, require

TREES=[[(1,5),(1,10),(2,7),(3,5),(3,6),(4,5),(4,8),(7,8),(7,9)],
[(0,6),(0,9),(2,10),(3,8),(4,6),(4,7),(5,8),(8,9),(8,10)],
[(0,7),(0,8),(1,7),(3,10),(4,9),(5,9),(6,9),(7,10),(9,10)],
[(0,5),(1,8),(1,9),(2,6),(2,8),(4,10),(5,6),(5,7),(5,10)],
[(0,10),(1,6),(2,5),(2,9),(3,7),(3,9),(6,7),(6,8),(6,10)]]
LEAVES=[{6,10},{7},{8},{9},{5}]

def base():
    n=11; all_edges=set(); centers=[]; h={i:i for i in range(5)}
    for i,T in enumerate(TREES):
        adj=[[] for _ in range(n)]
        for u,v in T:
            require(u<v and i not in (u,v) and (u,v) not in all_edges,'partition')
            all_edges.add((u,v));adj[u].append(v);adj[v].append(u)
        q=deque([5+i]);depth={5+i:0};parent={}
        while q:
            u=q.popleft()
            for v in adj[u]:
                if v not in depth:
                    depth[v]=depth[u]+1;parent[v]=u;q.append(v)
        require(len(T)==9 and set(depth)==set(range(n))-{i},'tree')
        centers.append((i,i,i,0))
        for u,v in parent.items():
            if u in LEAVES[i]:
                require(u>=5 and v<5 and len(adj[u])==1 and u not in h,'marked leaf')
                h[u]=i;t=1
            else:t=20-depth[u]
            centers.append((i,u,v,t))
    require(set(h)==set(range(n)) and all_edges=={(u,v) for u,v in combinations(range(n),2) if v>=5},'complete partition')
    require(verify_balls(11,5,100,centers)==101,'exact separation')
    return centers,h

def glue(k):
    original,h=base();balls=[]
    for j in range(k):balls.extend((i+5*j,u+11*j,v+11*j,t) for i,u,v,t in original)
    for p,q in combinations(range(k),2):
        # Construct the exact orientation specified in the manuscript.
        targets={}
        for u in range(11):
            for v in range(11):
                if u<5 and v<5:continue
                if u>=5 and v>=5:forward=((v-u)%6 in (0,1,2))
                elif u>=5:forward=(v in ((u-5)%5,(u-4)%5))
                else:forward=(u not in ((v-5)%5,(v-4)%5))
                src,dst=(p*11+u,q*11+v) if forward else (q*11+v,p*11+u)
                targets.setdefault(src,[]).append(dst)
        # Separate exhaustive injection search, no Hall implementation reliance.
        for u,vs in targets.items():
            block=vs[0]//11
            require(len(vs)<=5 and all(v//11==block for v in vs),'outdegree')
            def assign(j,used):
                if j==len(vs):return []
                for color in range(5):
                    if color==h[vs[j]%11] or color in used:continue
                    rest=assign(j+1,used|{color})
                    if rest is not None:return [color]+rest
                return None
            a=assign(0,set());require(a is not None,'list matching')
            balls.extend((5*block+i,u,v,2) for i,v in zip(a,vs))
    return balls

if __name__=='__main__':
    for k in range(1,5):
        balls=glue(k);d=verify_balls(11*k,5*k,100,balls)
        print(f'k={k}: {len(balls)} centers, {11*k*(11*k-1)//2} edges; min same-color distance {d}/100 PASS')
