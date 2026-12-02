#!/usr/bin/env python3
"""Finite diagnostics for the analytic 3-connected (6,3)-biregular reduction."""
from itertools import product, combinations
from collections import Counter, deque
from bounded_degree_forts_agent43 import matrix, minimal_stopping, graph, fort, forces
import sys

# A,B,C,D,E,F,G,H = 0,...,7. Ports A,B,C have incidence two.
GUARD = ((0,5,7),(0,1,2),(1,4,7),(3,6,7),(2,4,5),(3,5,6),(3,4,6))
GUARD_MIN = {72,184,240}


def reachable(a, starts, removed):
    seen=set(starts)-set(removed)
    q=list(seen)
    for v in q:
        for w in a[v]:
            if w not in removed and w not in seen:
                seen.add(w); q.append(w)
    return seen


def check_guard():
    assert set(minimal_stopping(8,GUARD))==GUARD_MIN
    assert Counter(v for r in GUARD for v in r)=={0:2,1:2,2:2,3:3,4:3,5:3,6:3,7:3}
    a=graph(8,GUARD)
    tests=0
    for k in (0,1,2):
        for rem in combinations(range(len(a)),k):
            assert len(reachable(a,range(3),set(rem)))==len(a)-k
            tests+=1
    assert len(reachable(a,[0],set()))==len(a)
    return tests


def cubic(d):
    # At least 3d distinct edges, edge count divisible by 3.
    if d<=2:
        return 4,list(combinations(range(4),2))
    e=[]
    for i in range(d):
        e.extend(((i,(i+1)%d),(d+i,d+(i+1)%d),(i,d+i)))
    return 2*d,e


def expand(n, rows):
    ports=[[] for _ in range(n)]
    p=0; rr=[]
    for r in rows:
        for _ in range(3):
            out=[]
            for i in r:
                ports[i].append(p);out.append(p);p+=1
            rr.append(tuple(out))
    blocks=[b[:] for b in ports]
    for i,b in enumerate(ports):
        assert len(b)%3==0
        nn,edges=cubic(len(b)//3)
        blocks[i].extend(range(p,p+nn))
        for j,(u,v) in enumerate(edges):
            if j<len(b): rr.extend(((p+u,b[j]),(b[j],p+v)))
            else: rr.append((p+u,p+v))
        p+=nn
    assert Counter(v for r in rr for v in r)=={v:3 for v in range(p)}
    binary=[i for i,r in enumerate(rr) if len(r)==2]
    assert len(binary)%3==0
    guards=[]
    for j in range(0,len(binary),3):
        for i,k in enumerate(binary[j:j+3]): rr[k]=rr[k]+(p+i,)
        rr.extend(tuple(p+u for u in r) for r in GUARD)
        guards.append(p);p+=8
    assert all(len(r)==3 for r in rr)
    assert Counter(v for r in rr for v in r)=={v:3 for v in range(p)}
    assert len(rr)==p
    return p,rr,blocks,guards


def no_articulation_after(a,omit):
    # Lowlink test in G-omit, iterative DFS (no recursion limit dependency).
    n=len(a);root=0 if omit!=0 else 1
    tin=[-1]*n; low=[0]*n; parent=[-1]*n
    tin[root]=low[root]=0; seen=1; child=0
    stack=[(root,iter(a[root]))]
    while stack:
        v,neigh=stack[-1]
        try: w=next(neigh)
        except StopIteration:
            stack.pop();p=parent[v]
            if p>=0:
                low[p]=min(low[p],low[v])
                if parent[p]>=0 and low[v]>=tin[p]:return False
            continue
        if w==omit or w==parent[v]:continue
        if tin[w]<0:
            if v==root:child+=1
            parent[w]=v;tin[w]=low[w]=seen;seen+=1
            stack.append((w,iter(a[w])))
        else:low[v]=min(low[v],tin[w])
    return child<=1 and seen==n-(omit>=0)


def sparse_fort(a, white):
    return bool(white) and all(t!=1 for v,t in Counter(w for u in white for w in a[u] if w not in white).items())


def sparse_forces(a, white):
    white=set(white)
    counts=Counter(v for w in white for v in a[w])
    q=deque(v for v,d in counts.items() if d==1 and v not in white)
    while q:
        v=q.popleft()
        if counts[v]!=1 or v in white:continue
        w=next(u for u in a[v] if u in white)
        white.remove(w)
        for u in a[w]:
            counts[u]-=1
            if counts[u]==1 and u not in white:q.append(u)
        if counts[w]==1:q.append(w)
    return not white


def run(full=False):
    checks=check_guard(); formulas=graphs=certs=local_certs=conn=0; maxv=0
    for n,m in ((1,1),(1,2),(2,1)):
        literals=list(product(range(n),(False,True)))
        for phi in product(list(product(literals,repeat=3)),repeat=m):
            c,rr=matrix(n,phi);fs=minimal_stopping(c,rr)
            p,rows,blocks,guards=expand(c,rr); a=graph(p,rows)
            assert len(a)==3*p
            assert all(len(ns)==6 for ns in a[:p]) and all(len(ns)==3 for ns in a[p:])
            maxv=max(maxv,len(a));graphs+=1
            # Exact three-connectivity test on a representative of every size
            # class, and all 136 graphs with --full (may be expensive).
            if full or formulas in (0,8,72):
                for v in range(-1,len(a)):
                    assert no_articulation_after(a,v);conn+=1
            else:
                assert no_articulation_after(a,-1);conn+=1
            for s in fs:
                f={v for i,b in enumerate(blocks) if s>>i&1 for v in b}
                assert sparse_fort(a,f)
                for v in (f if full or formulas in (0,8,72) else [min(f)]):
                    assert sparse_forces(a,f-{v});certs+=1
            for offset in guards:
                for s in GUARD_MIN:
                    f={offset+i for i in range(8) if s>>i&1}
                    assert sparse_fort(a,f)
                    # All minimality certificates on representative graphs;
                    # guard theorem itself is independently exhaustively checked.
                    if full or formulas in (0,8,72):
                        for v in f:
                            assert sparse_forces(a,f-{v});local_certs+=1
            formulas+=1
            if formulas in (8,72,136):print(f"checked {formulas} formulas",flush=True)
    print(f'PASS guard_deletion_sets={checks} formulas={formulas} graphs={graphs} max_order={maxv} connectivity_tests={conn} lifted_pivotal_certificates={certs} guard_pivotal_certificates={local_certs}')

if __name__=='__main__':run('--full' in sys.argv)
