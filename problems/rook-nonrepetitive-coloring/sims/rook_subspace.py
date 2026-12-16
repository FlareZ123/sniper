#!/usr/bin/env python3
"""Finite construction and direct paired-state check for XOR-coset coloring."""
import random
from collections import defaultdict, Counter

def choose(k,seed):
    n=1<<k; rng=random.Random(seed)
    label={w:rng.choice([p for p in range(k) if w>>p&1]) for w in range(1,n)}
    spaces=[]
    for z in range(n):
        ds=[d for d in range(1,n) if not d&z and label[z^d]==d.bit_length()-1]
        D=set(ds); W={0}
        rng.shuffle(ds)
        for d in ds:
            if d not in W and all((d^v) in D for v in W):
                W |= {d^v for v in W}
        assert all(not(d&z) and label[z^d]==d.bit_length()-1 for d in W if d)
        assert all(a^b in W for a in W for b in W)
        spaces.append(W)
    return label,spaces

def coloring(k,spaces):
    n=1<<k
    return [(r^c,min(r^v for v in spaces[r^c])) for r in range(n) for c in range(n)]

def check_stroll(k,col):
    # Independently build synchronized adjacency components.
    n=1<<k; groups=defaultdict(list)
    for u,a in enumerate(col):groups[a].append(u)
    adj=[set(range(u//n*n,(u//n+1)*n))|set(range(u%n,n*n,n)) for u in range(n*n)]
    for u in range(n*n):adj[u].discard(u)
    states={(u,v) for vs in groups.values() for u in vs for v in vs if u!=v}
    todo=set(states); ncomp=0
    while todo:
        q=[todo.pop()]; rows=[set(),set()]; cols=[set(),set()]
        while q:
            u,v=q.pop()
            rows[0].add(u//n); rows[1].add(v//n); cols[0].add(u%n); cols[1].add(v%n)
            for uu in adj[u]:
                for vv in groups[col[uu]]:
                    if vv in adj[v] and (uu,vv) in todo:
                        todo.remove((uu,vv));q.append((uu,vv))
        assert not rows[0]&rows[1] and not cols[0]&cols[1]
        ncomp+=1
    return len(states),ncomp

if __name__=='__main__':
    for k in range(1,8):
        label,spaces=choose(k,271828)
        col=coloring(k,spaces); n=1<<k
        assert len(set(col))==sum(n//len(W) for W in spaces)
        assert all(len(set(col[r*n:(r+1)*n]))==n for r in range(n))
        assert all(len(set(col[c::n]))==n for c in range(n))
        result=check_stroll(k,col) if k<=6 else None
        print(k,n,len(set(col)),dict(sorted(Counter(len(W) for W in spaces).items())),result,flush=True)
