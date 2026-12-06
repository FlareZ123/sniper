#!/usr/bin/env python3
"""Construct optimal-order Hamiltonian D-regular bipartite group detectors.

Pure graph construction, independent of the Abelian groups. No third-party
packages. The proof needs j>B and the small-deficit placement condition; see
hamiltonian-girth-detection-agent72.md. Edges have persistent IDs; parallel
edges are allowed during repair and forbidden in the final certificate.
"""
from collections import Counter, deque
from dataclasses import dataclass
from random import Random
import argparse
import json


def parameters(D, j, g):
    assert D >= 3 and j >= 2 and g >= 3
    ell = 2 * ((g-1)//2)
    ball = 2 * sum((D-1)**i for i in range(ell))
    x = (j-1+D-3)//(D-2)
    r = (D-2)*x-j+1
    step = (g-2+3)//4
    assert 0 <= r <= D-3
    assert j > ball, (D, j, g, ball)
    assert x >= max(2, 1+max(0,r-1)*step), (D,j,g,x,r,step)
    return x, r, step, ell, ball


@dataclass
class Graph:
    n: int
    edges: list  # (u,v,kind), kind P/B (tree), S (fixed small), H/R (switchable)

    def adjacency(self):
        adj = [[] for _ in range(self.n)]
        for i, (a,b,k) in enumerate(self.edges):
            assert a != b
            adj[a].append((b,i))
            adj[b].append((a,i))
        return adj


def distance_ball(adj, sources, radius):
    dist = {v:0 for v in sources}
    q = deque(sources)
    while q:
        u=q.popleft()
        if dist[u]==radius:
            continue
        for v,_ in adj[u]:
            if v not in dist:
                dist[v]=dist[u]+1
                q.append(v)
    return set(dist)


def bounded_path(adj, u, v, forbidden, cutoff):
    """Shortest u-v distance after deleting the specified edge ID, or None."""
    q=deque([u]); dist={u:0}
    while q:
        a=q.popleft()
        if dist[a] == cutoff:
            continue
        for b,e in adj[a]:
            if e==forbidden or b in dist:
                continue
            if b==v:
                return dist[a]+1
            dist[b]=dist[a]+1
            q.append(b)
    return None


def shortest_bad_edge(G, adj, ell, kinds='HR'):
    """Return an eligible edge on a globally shortest short cycle.

    For kinds='HR', completeness uses absence of short cycles in the fixed
    subgraph. For independent final verification use kinds='PBSHR'.
    Parallel edges are 2-cycles, recognized by a length-one alternate path.
    """
    best=ell+1; bestedge=None
    # Fast path for the smallest possible cycle (parallel edges).
    seen={}
    for i,(u,v,k) in enumerate(G.edges):
        uv=tuple(sorted((u,v)))
        if uv in seen:
            p=seen[uv]
            if k in kinds:
                return 2,i
            if G.edges[p][2] in kinds:
                return 2,p
        else:
            seen[uv]=i
    for i,(u,v,k) in enumerate(G.edges):
        if k not in kinds:
            continue
        d=bounded_path(adj,u,v,i,best-2)
        if d is not None and d+1 < best:
            best, bestedge = d+1,i
            if best == 2:
                break
    return (best,bestedge) if bestedge is not None else (None,None)


def cycle_orientation(G, m):
    """Verify that P+H edges form one Hamiltonian cycle, orient H edges."""
    adj=[[] for _ in range(G.n)]
    for i,(a,b,k) in enumerate(G.edges):
        if k in 'PH':
            adj[a].append((b,i)); adj[b].append((a,i))
    assert all(len(L)==2 for L in adj)
    u=0; old=-1; seen=set(); directions={}; order=[]
    while u not in seen:
        seen.add(u); order.append(u)
        v,e=next((v,e) for v,e in adj[u] if e != old)
        if G.edges[e][2]=='H':
            assert (u<m)!=(v<m)
            directions[e]=int(u>=m)
        old,u=e,v
    assert u==0 and len(seen)==G.n
    return directions,order


def make_initial(D,j,g,seed):
    x,r,step,ell,ball=parameters(D,j,g)
    m=2*x+j
    marked={i*step for i in range(r)}
    spine=[]; leaves=[]; tree=[]
    for i in range(x-1):
        v=x+i
        tree.extend([(i,v,'P'),(i+1,v,'P')])
    nextv=2*x-1
    for i in range(x):
        b=int(i>0)+int(i<x-1)
        d=D-b-int(i in marked)
        assert d>=0
        for k in range(d):
            v=nextv; nextv+=1
            onspine=(i in (0,x-1) and k==0)
            tree.append((i,v,'P' if onspine else 'B'))
            if onspine and i==0: left=v
            elif onspine: right=v
            else: leaves.append(v)
    assert nextv==m and len(tree)==m-1 and len(leaves)==j-1
    spine=[left,0]
    for i in range(x-1):
        spine.extend([x+i,i+1])
    spine.append(right)
    paths=[spine]+[[v] for v in leaves]
    rng=Random(seed)
    a=paths[:]; b=[[v+m for v in p] for p in paths]
    rng.shuffle(a); rng.shuffle(b)
    # Randomly reverse each path (singletons unaffected).
    a=[p[::-1] if rng.randrange(2) else p for p in a]
    b=[p[::-1] if rng.randrange(2) else p for p in b]
    edges=tree+[(u+m,v+m,k) for u,v,k in tree]
    edges += [(i,i+m,'S') for i in sorted(marked)]
    for i in range(j):
        edges.extend([(a[i][-1],b[i][0],'H'),(a[(i+1)%j][0],b[i][-1],'H')])
    deg=Counter(v for u,w,k in edges for v in (u,w))
    aa=[]; bb=[]
    for v in range(m):
        deficit=D-deg[v]
        deficit2=D-deg[v+m]
        if v<x:
            assert deficit==deficit2==0
        else:
            assert 0<=deficit<=D-2 and 0<=deficit2<=D-2
            aa.extend([v]*deficit); bb.extend([v+m]*deficit2)
    assert len(aa)==len(bb)==(D-2)*j+r
    rng.shuffle(bb); rng.shuffle(aa)
    edges.extend([(u,v,'R') for u,v in zip(aa,bb)])
    G=Graph(2*m,edges)
    directions,_=cycle_orientation(G,m)
    assert Counter(directions.values())=={0:j,1:j}
    return G,m,x,r,ell,ball,rng


def verify(G,D,j,g,m,x):
    """Check every claimed structural property without using the repair history."""
    assert G.n==2*m and m==2*x+j
    adj=G.adjacency()
    assert all(len(row)==D for row in adj)
    assert len(set(tuple(sorted((a,b))) for a,b,k in G.edges))==len(G.edges)
    # X of copy 0 and Y of copy 1 on one global side.
    def side(v):
        return int(v>=m)^int(v%m>=x)
    assert all(side(a)!=side(b) for a,b,k in G.edges)
    assert sum(side(v) for v in range(G.n))==m
    _,order=cycle_orientation(G,m)
    assert len(order)==G.n
    # Explicit two induced connected trees, each of imbalance +/-j.
    for start in [0,m]:
        S=set(range(start,start+m))
        assert sum(a in S and b in S for a,b,k in G.edges)==m-1
        reached={start}; q=deque([start])
        while q:
            u=q.popleft()
            for v,_ in adj[u]:
                if v in S and v not in reached:
                    reached.add(v); q.append(v)
        assert reached==S
        assert abs(sum(1 if side(v) else -1 for v in S))==j
    ell=2*((g-1)//2)
    assert shortest_bad_edge(G,adj,ell,kinds='PBSHR')==(None,None)


def construct(D,j,g,seed=0):
    G,m,x,r,ell,ball,rng=make_initial(D,j,g,seed)
    count=0; stages=Counter(); last=0
    while True:
        adj=G.adjacency()
        s,e=shortest_bad_edge(G,adj,ell)
        if e is None:
            break
        assert s>=last
        last=s
        a,b,k=G.edges[e]
        assert a<m<=b and k in 'HR'
        nearby=distance_ball(adj,[a,b],ell-1)
        assert len(nearby)<=ball
        directions=None
        if k=='H':
            directions,_=cycle_orientation(G,m)
            assert Counter(directions.values())=={0:j,1:j}
        fs=[i for i,(c,d,t) in enumerate(G.edges)
            if t==k and c not in nearby and d not in nearby
            and (k=='R' or directions[e]!=directions[i])]
        assert fs, (D,j,g,seed,s,k,len(nearby))
        f=rng.choice(fs)
        c,d,t=G.edges[f]
        assert c<m<=d
        G.edges[e]=(a,d,k); G.edges[f]=(c,b,k)
        if k=='H':
            cycle_orientation(G,m)
        count+=1; stages[s]+=1
    verify(G,D,j,g,m,x)
    return G,{'D':D,'j':j,'g':g,'n':G.n,'r':r,'switches':count,'stages':dict(stages)}


def suite():
    cases=[]
    for D,g in [(3,3),(4,3),(5,3),(6,3),(3,5),(4,6),(5,5),(3,7)]:
        ell=2*((g-1)//2); B=2*sum((D-1)**i for i in range(ell))
        got=set(); j=B+1
        # All residual deficit residues and two independently seeded starts.
        while len(got)<D-2:
            x=(j-1+D-3)//(D-2); r=(D-2)*x-j+1
            step=(g+1)//4
            if x>=max(2,1+max(0,r-1)*step) and r not in got:
                got.add(r)
                for seed in range(2):
                    cases.append(construct(D,j,g,seed)[1])
            j+=1
    return {'cases':len(cases),'max_n':max(c['n'] for c in cases),
            'total_switches':sum(c['switches'] for c in cases),
            'cycle_stages':dict(sum((Counter(c['stages']) for c in cases),Counter())),
            'D_values':sorted(set(c['D'] for c in cases)),
            'g_values':sorted(set(c['g'] for c in cases))}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--suite',action='store_true')
    parser.add_argument('--D',type=int,default=3)
    parser.add_argument('--j',type=int,default=31)
    parser.add_argument('--g',type=int,default=6)
    parser.add_argument('--seed',type=int,default=0)
    parser.add_argument('--output')
    a=parser.parse_args()
    if a.suite:
        print(json.dumps(suite(),sort_keys=True)); return
    G,info=construct(a.D,a.j,a.g,a.seed)
    print(json.dumps(info,sort_keys=True))
    if a.output:
        with open(a.output,'w') as f:
            json.dump({'parameters':info,'edges':G.edges},f)

if __name__=='__main__':
    main()
