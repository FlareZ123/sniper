#!/usr/bin/env python3
"""Exhaustive small-instance diagnostics; not the theorem's MSO algorithm."""
from itertools import combinations
from functools import lru_cache
from random import Random
import argparse


def components(mask, adj):
    out = []
    while mask:
        todo = mask & -mask
        c = 0
        while todo:
            x = todo & -todo
            todo ^= x
            if c & x:
                continue
            c |= x
            todo |= adj[x.bit_length()-1] & mask & ~c
        out.append(c)
        mask ^= c
    return out


def prepare(n, edges, h, r, roots):
    full = (1 << n)-1
    adj = [0]*n
    for u,v,w in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    cost = [sum(w for u,v,w in edges if bool(s & (1<<u)) != bool(s & (1<<v)))
            for s in range(full+1)]
    cuts = [s for s in range(1,full,2) if cost[s] < r]
    opts = []
    for deleted in combinations(range(n),h-1):
        rem = full ^ sum(1<<v for v in deleted)
        opts.append([c for c in components(rem,adj) if c & roots])
    return full,adj,cost,cuts,opts


def exact_generic(full, cuts, opts):
    # Each surviving deletion component constrains any cut on which it is confined.
    def literal(c):
        p = sum(1<<i for i,s in enumerate(cuts) if c & s == c)
        m = sum(1<<i for i,s in enumerate(cuts) if not c & s)
        return p,m
    clauses = tuple(sorted(set(tuple(sorted(set(map(literal, row)))) for row in opts)))
    @lru_cache(None)
    def search(p,m):
        best = None
        for row in clauses:
            if any(a & ~p == 0 and b & ~m == 0 for a,b in row):
                continue
            good = [(a,b) for a,b in row if not (a & m or b & p)]
            if not good:
                return False
            if best is None or len(good)<len(best):
                best = good
        return best is None or any(search(p|a,m|b) for a,b in best)
    return search(0,0)


def interval_masks(n):
    full = (1 << n)-1
    return {sum(1 << ((i+j)%n) for j in range(l)) for i in range(n) for l in range(1,n)}


def arc(a,b,n,step):
    p = [a]
    while p[-1] != b:
        p.append((p[-1]+step)%n)
    return p


def split_data(n,edges,a,b,r,cost):
    p,q = arc(a,b,n,1),arc(a,b,n,-1)
    ip,iq = {v:i for i,v in enumerate(p)}, {v:i for i,v in enumerate(q)}
    cp,cq = [0]*(len(p)-1),[0]*(len(q)-1)
    cross = []
    cab = 0
    for u,v,w in edges:
        if {u,v}=={a,b}:
            cab += w
        elif u in ip and v in ip:
            for i in range(min(ip[u],ip[v]),max(ip[u],ip[v])):
                cp[i]+=w
        elif u in iq and v in iq:
            for j in range(min(iq[u],iq[v]),max(iq[u],iq[v])):
                cq[j]+=w
        else:
            if u not in ip:
                u,v=v,u
            cross.append((ip[u],iq[v],w,u,v))
    cross.sort()
    assert all(x[1]<=y[1] for x,y in zip(cross,cross[1:]))
    al=[sum(w for i,j,w,u,v in cross if i<=x) for x in range(len(cp))]
    be=[sum(w for i,j,w,u,v in cross if j<=y) for y in range(len(cq))]
    cells=[]
    for i in range(len(cp)):
        for j in range(len(cq)):
            s=sum(1<<v for v in p[:i+1]) | sum(1<<v for v in q[:j+1])
            c=cp[i]+cq[j]+cab+abs(al[i]-be[j])
            assert c==cost[s]
            if c<r:
                cells.append((i,j,s))
    return p,q,cp,cq,al,be,cross,cells


def shuffles(p,q):
    if not p:
        yield tuple((1,j) for j in q)
    elif not q:
        yield tuple((0,i) for i in p)
    else:
        for tail in shuffles(p[1:],q):
            yield ((0,p[0]),)+tail
        for tail in shuffles(p,q[1:]):
            yield ((1,q[0]),)+tail


def window_orientations(n, edges, a,b,r,cost,stats):
    p,q,cp,cq,al,be,cross,cells=split_data(n,edges,a,b,r,cost)
    d=r-1
    allneg=0
    yield cells,allneg
    for t in sorted({al[i] for i,j,s in cells}):
        ps=[i for i in range(len(cp)) if cp[i]<=d and t<=al[i]<=t+2*d]
        qs=[j for j in range(len(cq)) if cq[j]<=d and t-d<=be[j]<=t+3*d]
        if not ps or not qs:
            continue
        # All edges touching the active middle strips in another list or outside.
        pm=set(p[ps[0]+1:ps[-1]+1]); qm=set(q[qs[0]+1:qs[-1]+1])
        assert sum(w for i,j,w,u,v in cross if u in pm or v in qm)<=6*d
        pext=sum(w for u,v,w in edges if u in p and v in p and ((u in pm)!=(v in pm)))
        qext=sum(w for u,v,w in edges if u in q and v in q and ((u in qm)!=(v in qm)))
        assert pext<=2*d and qext<=2*d
        for i,j,s in cells:
            if t<=al[i]<=t+2*d:
                assert i in ps and j in qs
        for seq in shuffles(ps,qs[::-1]):
            pos={x:i for i,x in enumerate(seq)}
            mask=0
            for z,(i,j,s) in enumerate(cells):
                yes=al[i]>t+2*d or (t<=al[i]<=t+2*d and pos[(1,j)]<pos[(0,i)])
                mask |= yes<<z
            stats['shuffles']+=1
            yield cells,mask


def exact_window(n,edges,full,cost,opts,r,stats):
    intervals=interval_masks(n)
    cuts=[s for s in intervals if s&1 and cost[s]<r]
    def check(shores):
        return all(any(all(c & s for s in shores) for c in row) for row in opts)
    for a in range(n):
        if check([s if s & (1<<a) else full^s for s in cuts]):
            return True
    for a,b in combinations(range(n),2):
        common=[s if s&(1<<a) else full^s for s in cuts if bool(s&(1<<a))==bool(s&(1<<b))]
        for cells,mask in window_orientations(n,edges,a,b,r,cost,stats):
            shores=common+[s if (mask>>z)&1 else full^s for z,(i,j,s) in enumerate(cells)]
            if check(shores):
                return True
    return False


def verify_all_monotone(n,edges,r,cost,stats):
    for a,b in combinations(range(n),2):
        p,q,cp,cq,al,be,cross,cells=split_data(n,edges,a,b,r,cost)
        if len(cells)>15:
            continue
        represented={mask for cells,mask in window_orientations(n,edges,a,b,r,cost,stats)}
        relations=[(i,j) for i,(x,y,_) in enumerate(cells) for j,(u,v,_) in enumerate(cells) if x<=u and y<=v]
        for m in range(1<<len(cells)):
            if all(not ((m>>i)&1) or ((m>>j)&1) for i,j in relations):
                assert m in represented
                stats['monotone']+=1


def crossing(e,f):
    a,b=e; c,d=f
    return len({a,b,c,d})==4 and ((a<c<b)!=(a<d<b))


def instance(n,rng):
    pairs=list(combinations(range(n),2)); rng.shuffle(pairs)
    edges={tuple(sorted((i,(i+1)%n))) for i in range(n)}
    for e in pairs:
        if rng.random()<.65 and not any(crossing(e,f) for f in edges):
            edges.add(e)
    pairs=sorted(edges); rng.shuffle(pairs)
    for e in pairs:
        if rng.random()<.4:
            edges.remove(e); adj=[0]*n
            for u,v in edges:
                adj[u]|=1<<v;adj[v]|=1<<u
            if len(components((1<<n)-1,adj))!=1:
                edges.add(e)
    return [(u,v,rng.choice([1,1,1,2,3,5])) for u,v in sorted(edges)]


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=200);args=ap.parse_args()
    rng=Random(20261202);stats={'decisions':0,'bonds':0,'shuffles':0,'monotone':0,'yes':0}
    for tr in range(args.trials):
        n=rng.randrange(3,10);edges=instance(n,rng)
        h=rng.randrange(1,n+1);r=rng.randrange(1,h+1)
        roots=rng.randrange(1,1<<n) if tr%3==0 else (1<<n)-1
        full,adj,cost,cuts,opts=prepare(n,edges,h,r,roots)
        ints=interval_masks(n)
        for s in range(1,full,2):
            if len(components(s,adj))==len(components(full^s,adj))==1:
                assert s in ints;stats['bonds']+=1
        ans=exact_generic(full,cuts,opts)
        assert exact_window(n,edges,full,cost,opts,r,stats)==ans,(n,edges,h,r,roots,ans)
        stats['decisions']+=1;stats['yes']+=ans
        if tr<50:
            verify_all_monotone(n,edges,r,cost,stats)
    print('PASS',stats)

if __name__=='__main__':
    main()
