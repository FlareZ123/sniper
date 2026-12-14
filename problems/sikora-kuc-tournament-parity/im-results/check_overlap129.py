#!/usr/bin/env python3
"""Independent exact GF(2) comparison of incidence equations and compressed dual theorem."""
from itertools import combinations
from random import Random

def rank_aug(rows, nv):
    p = {}; consistent = True; mask = (1 << nv) - 1
    for x in rows:
        while x & mask:
            j = (x & mask).bit_length() - 1
            if j in p: x ^= p[j]
            else: p[j] = x; break
        else:
            if x: consistent = False
    return len(p), consistent

def rank(rows):
    return rank_aug(rows, max((x.bit_length() for x in rows), default=0))[0]

def direct(xs, ts, k):
    n = len(xs); edges = list(combinations(range(n), 2))
    index = {e:i for i,e in enumerate(edges)}; nv = len(edges); rows = []
    for v,x in enumerate(xs):
        for e in range(k):
            if not (x >> e & 1): continue
            row = 0; rhs = ts[v] >> e & 1
            for u,y in enumerate(xs):
                if u != v and (y >> e & 1):
                    row ^= 1 << index[tuple(sorted((u,v)))]; rhs ^= v < u
            rows.append(row | (rhs << nv))
    return rank_aug(rows,nv)

def compressed(xs, ts):
    # Basis and exhaustive coordinate table of the row span; small-k diagnostic.
    coord = {0:0}; rho = 0
    for x in xs:
        if x not in coord:
            coord.update({y ^ x: c | (1 << rho) for y,c in list(coord.items())})
            rho += 1
    ij = list(combinations(range(rho),2)) + [(i,i) for i in range(rho)]
    def form(a,b):
        return sum((((a >> i & 1)*(b >> j & 1)) ^
                    ((a >> j & 1)*(b >> i & 1) if i!=j else 0)) << l
                   for l,(i,j) in enumerate(ij))
    eq = []; lifts = 0; local_ok = True; obstruction = 0
    for v,x in enumerate(xs):
        a = coord[x]
        lifts += x.bit_count() - rank([y & x for y in coord])
        eq.extend(form(a,c) for y,c in coord.items() if not (y & x))
        targets = [c for y,c in coord.items() if (y & x) == ts[v]]
        if not targets: local_ok = False
        else: obstruction ^= form(a,targets[0])
        for y in xs[:v]: obstruction ^= form(a,coord[y])
    d = rank(eq); nform = len(ij) - d
    return sum(x.bit_count() for x in xs)-lifts-nform, local_ok and rank(eq+[obstruction])==d

def odd_target(xs,k):
    sizes = [sum(x >> e & 1 for x in xs) for e in range(k)]
    assert all(s % 2 for s in sizes)
    t = sum(((s-1)//2 % 2) << e for e,s in enumerate(sizes))
    return [x & t for x in xs]

def omission_graph(k,edges,even):
    # Every singleton and every nonedge-pair omission pattern occurs.
    E = set(edges); nonedges = [e for e in combinations(range(k),2) if e not in E]
    t = k if even else k+1
    if t % 2 != int(even): t += 1
    omitted = list(nonedges)
    for i in range(k): omitted += [(i,)]*(t-sum(i in e for e in nonedges))
    omitted += [()]  # ensure full membership rank
    if len(omitted)%2 != int(not even): omitted += [()]
    xs = [((1<<k)-1)^sum(1<<j for j in c) for c in omitted]
    m = len(xs)-t
    assert m%2
    return xs,m

def graph_stats(k,E):
    color={}; components=0; bip=True
    adj=[[] for _ in range(k)]
    for i,j in E: adj[i].append(j); adj[j].append(i)
    for i in range(k):
        if i in color: continue
        components+=1;color[i]=0;todo=[i]
        while todo:
            u=todo.pop()
            for v in adj[u]:
                if v not in color: color[v]=1-color[u];todo.append(v)
                elif color[v]==color[u]: bip=False
    return len(E)-k+components,bip

def check():
    rng=Random(129); arbitrary=odd=graphs=0
    for n in range(1,11):
        for k in range(1,8):
            for _ in range(25):
                xs=[rng.randrange(1<<k) for v in range(n)]
                ts=[x&rng.randrange(1<<k) for x in xs]
                assert direct(xs,ts,k)==compressed(xs,ts),(xs,ts,k)
                arbitrary+=1
                xs[-1]=((1<<k)-1)
                for x in xs[:-1]:xs[-1]^=x
                ts=odd_target(xs,k)
                assert direct(xs,ts,k)==compressed(xs,ts)
                odd+=1
    for k in range(1,6):
        es=list(combinations(range(k),2))
        for mask in range(1<<len(es)):
            E=[e for j,e in enumerate(es) if mask>>j&1]
            beta,bip=graph_stats(k,E)
            for even in (False,True):
                xs,m=omission_graph(k,E,even)
                ts=odd_target(xs,k)
                assert direct(xs,ts,k)==(k*(m-1)-beta,(not even or bip))
                graphs+=1
    om=[(0,2),(1,3),(2,4),(0,3),(1,4),(0,2),(1,),(3,),(4,),()]
    xs=[31^sum(1<<i for i in c) for c in om]
    for k in range(1,6):
        for I in combinations(range(5),k):
            ys=[sum((x>>i&1)<<j for j,i in enumerate(I)) for x in xs]
            assert direct(ys,odd_target(ys,k),k)==(6*k-int(k==5),k<5)
    assert xs[1]^xs[6]^xs[7]==31
    print(f'PASS arbitrary={arbitrary} odd={odd} omission_graphs={graphs} minimal_C5=31')
if __name__=='__main__': check()
