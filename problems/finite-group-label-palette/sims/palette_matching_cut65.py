#!/usr/bin/env python3
"""Exact diagnostics for the odd matching-cut compression and literal obstruction.
No external dependencies. Tree orientations are a diagnostic of the analytic lemma.
"""
from itertools import product, combinations
from heapq import heapify, heappop, heappush


def tree_from_code(n, code):
    d = [1]*n
    for v in code: d[v] += 1
    leaves = [v for v in range(n) if d[v] == 1]; heapify(leaves)
    E = []
    for v in code:
        u = heappop(leaves); E.append((u,v)); d[v] -= 1
        if d[v] == 1: heappush(leaves,v)
    E.append(tuple(leaves)); return E


def comp(adj, start, forbidden):
    seen={start}; q=[start]
    for u in q:
        for v in adj[u]:
            if v!=forbidden and v not in seen: seen.add(v); q.append(v)
    return seen


def tree_test():
    count=0
    for n in range(2,7):
        for code in product(range(n),repeat=n-2):
            E=tree_from_code(n,code); a=[[] for _ in range(n)]
            for u,v in E: a[u].append(v); a[v].append(u)
            masks=[[sum(1<<w for w in comp(a,v,u)) for v in a[u]] for u in range(n)]
            for m in range(1,1<<n):
                k=m.bit_count()
                if k%2==0: continue
                out=[sum((m&b).bit_count()%2 for b in masks[u]) for u in range(n)]
                assert sum(out)==n-1
                assert all(out[u]%2==(1-(m>>u&1)) for u in range(n))
                active=sum(bool(out[u]) for u in range(n) if m>>u&1)
                assert 2*active+1<=k; count+=1
    return count


def branch_test():
    # roots 0,1, terminals 2,3, interior center 4, leaf 5;
    # the two external pairs are 6,7 and 8,9. Optional third pair 10,11.
    count=0
    for extra in (0,1):
        E=[(0,2),(2,4),(4,3),(4,5),(3,1),(2,6),(6,7),(7,5),
           (5,8),(8,9),(9,3)]
        if extra: E += [(4,10),(10,11),(11,4)]
        n=10+2*extra; d=[0]*n
        for u,v in E: d[u]+=1; d[v]+=1
        assert d[2]==d[3]==3 and all(d[u]%2 for u in range(2,6))
        # Enumerate all branch labels. Keep proper middle comparisons on
        # K-internal edges and literal proper comparisons on external pairs.
        responses={}
        for mask in range(1<<len(E)):
            W=[0]*n
            for j,(u,v) in enumerate(E):
                label=1+2*(mask>>j&1); W[u]+=label; W[v]+=label
            if any(W[u]%4==W[v]%4 for u,v in E if 2<=u<6 and 2<=v<6): continue
            if any(W[u]%8==W[v]%8 for u,v in E if u>=6 and v>=6): continue
            z0=mask&1; z1=mask>>4&1
            assert z0^z1==1
            responses.setdefault((z0,z1),set()).add((W[2]%8,W[3]%8))
        for c0,f0,f1,a0,a1 in product(range(2),repeat=5):
            if f0==f1: continue
            W0=(6+(-1)**c0*(2*f0-1)+4*a0)%8
            W1=(6+(-1)**c0*(2*f1-1)+4*a1)%8
            for aligned in (0,1):
                z0=(f0 if aligned else 1-f0)^c0; z1=z0^1
                ok=any(x!=W0 and y!=W1 for x,y in responses[z0,z1])
                assert ok==(not aligned or (a0,a1)!=(0,0)); count+=1
    return count


def shore(core, colors):
    n=len(colors); E=[]; ports=[]; c=list(colors)
    for u,v in core:
        if c[u]!=c[v]: E.append((u,v))
        else:
            w=len(c); c.append(1-c[u]); ports.append(w)
            E.extend([(u,w),(v,w)])
    assert all(c[u]!=c[v] for u,v in E)
    return E,ports,c


def fixture(core,colors):
    E,P,c=shore(core,colors); N=len(c); q=len(P)
    assert len(colors)%4==0 and q>=3 and q%2==1 and len(E)%2==1
    M=E+[(u+N,v+N) for u,v in E]+[(u,u+N) for u in P]
    d=[0]*(2*N)
    for u,v in M: d[u]+=1; d[v]+=1
    assert set(d)=={3}
    # Check every cut of size <=2 by deletion of at most two edges.
    for k in (0,1,2):
        for gone in combinations(range(len(M)),k):
            a=[[] for _ in d]
            for i,(u,v) in enumerate(M):
                if i not in gone: a[u].append(v);a[v].append(u)
            assert len(comp(a,0,-1))==len(d)
    return 2*N,q


def family_test():
    cases=[]
    cases.append(fixture(list(combinations(range(4),2)),[0,0,0,1]))
    for t in range(2,6):
        L=2*t; core=[(j*L+i,j*L+(i+1)%L) for j in range(2) for i in range(L)]
        core += [(i,L+i) for i in range(L)]
        base=[(i+j)%2 for j in range(2) for i in range(L)]
        independent=[i for i,b in enumerate(base) if b==0]
        for h in range(1,min(6,len(independent)+1),2):
            c=base.copy()
            for i in independent[:h]: c[i]^=1
            cases.append(fixture(core,c))
    return cases


if __name__=='__main__':
    print('marked tree profiles:',tree_test())
    print('literal branch responses:',branch_test())
    print('cubic fixtures (roots, matching size):',family_test())
