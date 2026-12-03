"""Constructive all-anchored marked alpha<=3 / unmarked alpha<=4.
Standard library; graph adjacency stored as bitmasks; exact independent sets
only used to locate the triple or validate the hypothesis in diagnostics.
"""
from itertools import combinations
import random


def indices(mask):
    while mask:
        l = mask & -mask
        yield l.bit_length()-1
        mask ^= l


def independent(adj, vertices, size):
    if size == 0:
        return ()
    if vertices.bit_count() < size:
        return None
    while vertices:
        l = vertices & -vertices
        v = l.bit_length()-1
        vertices ^= l
        rest = independent(adj, vertices & ~adj[v], size-1)
        if rest is not None:
            return (v,)+rest
    return None


def two(adj, col, W):
    vs = list(indices(W)); colors = set(col[v] for v in vs)
    if len(colors) <= 2:
        return set(), colors
    for a,b in combinations(vs,2):
        if col[a]!=col[b] and not (adj[a]>>b)&1:
            return {a,b},set()
    a,b = next((a,b) for a,b in combinations(vs,2) if col[a]!=col[b])
    return {a,b},set()


def marked_three(adj, col, Y, mark):
    W = Y & ~sum(1<<v for v in indices(Y) if col[v]==mark)
    vs = list(indices(W)); colors = set(col[v] for v in vs)
    if len(colors)<=2:
        return set(), colors|{mark}, 'few'
    I = independent(adj,W,3)
    if I is None:
        R,Q=two(adj,col,W)
        return R,Q|{mark},'small'
    for a,b,c in combinations(vs,3):
        if len({col[a],col[b],col[c]})==3 and not ((adj[a]>>b)&1 or (adj[a]>>c)&1 or (adj[b]>>c)&1):
            return {a,b,c},set(),'rainbow'
    cs = {col[v] for v in I}
    if len(cs)==2:
        a1,a2 = [v for v in I if sum(col[w]==col[v] for w in I)==2]
        b = next(v for v in I if col[v]!=col[a1])
        E=[v for v in vs if col[v] not in cs]
        B=[v for v in vs if col[v]==col[b]]
        for c in E:
            if sum((adj[c]>>v)&1 for v in I)>=2:
                return set(I)|{c},set(),'two-join'
        for c in E:
            for b2 in B:
                if not (adj[c]>>b2)&1:
                    return {a1,a2,c,b2},set(),'two-exchange'
        return {b,E[0]},{mark,col[a1]},'two-complete'
    assert len(cs)==1
    a=I[0]; E=[v for v in vs if col[v]!=col[a]]
    for c in E:
        if all((adj[c]>>v)&1 for v in I):
            return set(I)|{c},set(),'one-join'
    for c,d in combinations(E,2):
        if col[c]==col[d] or (adj[c]>>d)&1:
            continue
        C={v for v in I if (adj[c]>>v)&1}
        D={v for v in I if (adj[d]>>v)&1}
        assert C and D and C|D==set(I)
        if C&D:
            return set(I)|{c,d},set(),'one-overlap'
        if len(C)==1:
            c,d,C,D=d,c,D,C
        assert len(C)==2
        return C|{c,d},set(),'one-split'
    c,d=next((c,d) for c,d in combinations(E,2) if col[c]!=col[d])
    return {c,d},{mark,col[a]},'one-complete'


def check(adj,col,Y,R,Q,limit,mark=None):
    covered=0
    for v in R:
        covered |= adj[v]|(1<<v)
    for v in indices(Y):
        if col[v] in Q:
            covered |= 1<<v
    assert Y&~covered==0,(adj,col,Y,R,Q,'domination')
    colors={col[v] for v in R}
    if mark is not None:
        assert mark in Q or mark not in colors
    n=len(col); T=R|{n+c for c in Q}; remaining=set(T); cc=0
    while remaining:
        stack=[remaining.pop()];cc+=1
        while stack:
            v=stack.pop()
            if v<n:
                ns={w for w in remaining if (w<n and (adj[v]>>w)&1) or (w>=n and col[v]==w-n)}
            else:
                ns={w for w in remaining if w<n and col[w]==v-n}
            remaining-=ns;stack.extend(ns)
    g=len(R)+cc-len(colors-Q)
    assert g<=limit,(adj,col,Y,R,Q,g,limit)
    return g


def unmarked_four(adj,col,Y):
    if not Y:
        return set(),set(),'empty'
    a=next(indices(Y)); W=Y&~(adj[a]|(1<<a))
    R,Q,tag=marked_three(adj,col,W,col[a]); return R|{a},Q,tag


def run():
    rng=random.Random(381203); counts={}; n3=n4=0
    for _ in range(50000):
        n=rng.randrange(1,17); m=rng.randrange(1,min(n+2,8)); p=rng.choice([.22,.35,.5,.65,.8,.93]); adj=[0]*n
        for i,j in combinations(range(n),2):
            if rng.random()<p:
                adj[i]|=1<<j;adj[j]|=1<<i
        col=[rng.randrange(m) for _ in range(n)]; Y=(1<<n)-1
        if independent(adj,Y,4) is None:
            for mark in range(m):
                R,Q,tag=marked_three(adj,col,Y,mark)
                check(adj,col,Y,R,Q,3,mark);counts[tag]=counts.get(tag,0)+1;n3+=1
        if independent(adj,Y,5) is None:
            R,Q,tag=unmarked_four(adj,col,Y)
            check(adj,col,Y,R,Q,4);n4+=1
    print('seed=381203', 'marked',n3,'unmarked',n4,'branches',sorted(counts.items()))


if __name__=='__main__': run()
