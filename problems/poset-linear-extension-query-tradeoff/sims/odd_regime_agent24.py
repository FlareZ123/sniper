#!/usr/bin/env python3
"""Independent exact regression for polynomial evaluation and full incidence lift.
The proof does not depend on these finite tests. Standard library only.
"""
from itertools import product, combinations
from math import comb


def keys(f, t):
    return tuple(sum(comb(j, k)*f[j]*t**(j-k) for j in range(k,len(f)))
                 for k in range(len(f)))


def lower_orders(fs, q, m):
    s=q*m+1
    kt=[[keys(f,t) for f in fs] for t in range(s)]
    orders=[]
    supports=[[] for _ in fs]
    for t in range(s):
        groups={}
        for v,k in enumerate(kt[t]):
            groups.setdefault(k[0],[]).append(v)
        for y, fiber in groups.items():
            i=len(orders)
            orders.append([v for v in range(len(fs)) if kt[t][v][0]!=y]
                          +sorted(fiber,key=lambda v:kt[t][v][1:]))
            for v in fiber: supports[v].append(i)
    return orders,supports


def after_sets(orders,supports):
    n=len(supports)
    rank=[{v:i for i,v in enumerate(o)} for o in orders]
    return [[frozenset(i for i in supports[v] if rank[i][w]>rank[i][v])
             for w in range(n)] for v in range(n)],rank


def pair_check(q,m,L):
    fs=list(product(range(L),repeat=2*m+1))
    # Direct Taylor comparison, avoiding construction of many redundant orders.
    tables=[[keys(f,t) for t in range(q*m+1)] for f in fs]
    for a,b in combinations(tables,2):
        ab=sum(x[0]==y[0] and x[1:]<y[1:] for x,y in zip(a,b))
        ba=sum(x[0]==y[0] and x[1:]>y[1:] for x,y in zip(a,b))
        assert max(ab,ba)<=m, (q,m,L,a,b,ab,ba)
    return comb(len(fs),2)


def full_check(q,m,n):
    fs=list(product(range(2),repeat=2*m+1))[:n]
    lower,S=lower_orders(fs,q,m)
    A,rank=after_sets(lower,S)
    assert all(len(a)<=m for row in A for a in row)
    edges=list(combinations(range(n),q))
    union={(v,e):frozenset().union(*(A[v][w] for w in e if w!=v))
           for e in edges for v in e}
    # Every edge tie group, at a selected endpoint-order pair, is ordered
    # by decreasing after-set cardinality then by a fixed group key.
    # Equal groups use opposite edge IDs in their first two free orders.
    lifted=[]
    for i,order in enumerate(lower):
        groups={v:[] for v in order}
        for j,e in enumerate(edges):
            v=max(e,key=lambda w:rank[i][w]); groups[v].append(j)
        new=[]
        for v in order:
            new.append(v)
            if i in S[v]:
                def key(j):
                    T=union[v,edges[j]]
                    free=sorted(set(S[v])-T)
                    assert len(free)>=2
                    return -len(T),tuple(sorted(T)), -j if i==free[1] else j
                groups[v].sort(key=key)
            new.extend(n+j for j in groups[v])
        lifted.append({v:j for j,v in enumerate(new)})
    # Query lower vertices with S[v], and edge e with S[min(e)].
    count=0
    for v in range(n+len(edges)):
        Q=S[v] if v<n else S[min(edges[v-n])]
        for w in range(n+len(edges)):
            expected=(w==v or (v<n and w>=n and v in edges[w-n]))
            actual=all(lifted[i][w]>=lifted[i][v] for i in Q)
            assert actual==expected,(q,m,n,v,w)
            count+=1
    return count


if __name__=='__main__':
    pairs=sum(pair_check(q,m,L) for q in range(2,7) for m in range(1,4)
              for L in ([2,3] if m<=2 else [2]))
    checks=sum(full_check(q,m,n) for q in range(2,5) for m in range(1,4)
               for n in range(q+1,min(9,2**(2*m+1))+1))
    print(f'PASS {pairs:,} unordered polynomial pair checks; {checks:,} full query incidences')
