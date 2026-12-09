#!/usr/bin/env python3
"""Exact finite diagnostics for bounded-degree fort hardness; proof is analytic."""
from itertools import product, combinations
from collections import deque


def matrix(n, clauses):
    # Column 0 is x; rails and selectors are disjoint blocks.
    rows = []
    def rail(lit):
        i, truth = lit
        a = 1 + 4*i + (0 if truth else 2)
        return (a, a+1)
    for i in range(n):
        t, f = rail((i, True)), rail((i, False))
        rows += [t, f, (0, t[0], f[0])]
    for j, clause in enumerate(clauses):
        s, p1, q, p2, p3 = range(1+4*n+5*j, 1+4*n+5*(j+1))
        rows += [(0,s), (s,p1,q), (q,p2,p3)]
        for a,p in enumerate((p1,p2,p3)):
            rows.append((p,)+rail(clause[a]))
            for i,truth in clause[:a]:
                rows.append((p,)+rail((i,not truth)))
    return 1+4*n+5*len(clauses), rows


def minimal_stopping(n, rows):
    masks = [sum(1<<v for v in r) for r in rows]
    out = []
    for s in range(1,1<<n):
        if any(s & t == t for t in out):
            continue
        if all((s & r).bit_count()!=1 for r in masks):
            out.append(s)
    return out


def expand(n, rows):
    blocks = [[] for _ in range(n)]
    expanded = []
    p = 0
    mark = None
    for r in rows:
        for _ in range(3):
            rr = []
            for c in r:
                blocks[c].append(p)
                if c == 0 and len(r) == 2 and mark is None:
                    mark = p
                rr.append(p)
                p += 1
            expanded.append(tuple(rr))
    for block in blocks:
        assert len(block)>=3
        expanded += list(zip(block,block[1:]+block[:1]))
    return p, expanded, blocks, mark


def graph(n, rows):
    a = [set() for _ in range(n+2*len(rows))]
    for j,r in enumerate(rows):
        for v in (n+2*j,n+2*j+1):
            for c in r:
                a[v].add(c); a[c].add(v)
    return a


def fort(a, f):
    return bool(f) and all(len(a[v]&f)!=1 for v in range(len(a)) if v not in f)


def forces(a, white):
    white=set(white)
    degree=[len(ns&white) for ns in a]
    q=deque(v for v in range(len(a)) if v not in white and degree[v]==1)
    while q:
        v=q.popleft()
        if v in white or degree[v]!=1: continue
        w=next(u for u in a[v] if u in white)
        white.remove(w)
        for u in a[w]:
            degree[u]-=1
            if u not in white and degree[u]==1: q.append(u)
        if degree[w]==1: q.append(w)
    return not white


def connected(a, omit):
    seen={next(v for v in range(len(a)) if v!=omit)}
    q=list(seen)
    for v in q:
        for w in a[v]:
            if w!=omit and w not in seen:
                seen.add(w); q.append(w)
    return len(seen)==len(a)-(omit is not None)


def clone(n, rows, x):
    return n+1, [r+(n,) if x in r else r for r in rows]


def all_minimal_forts(a):
    ans=[]
    for mask in range(1,1<<len(a)):
        f={v for v in range(len(a)) if mask>>v&1}
        if not any(t<=f for t in ans) and fort(a,f):
            ans.append(f)
    return ans


def run():
    formulas=graphs=certs=deletions=clone_cases=0
    for n,m in ((1,1),(1,2),(2,1)):
        literals=list(product(range(n),(False,True)))
        clauses=list(product(literals,repeat=3))
        for phi in product(clauses,repeat=m):
            c, rows=matrix(n,phi)
            fs=minimal_stopping(c,rows)
            sat=sum(all(any(assignment[i]==truth for i,truth in cl) for cl in phi)
                    for assignment in product((False,True),repeat=n))
            assert len(fs)==n+sat and sum(s&1 for s in fs)==sat
            p,rr,blocks,x=expand(c,rows)
            assert x is not None and all(len(r)==2 for r in rr if x in r)
            a=graph(p,rr)
            pp,rrp=clone(p,rr,x); ap=graph(pp,rrp)
            for g,d in ((a,p),(ap,pp)):
                assert all(len(ns)==6 for ns in g[:d])
                assert set(map(len,g[d:]))=={2,3}
                assert connected(g,None)
                for v in range(len(g)):
                    assert connected(g,v); deletions+=1
                graphs+=1
            for s in fs:
                f={v for i,b in enumerate(blocks) if s>>i&1 for v in b}
                candidates=[(a,f),(ap,f)]
                if x in f: candidates.append((ap,(f-{x})|{p}))
                for g,t in candidates:
                    assert fort(g,t)
                    for v in t:
                        assert forces(g,t-{v}); certs+=1
            assert fort(ap,{x,p}) and all(forces(ap,{v}) for v in (x,p))
            formulas+=1
    # Exhaustively check the two-query clone identity on tiny matrices, using
    # the graph fort definition rather than the stopping-set proof.
    for n in (2,3):
        possible=list(combinations(range(n),2))+list(combinations(range(n),3))
        for k in (1,2,3):
            for rows in combinations(possible,k):
                if set().union(*map(set,rows))!=set(range(n)): continue
                a=graph(n,rows); f=all_minimal_forts(a)
                for x in range(n):
                    pp,rrp=clone(n,rows,x); ap=graph(pp,rrp)
                    fp=all_minimal_forts(ap)
                    assert len(fp)-len(f)-1==sum(x in t for t in f)
                    clone_cases+=1
    print(f'PASS formulas={formulas} graphs={graphs} vertex_deletions={deletions} pivotal_certificates={certs} exact_clone_cases={clone_cases}')


if __name__=='__main__': run()
