#!/usr/bin/env python3
"""Exact witnesses for the Livingstone and Patterson graphs.
Public ATLAS permutations parsed as data; no external executable code.
Distance table for Patterson is checked by constructing adjacency via generator
transport and independently computing the full root BFS and intersection array.
Then transitivity makes its bit-intersection distance rule valid for all pairs.
Pair-orbit reduction uses published rank-five actions of J1 and Suz.
"""
import argparse
from collections import Counter, deque
from array import array
from pathlib import Path
import gzip, hashlib, re, urllib.request

CASES = {
    'livingstone': ('J1', 'J1G1-p266B0', 266),
    'patterson': ('Suz', 'SuzG1-p1782B0', 1782),
}


def parse(data,n):
    if data.startswith(b'\x1f\x8b'): data=gzip.decompress(data)
    lines=data.decode('ascii').strip().splitlines(); header=lines.pop(0)
    if 'degree' in header:
        assert int(re.search(r'degree\s*=\s*(\d+)',header)[1])==n
    else: assert n in list(map(int,header.split())),header
    p=tuple(int(x)-1 for x in ' '.join(lines).split())
    assert len(p)==n and set(p)==set(range(n))
    print('input sha256',hashlib.sha256(data).hexdigest(),flush=True)
    return p


def generator(case,i,folder):
    group,rep,n=CASES[case]; name=rep+'.m'+str(i)
    for root in (folder,'/usr/share/gap/pkg/atlasrep/datagens','/usr/share/gap/pkg/AtlasRep/datagens'):
        if root:
            for ext in ('','.gz'):
                p=Path(root)/(name+ext)
                if p.is_file(): return parse(p.read_bytes(),n)
    errors=[]
    for host in ('brauer.maths.qmul.ac.uk','atlas.math.rwth-aachen.de'):
        for ext in ('','.gz'):
            url=f'https://{host}/Atlas/spor/{group}/mtx/{name}{ext}'
            try:
                with urllib.request.urlopen(url,timeout=25) as f: data=f.read(2_000_001)
                assert len(data)<=2_000_000
                print('input',url,flush=True)
                return parse(data,n)
            except Exception as e: errors.append((url,str(e)))
    raise RuntimeError(('ATLAS unavailable',errors))


def compose(p,q): return tuple(p[i] for i in q)


def power(p,k):
    z=tuple(range(len(p)))
    while k:
        if k&1: z=compose(p,z)
        p=compose(p,p); k//=2
    return z


def word(a,b,w):
    z=tuple(range(len(a)))
    for c in w: z=compose(a if c=='a' else b,z)
    return z


def pair_orbit(x,y,gens,n):
    seed=x*n+y; pairs=[seed]; seen={seed}
    for z in pairs:
        x,y=divmod(z,n)
        for p in gens:
            w=p[x]*n+p[y]
            if w not in seen: seen.add(w); pairs.append(w)
    return pairs


def orbit_blocks(seed,gens,count):
    blocks=[tuple(sorted(seed))]; idx={blocks[0]:0}; parents=[None]
    maps=[array('I') for _ in gens]
    for i,block in enumerate(blocks):
        for j,g in enumerate(gens):
            b=tuple(sorted(g[x] for x in block))
            if b not in idx:
                idx[b]=len(blocks); blocks.append(b); parents.append((i,j))
                assert len(blocks)<=count
            maps[j].append(idx[b])
    assert len(blocks)==count
    assert all(len(set(m))==count for m in maps)
    return blocks,parents,maps


def bfs(adj,x):
    d=[-1]*len(adj); d[x]=0; q=deque([x])
    while q:
        u=q.popleft()
        for v in adj[u]:
            if d[v]<0: d[v]=d[u]+1; q.append(v)
    assert min(d)==0
    return d


def validate_root(adj,b,c):
    D=bfs(adj,0); assert max(D)==len(b)
    k=b[0]; b=b+[0]; c=[0]+c
    assert len(adj[0])==k
    for u in range(len(adj)):
        s=D[u]; assert len(adj[u])==k and len(set(adj[u]))==k and u not in adj[u]
        counts=Counter(D[v]-s for v in adj[u]); assert set(counts)<={-1,0,1}
        assert counts[1]==b[s] and counts[-1]==c[s],(u,s,counts)
    print('sphere sizes',sorted(Counter(D).items()),flush=True)
    return D


def witnesses(adj,dist,x,y):
    d=dist(x,y); k=len(adj[x]); assert k==len(adj[y])
    M=[u for u in adj[x] if dist(u,y)==d]; N=[v for v in adj[y] if dist(x,v)==d]
    P=[u for u in adj[x] if dist(u,y)==d+1]; Q=[v for v in adj[y] if dist(x,v)==d+1]
    assert len(M)==len(N) and len(P)==len(Q)
    def layer(X,Y,s):
        A={u:[v for v in Y if dist(u,v)==s] for u in X}
        L=[u for u in X if A[u]]; R=set(v for u in L for v in A[u]); assert len(L)==len(R)
        match={}
        def aug(u,seen):
            for v in A[u]:
                if v not in seen:
                    seen.add(v)
                    if v not in match or aug(match[v],seen): match[v]=u; return True
            return False
        for u in L: assert aug(u,set()),('Hall failure',x,y,s,u,A)
        edges=sorted((u,v) for v,u in match.items())
        assert {u for u,v in edges}==set(L) and {v for u,v in edges}==R
        assert all(dist(u,v)==s for u,v in edges)
        h=hashlib.sha256(repr(edges).encode()).hexdigest()
        print('layer',s,'sizes',len(X),len(Y),'support',len(L),'edge-count',sum(map(len,A.values())),'matching',h,flush=True)
        return set(L),R
    print('pair',x,y,'distance',d,flush=True)
    layer(M,N,d-1); L,R=layer(P,Q,d)
    P=[u for u in P if u not in L]; Q=[v for v in Q if v not in R]
    layer(P,Q,d+1)
    mixed=sum(dist(u,v)==d for u in M for v in Q)+sum(dist(u,v)==d for u in P for v in N)
    print('mixed edges',mixed,flush=True)


def livingstone(a,b):
    n=len(a); allseen={0}; orbit_sizes=[]; adj=None
    for v in range(1,n):
        if v in allseen: continue
        orbit=pair_orbit(0,v,(a,b),n)
        root={z for z in orbit if z<n}; assert root.isdisjoint(allseen)
        allseen|=root; orbit_sizes.append(len(root))
        assert len(orbit)==n*len(root)
        if len(root)==11:
            assert adj is None
            adj=[[] for _ in range(n)]
            for z in orbit:
                u,w=divmod(z,n); adj[u].append(w)
    assert sorted(orbit_sizes)==[11,12,110,132] and len(allseen)==n
    assert all(u in adj[v] for u in range(n) for v in adj[u])
    D=validate_root(adj,[11,10,6,1],[1,1,5,11])
    dist=[bfs(adj,u) for u in range(n)]
    # root orbit sizes equal distinct nonzero distance sphere sizes
    assert sorted(Counter(D).values())==[1,11,12,110,132]
    for d in range(1,5): witnesses(adj,lambda u,v:dist[u][v],0,D.index(d))
    print('Livingstone all four orbit witnesses PASS',flush=True)


def patterson(a,b):
    # ATLAS class 15C word; its fifth power is 3A, which fixes 162 points.
    w=word(a,b,'ababababababbababbabb')
    assert power(w,15)==tuple(range(len(a))) and power(w,5)!=tuple(range(len(a)))
    t=power(w,5); seed=[i for i in range(len(t)) if t[i]==i]
    assert len(seed)==162 and power(t,3)==tuple(range(len(t)))
    blocks,parents,maps=orbit_blocks(seed,(a,b),22880)
    masks=[sum(1<<u for u in B) for B in blocks]; assert len(set(masks))==22880
    adj=[array('I', (i for i in range(len(masks)) if not (masks[0]&masks[i])))]
    assert len(adj[0])==280
    # Every transported neighborhood is exactly the disjointness relation,
    # since a permutation of underlying points preserves set intersections.
    for i in range(1,len(masks)):
        p,j=parents[i]; adj.append(array('I',(maps[j][v] for v in adj[p])))
    D=validate_root(adj,[280,243,144,10],[1,8,90,280])
    tbl={162:0,0:1,18:2,12:3,42:4}
    assert all(D[i]==tbl[(masks[0]&masks[i]).bit_count()] for i in range(len(masks)))
    # Actual root BFS plus block-transitivity proves this distance function.
    def dist(i,j): return tbl[(masks[i]&masks[j]).bit_count()]
    for d in range(1,5): witnesses(adj,dist,0,D.index(d))
    print('Patterson all four orbit witnesses PASS',flush=True)


def selftest():
    a=(1,2,3,4,0); b=(1,0,2,3,4)
    blocks,parents,maps=orbit_blocks((0,1),(a,b),10)
    assert len(pair_orbit(0,1,(a,b),5))==20
    assert power(a,5)==tuple(range(5))
    adj=[[1,4],[0,2],[1,3],[2,4],[0,3]]
    D=[bfs(adj,u) for u in range(5)]
    for d in (1,2): witnesses(adj,lambda u,v:D[u][v],0,D[0].index(d))
    print('selftest PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('case',choices=['livingstone','patterson','selftest']); p.add_argument('--folder')
    args=p.parse_args()
    if args.case=='selftest': selftest()
    else: globals()[args.case](generator(args.case,1,args.folder),generator(args.case,2,args.folder))
