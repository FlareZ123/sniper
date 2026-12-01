#!/usr/bin/env python3
"""Exact necessary-signature test; no bound on size of replacement gadget.
Default: dependency-free exhaustive unlabeled simple graph census through n=8.
Optional --labeled: enumerate every labeled graph instead (n<=6 recommended).
Optional --atlas: cross-check through n=7 using NetworkX Graph Atlas.
"""
from collections import Counter
from itertools import combinations, permutations, product
from math import comb
import argparse

def valuation2(a):
    assert a > 0
    return (a & -a).bit_length() - 1

def determinant_bareiss(a):
    a = [row[:] for row in a]
    n = len(a)
    if n == 0:
        return 1
    sign, prev = 1, 1
    for k in range(n-1):
        if a[k][k] == 0:
            i = next((i for i in range(k+1,n) if a[i][k]), None)
            if i is None:
                return 0
            a[k],a[i] = a[i],a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = a[i][j]*pivot - a[i][k]*a[k][j]
                assert x % prev == 0
                a[i][j] = x//prev
            a[i][k] = 0
        prev = pivot
    return sign*a[-1][-1]

def spanning_trees(adj):
    n = len(adj)
    return determinant_bareiss([[adj[i].bit_count() if i==j else -((adj[i]>>j)&1)
             for j in range(n-1)] for i in range(n-1)])

def connected_coefficients(adj):
    """c[j] counts connected spanning subsets containing j core edges."""
    n = len(adj)
    N = 1 << n
    edges = [0]*N
    allpoly = [[1]]*N
    c = [None]*N
    for S in range(1,N):
        b = S & -S
        i = b.bit_length()-1
        edges[S] = edges[S^b] + (adj[i] & (S^b)).bit_count()
        allpoly[S] = [comb(edges[S], j) for j in range(edges[S]+1)]
        v = allpoly[S][:]
        T = (S-1)&S
        while T:
            if T & b:
                for i,x in enumerate(c[T]):
                    if x:
                        for j,y in enumerate(allpoly[S^T]):
                            v[i+j] -= x*y
            T = (T-1)&S
        assert min(v) >= 0
        c[S] = v
    return c[-1]

def evaluate(c, u, b):
    """b**(e-v+1)*P(u/b); c trimmed to indices v-1,...,e."""
    val, power = c[0], b
    for coef in c[1:]:
        val = val*u + coef*power
        power *= b
    return val

def find_signatures(adj, stats):
    n = len(adj)
    e = sum(a.bit_count() for a in adj)//2
    tau = spanning_trees(adj)
    if tau == 0:
        return []
    stats['connected'] += 1
    if e < 2:
        return []
    dmax = valuation2(tau)
    # Analytic necessary bound: 2^d >= n for e>=3. For e=2
    # the connected simple core is a tree, tau=1 eliminates it already.
    if (1 << dmax) < n:
        return []
    stats['passes_tree_valuation'] += 1
    c = connected_coefficients(adj)
    assert c[n-1] == tau and c[-1] == 1 and not any(c[:n-1])
    c = c[n-1:]
    rank = n-1
    beta = e-rank
    assert len(c)==beta+1
    if sum(c) <= 1 << (e-1):
        return []
    stats['passes_half_reliability'] += 1
    ans=[]
    k=1
    while (1<<k)*rank < 2*e:
        target = 1 << (k*e-1)
        zmax = (1<<k)-1
        if sum(coef*zmax**(beta-i) for i,coef in enumerate(c)) <= target:
            k+=1; continue
        for d in range(1,dmax+1):
            b = 1<<d
            if b<n:
                continue
            if 2*b*(e-1)**(e-1) < rank*e**(e-1):
                continue
            stats['k_d_pairs'] += 1
            goal = target << (d*beta)
            lo,hi = 0,(b*zmax-2)//2
            while lo<=hi:
                j=(lo+hi)//2
                u=2*j+1
                val=evaluate(c,u,b)
                if val<goal: lo=j+1
                elif val>goal: hi=j-1
                else:
                    assert (target-1)%u==0
                    ans.append((k,d,u));break
        k+=1
    return ans

def from_edges(n,edges):
    adj=[0]*n
    for i,j in edges:
        assert i!=j and not (adj[i]>>j)&1
        adj[i]|=1<<j; adj[j]|=1<<i
    return adj

def labeled_graphs(n):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        yield from_edges(n,(e for i,e in enumerate(edges) if (mask>>i)&1))

def atlas_graphs(n):
    import networkx as nx
    for G in nx.graph_atlas_g():
        if len(G)==n:
            yield from_edges(n,G.edges())

def canonical(adj):
    """Invariant equitable refinement, then all within-cell permutations."""
    n=len(adj)
    cells={}
    for i,a in enumerate(adj): cells.setdefault(a.bit_count(),[]).append(i)
    cells=[cells[k] for k in sorted(cells)]
    while True:
        masks=[sum(1<<i for i in c) for c in cells]
        new=[]
        for cell in cells:
            groups={}
            for i in cell:
                sig=tuple((adj[i]&m).bit_count() for m in masks)
                groups.setdefault(sig,[]).append(i)
            new.extend(groups[k] for k in sorted(groups))
        if len(new)==len(cells): break
        cells=new
    best=None
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    for parts in product(*(permutations(c) for c in cells)):
        p=sum(parts,())
        v=sum(((adj[p[i]]>>p[j])&1)<<k for k,(i,j) in enumerate(pairs))
        if best is None or v<best: best=v
    return best

def decode(n,code):
    adj=[0]*n
    k=0
    for i in range(n):
        for j in range(i+1,n):
            if code>>k&1:
                adj[i]|=1<<j;adj[j]|=1<<i
            k+=1
    return adj

def levels(max_n):
    codes={0}
    yield 1,codes
    for n in range(2,max_n+1):
        next_codes=set()
        for code in codes:
            a=decode(n-1,code)
            for s in range(1<<(n-1)):
                b=[a[i]|(((s>>i)&1)<<(n-1)) for i in range(n-1)]+[s]
                next_codes.add(canonical(b))
        codes=next_codes
        yield n,codes

def run(n, graphs):
    stats=Counter(); found=[]
    for adj in graphs:
        stats['graphs']+=1
        if not all(adj): continue
        ans=find_signatures(adj,stats)
        if ans: found.append((adj,ans))
    return dict(stats),found

def report(label,n,graphs):
    stats,hits=run(n,graphs)
    print(label,n,stats,'signature_hits',len(hits),flush=True)
    for row in hits: print('HIT',row,flush=True)
    return hits

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--unlabeled',type=int,default=None)
    ap.add_argument('--labeled',type=int,default=0)
    ap.add_argument('--atlas',type=int,default=0)
    args=ap.parse_args()
    if args.unlabeled is None:
        args.unlabeled=0 if args.labeled or args.atlas else 8
    assert 0<=args.labeled<=7 and 0<=args.atlas<=7 and 0<=args.unlabeled<=9
    for n,codes in levels(args.unlabeled):
        if n>=3:report('unlabeled',n,(decode(n,c) for c in codes))
    for label,limit,gen in [('labeled',args.labeled,labeled_graphs),('atlas',args.atlas,atlas_graphs)]:
        for n in range(3,limit+1):report(label,n,gen(n))

if __name__=='__main__': main()
