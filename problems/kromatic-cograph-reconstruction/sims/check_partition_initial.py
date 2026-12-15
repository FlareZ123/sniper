"""Literal weighted expansion and partition-polynomial diagnostics, standard library.
All identities checked with integer arithmetic; these tests illustrate the analytic theorems.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb
import random


def graph(n, edges):
    E={tuple(sorted(e)) for e in edges}
    return tuple(sum(1<<j for j in range(n) if j!=i and tuple(sorted((i,j))) in E) for i in range(n))


def independent_sets(adj):
    N=len(adj)
    return [s for s in range(1,1<<N) if all(not (adj[v]&s) for v in range(N) if s>>v&1)]


def multipartite(sizes):
    labels=[i for i,n in enumerate(sizes) for _ in range(n)]
    return graph(len(labels),((i,j) for i,j in combinations(range(len(labels)),2) if labels[i]!=labels[j]))


def union(*graphs):
    result=[]
    for g in graphs:
        shift=len(result)
        result.extend(m<<shift for m in g)
    return tuple(result)


def partitions(adj):
    N=len(adj); blocks=independent_sets(adj); d=max(s.bit_count() for s in blocks)
    byv=[[s for s in blocks if s>>v&1] for v in range(N)]
    @lru_cache(None)
    def dp(mask):
        if not mask: return {(0,)*d:1}
        v=(mask&-mask).bit_length()-1
        out=Counter()
        for s in byv[v]:
            if s&mask==s:
                j=s.bit_count()-1
                for p,c in dp(mask^s).items():
                    q=list(p);q[j]+=1;out[tuple(q)]+=c
        return dict(out)
    return d,blocks,dp((1<<N)-1)


def weight(p): return sum((i+1)*v for i,v in enumerate(p))


def literal_initial(adj):
    N=len(adj); d,blocks,P=partitions(adj)
    # Sum literal induced-profile monomials after x=t-1, z_j=1+(-1)^j s_j.
    # Retain ALL terms of weight <= N, so cancellation below N is checked.
    out=Counter()
    for S in range(1<<N):
        n=S.bit_count(); c=[0]*(d+1)
        for B in blocks:
            if B&S==B: c[B.bit_count()]+=1
        def rec(j,p,w,coef):
            if j>d:
                for r in range(min(n,N-w)+1):
                    q=(r,)+tuple(p)
                    out[q]+=coef*comb(n,r)*(-1)**(n-r)
                return
            for k in range(min(c[j],(N-w)//j)+1):
                rec(j+1,p+[k],w+j*k,coef*comb(c[j],k)*(-1)**(j*k))
        rec(2,[],0,1)
    out={p:c for p,c in out.items() if c}
    assert all(weight(p)==N for p in out)
    assert out==P, (adj,out,P)


def add(p,q):
    r=Counter(p);r.update(q);return {a:c for a,c in r.items() if c}


def mul(p,q):
    out=Counter()
    for a,c in p.items():
        for b,e in q.items(): out[tuple(x+y for x,y in zip(a,b))]+=c*e
    return {a:c for a,c in out.items() if c}


def power(p,k,d):
    out={(0,)*d:1}
    for _ in range(k): out=mul(out,p)
    return out


def extend(p,d): return {a+(0,)*(d-len(a)):c for a,c in p.items()}


def bell(n,d): return extend(partitions(graph(n,[]))[2],d)


def diff(P,j):
    return {p[:j]+(p[j]-1,)+p[j+1:]:c*p[j] for p,c in P.items() if p[j]}


def mod_bell(P,s,d):
    # B_s is monic linear in variable s_s, so substitute its unique root.
    root={p:-c for p,c in bell(s,d).items() if p[s-1]==0}
    maxpow=max((p[s-1] for p in P),default=0)
    powers=[power(root,k,d) for k in range(maxpow+1)]
    out={}
    for p,c in P.items():
        p0=p[:s-1]+(0,)+p[s:]
        out=add(out,mul({p0:c},powers[p[s-1]]))
    return out


def multipartite_padding(sizes,k):
    adj=union(multipartite(sizes),graph(k,[])); d,_,P=partitions(adj)
    b=max(sizes); m=Counter(sizes); assert k>=max(m.values()) and d==b+k
    assert max(p[-1] for p in P)==1
    expected={(0,)*d:m[b]}
    for s,count in m.items(): expected=mul(expected,power(bell(s,d),count-(s==b),d))
    assert diff(P,d-1)==expected
    A={p:c for p,c in P.items() if p[-1]==0}
    for s,count in m.items():
        r=count-(s==b)
        if r==0: continue
        j=d-r
        assert j>s
        assert mod_bell(expected,s,d)=={}
        assert mod_bell(diff(A,j-1),s,d), (sizes,k,s)
    print('multipartite derivative:',sizes,'isolates',k,'profiles',len(P))


def partition_criterion(adj):
    N=len(adj);d,blocks,P=partitions(adj);top=[S for S in blocks if S.bit_count()==d]
    assert all(S&T for S in top for T in top)
    # Largest independent block in any top-set complement.
    ell=max((B.bit_count() for S in top for B in blocks if not S&B),default=0)
    L=diff(P,d-1); A={p:c for p,c in P.items() if not p[-1]}
    assert max(p[-1] for p in P)==1
    assert all(not any(p[ell:]) for p in L)
    assert any(not any(p[:ell]) for p in A)
    print('linear top + high-only partition:',N,d,ell,'profiles',len(P))


if __name__=='__main__':
    tests=0
    for n in range(1,6):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            literal_initial(graph(n,(e for i,e in enumerate(edges) if mask>>i&1)))
            tests+=1
    rng=random.Random(64)
    for _ in range(48):
        n=6;literal_initial(graph(n,(e for e in combinations(range(n),2) if rng.randrange(2))))
        tests+=1
    print('literal weight/cancellation identities:',tests)
    for sizes,k in [((1,2),1),((2,3),1),((1,2,3),1),((1,1,2),2),((1,2,2),2),
                    ((1,1,2,2),2),((2,2,3,3),2),((3,3),2),((1,1,1),3)]:
        multipartite_padding(sizes,k)
    # Two and three unbalanced bipartite components; three unbalanced tripartite components.
    for groups in [((1,2),(2,3)),((2,4),(1,3),(1,2)),((1,1,2),(1,1,2),(1,1,3))]:
        partition_criterion(union(*(multipartite(s) for s in groups)))
    # Arbitrary nonmultipartite graph: P4, C5, and a disconnected graph, padded to the coloring bound.
    partition_criterion(union(graph(4,[(0,1),(1,2),(2,3)]),graph(2,[])))
    partition_criterion(union(graph(5,[(i,(i+1)%5) for i in range(5)]),graph(4,[])))
    partition_criterion(union(graph(4,[(0,1),(2,3)]),graph(2,[])))
    print('PASS: all partition initial form diagnostics')
