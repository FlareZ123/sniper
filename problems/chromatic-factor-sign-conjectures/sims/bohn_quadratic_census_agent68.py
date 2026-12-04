#!/usr/bin/env python3
"""Exact Bohn quadratic-factor census through order 8.
NetworkX graph atlas supplies order-7 seeds; exact orbit sum proves completeness.
No CAS used, all polynomial computations are integer arithmetic.
"""
from collections import Counter, defaultdict
from itertools import permutations, product, combinations
from math import factorial, isqrt

def pairs(n):
    return list(combinations(range(n), 2))

def check_atlas(seed):
    n = 7
    E = pairs(n)
    idx = {e:i for i,e in enumerate(E)}
    canonical = set()
    orbit = 0
    for mask in seed:
        adj = [set() for _ in range(n)]
        edges = []
        for i,(a,b) in enumerate(E):
            if mask>>i&1:
                adj[a].add(b)
                adj[b].add(a)
                edges.append((a,b))
        by = defaultdict(list)
        for v in range(n):
            by[len(adj[v])].append(v)
        groups = [by[d] for d in sorted(by)]
        counts = Counter()
        for parts in product(*(permutations(g) for g in groups)):
            order = sum(parts,())
            inv = [0]*n
            for i,v in enumerate(order):
                inv[v] = i
            x = 0
            for a,b in edges:
                x |= 1<<idx[tuple(sorted((inv[a],inv[b])))]
            counts[x] += 1
        m = min(counts)
        assert m not in canonical
        canonical.add(m)
        aut = counts[m]
        assert factorial(n)%aut == 0
        orbit += factorial(n)//aut
    assert len(seed)==1044 and orbit==1<<21
    print('atlas verified',len(seed),'distinct classes, orbit sum',orbit,flush=True)

def partitions(n):
    idx = {e:i for i,e in enumerate(pairs(n))}
    out = []
    blocks = []
    def go(v):
        if v==n:
            bm=0
            for B in blocks:
                for a,b in combinations(B,2):
                    bm |= 1<<idx[a,b]
            out.append((bm,tuple(sum(1<<i for i in B) for B in blocks)))
            return
        for B in blocks:
            B.append(v)
            go(v+1)
            B.pop()
        blocks.append([v])
        go(v+1)
        blocks.pop()
    go(0)
    return out

def extension_polys(seed):
    ps=partitions(7)
    distinct=set()
    n8=0
    for mask in seed:
        A=[0]*8
        D=[[0]*128 for _ in range(8)]
        for forbidden,blocks in ps:
            if mask&forbidden:
                continue
            k=len(blocks)
            A[k]+=1
            for b in blocks:
                D[k][b]+=1
        for k in range(1,8):
            for i in range(7):
                for s in range(128):
                    if s>>i&1:
                        D[k][s]+=D[k][s^(1<<i)]
        for s in range(128):
            a=tuple(A[k-1]+(D[k][s] if k<=7 else 0) for k in range(1,9))
            assert a[-1]==1
            distinct.add(a)
            n8+=1
    assert n8==1044*128
    print('extensions',n8,'distinct falling-factorial vectors',len(distinct),flush=True)
    return distinct

def coeffs(a):
    n=len(a)
    f=[0]*(n+1)
    p=[1]
    for k,w in enumerate(a,1):
        z=[0]*(len(p)+1)
        for i,x in enumerate(p):
            z[i]-=(k-1)*x
            z[i+1]+=x
        p=z
        for i,x in enumerate(p):
            f[i]+=w*x
    return f

def remainder(f,b,c):
    u=v=0
    for x in reversed(f):
        u,v=x-c*v,u+b*v
    return u,v

def divisors(n):
    assert n>0
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            yield d
            if d*d!=n:
                yield n//d

def bad_quads(a):
    f=coeffs(a)
    while not f[0]:
        f=f[1:]
    hits=[]
    for c in divisors(abs(f[0])):
        B=isqrt(4*c-1)
        for b in range(-B,B+1):
            if b>0 and b<=c and 2*c<=b*b+b:
                continue
            if remainder(f,b,c)==(0,0):
                hits.append((b,c))
    return hits

def main():
    import networkx as nx
    es=pairs(7)
    seed=[sum(1<<i for i,e in enumerate(es) if G.has_edge(*e))
          for G in nx.graph_atlas_g() if len(G)==7]
    check_atlas(seed)
    distinct=extension_polys(seed)
    bad=[]
    for a in distinct:
        for b,c in bad_quads(a):
            bad.append((a,b,c))
    print('bad quadratic factors through order 8:',len(bad),bad[:10],flush=True)
    assert not bad
    # Graphs of lower order embed by adding isolates, multiplying by q.
    for b,c,N in [(1,1,7),(2,2,5),(3,3,4)]:
        total=0
        for n in range(1,N):
            ps=partitions(n)
            weights=[]
            p=(1,0)
            for k in range(1,n+1):
                p=(-(k-1)*p[0]-c*p[1],p[0]+(b-k+1)*p[1])
                weights.append(p)
            terms=[(forbidden,weights[len(blocks)-1]) for forbidden,blocks in ps]
            for mask in range(1<<(n*(n-1)//2)):
                u=v=0
                for forb,(x,y) in terms:
                    if not(mask&forb):
                        u+=x
                        v+=y
                assert (u,v)!=(0,0)
                total+=1
        p=(1,0)
        for _ in range(N):
            p=(-p[0]-c*p[1],p[0]+(b-1)*p[1])
        assert (p[0]-(-1)**N,p[1]+(-1)**N)==(0,0)
        print('factor',b,c,'sharp minimum',N,'labelled smaller cases',total,flush=True)

if __name__=='__main__':
    main()
