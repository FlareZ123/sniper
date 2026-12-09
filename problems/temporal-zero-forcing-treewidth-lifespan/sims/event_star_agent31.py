#!/usr/bin/env python3
"""Independent exact diagnostics for temporal zero forcing (Agent 31).
Only the standard library. The elimination heuristic generates a valid
(event-graph) tree decomposition; it is not asserted to find optimal width.
"""
from itertools import combinations, product
from random import Random
from math import inf

# Literal simultaneous process, with arbitrary positive integer time labels.
def succeeds(n, schedule, seeds):
    blue = set(seeds)
    for t, edges in sorted(schedule.items()):
        adj = [[] for _ in range(n)]
        for u, v in edges:
            adj[u].append(v); adj[v].append(u)
        nxt = set(blue)
        for u in blue:
            white = [v for v in adj[u] if v not in blue]
            if len(white) == 1:
                nxt.add(white[0])
        blue = nxt
    return len(blue) == n


def oracle(n, schedule, weights):
    return min(sum(weights[v] for v in range(n) if mask >> v & 1)
               for mask in range(1 << n)
               if succeeds(n, schedule, [v for v in range(n) if mask >> v & 1]))

# States: 0=00, 1=01/no incoming, 2=01/incoming,
# 3,4,5,6=11 with zero, one, >=two, selected unique outgoing.
BEFORE = (0, 0, 0, 1, 1, 1, 1)
AFTER = (0, 1, 1, 1, 1, 1, 1)
BASE = (0, 1, 1, 3, 3, 3, 3)


def merge(a, b):
    if BASE[a] != BASE[b]: return None
    if a <= 2: return max(a, b)
    if a == 6 or b == 6:
        return 6 if min(a, b) == 3 else None
    return min(5, a + b - 3)


def put(tab, key, val):
    if val < tab.get(key, inf): tab[key] = val


def event_opt(n, schedule, weights):
    times = [set() for _ in range(n)]
    for t, edges in schedule.items():
        for u, v in edges:
            times[u].add(t); times[v].add(t)
    # Isolated vertices have a single dummy event forced to be initially blue.
    seq = [sorted(ts) or [0] for ts in times]
    nodes = [(v, t) for v in range(n) for t in seq[v]]
    ix = {x:i for i,x in enumerate(nodes)}
    first = {ix[v, ts[0]] for v,ts in enumerate(seq)}
    last = {ix[v, ts[-1]] for v,ts in enumerate(seq)}
    dummy = {ix[v, 0] for v in range(n) if not times[v]}
    edges = [(ix[u,t], ix[v,t], False) for t, es in schedule.items() for u,v in es]
    edges += [(ix[v,a],ix[v,b],True) for v,ts in enumerate(seq) for a,b in zip(ts, ts[1:])]
    m = len(nodes)
    adj = [set() for _ in nodes]
    for a,b,_ in edges: adj[a].add(b); adj[b].add(a)
    remaining = set(range(m)); order=[]; bags={}
    while remaining:
        v = min(remaining, key=lambda x:(len(adj[x]),x))
        neigh = sorted(adj[v]); bags[v] = (v, *neigh); order.append(v)
        for a,b in combinations(neigh,2): adj[a].add(b); adj[b].add(a)
        for a in neigh: adj[a].remove(v)
        remaining.remove(v)
    pos = {v:i for i,v in enumerate(order)}
    children = {v:[] for v in range(m)}; roots=[]; local={v:[] for v in range(m)}
    for v in order:
        sep = bags[v][1:]
        if sep:
            p = min(sep, key=pos.__getitem__)
            assert set(sep) <= set(bags[p])
            children[p].append(v)
        else: roots.append(v)
    for a,b,link in edges: local[min((a,b),key=pos.__getitem__)].append((a,b,link))
    tables={}
    for v in order:
        bag=bags[v]; idx={x:i for i,x in enumerate(bag)}
        options=[(3,) if x in dummy else ((1,3) if x in last else (0,1,3)) for x in bag]
        tab={a:0 for a in product(*options)}
        for child in children[v]:
            sep=bags[child][1:]; j=tuple(idx[x] for x in sep)
            sub=tables.pop(child); grouped={}
            for k,c in sub.items(): grouped.setdefault(tuple(BASE[s] for s in k),[]).append((k,c))
            out={}
            for k,c in tab.items():
                for h,d in grouped.get(tuple(BASE[k[i]] for i in j),[]):
                    new=list(k); ok=True
                    for i,s in zip(j,h):
                        t=merge(k[i],s)
                        if t is None: ok=False; break
                        new[i]=t
                    if ok: put(out,tuple(new),c+d)
            tab=out
        for a,b,link in local[v]:
            i,j=idx[a],idx[b]; out={}
            for k,c in tab.items():
                if link:
                    if AFTER[k[i]] == BEFORE[k[j]]: put(out,k,c)
                    continue
                if BEFORE[k[i]] == BEFORE[k[j]]:
                    put(out,k,c); continue
                f,t=(i,j) if BEFORE[k[i]] else (j,i)
                if k[f] == 6: continue
                new=list(k); new[f]=min(5,k[f]+1); put(out,tuple(new),c)
                if new[f]==4 and new[t] in (1,2):
                    new[f]=6; new[t]=2; put(out,tuple(new),c)
            tab=out
        out={}
        for k,c in tab.items():
            if k[0]==1: continue # newly colored event needs incoming witness
            put(out,k[1:],c+(weights[nodes[v][0]] if v in first and BEFORE[k[0]] else 0))
        tables[v]=out
    return sum(tables[v][()] for v in roots)


def time_graph_star(m, edges):
    schedule={t+1:[] for t in range(m)}
    for i,(a,b) in enumerate(edges,1):
        schedule[a+1].append((0,i)); schedule[b+1].append((0,i))
    return schedule


def root_number(m, edges, mandatory=0):
    adj=[0]*m
    for a,b in edges: adj[a]|=1<<b; adj[b]|=1<<a
    maxima=[i for i in range(m) if adj[i] >> (i+1) == 0]
    return min(R.bit_count() for R in range(1<<m)
               if R & mandatory == mandatory and all(R & (adj[i]|1<<i) for i in maxima))


def star_formula(m, edges):
    L=len(edges); seeded=1+L-m+root_number(m,edges)
    # Forbid the designated initially blue leaf e from the removable forest,
    # and forbid all removal times up through its first activation.
    nonseed=inf
    for j,(a,b) in enumerate(edges):
        tau=min(a,b); pref=(1<<(tau+1))-1
        nonseed=min(nonseed,L-m+root_number(m,edges[:j]+edges[j+1:],pref))
    return seeded,min(seeded,nonseed)


def star_test(m, edges):
    L=len(edges); s=time_graph_star(m,edges); n=L+1
    best_c=min(1+len(S) for k in range(L+1) for S in combinations(range(1,n),k)
               if succeeds(n,s,(0,*S)))
    best=oracle(n,s,[1]*n)
    assert (best_c,best)==star_formula(m,edges), (m,edges,best_c,best,star_formula(m,edges))


def main():
    count=0; rng=Random(3112026)
    # All n<=4 two-time temporal schedules, including isolated vertices.
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for masks in product(range(4),repeat=len(pairs)):
            s={t:[e for e,z in zip(pairs,masks) if z>>(t-1)&1] for t in (1,2)}
            w=[rng.randrange(4) for _ in range(n)]
            assert event_opt(n,s,w)==oracle(n,s,w),(n,s,w)
            count+=1
    for _ in range(200):
        n=rng.randrange(1,8); s={t:[] for t in (3,15,1000)}
        for u,v in combinations(range(n),2):
            if rng.random()<0.25:
                s[rng.choice(list(s))].append((u,v))
                if rng.random()<0.2:
                    for t in s:
                        if (u,v) not in s[t] and rng.random()<0.3: s[t].append((u,v))
        w=[rng.randrange(6) for _ in range(n)]
        assert event_opt(n,s,w)==oracle(n,s,w),(n,s,w)
        count+=1
    print('Event-decomposition weighted comparisons:',count,flush=True)
    ct=0
    for m in range(1,6):
        pairs=list(combinations(range(m),2))
        for mask in range(1<<len(pairs)):
            es=[e for i,e in enumerate(pairs) if mask>>i&1]
            star_test(m,es);ct+=1
    for _ in range(120):
        m=rng.randrange(2,8); p=list(combinations(range(m),2)); es=[rng.choice(p) for _ in range(rng.randrange(1,11))]
        star_test(m,es);ct+=1
    print('Exact two-activation star formulas (both center cases):',ct,flush=True)

if __name__=='__main__': main()
