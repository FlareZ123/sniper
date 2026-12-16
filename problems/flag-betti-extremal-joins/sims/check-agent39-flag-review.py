"""Independent exact regression for Beers--Botnan 34/36 and the new boundary.
All graph ranks here use F2; field-independent bounds are in the manuscript.
"""
from functools import lru_cache
from itertools import combinations
from math import comb, isqrt

def rank_caps(a,b):
    return [max((x*y for x in range(1,a+1) for y in range(1,b+1)
                 if x+y-1 <= r), default=0) for r in range(a+b)]

def optimum(a,b):
    caps=rank_caps(a,b)
    pre=sum(e-next(r for r,m in enumerate(caps) if m>=e)
            for e in range(1,a*b+1))
    @lru_cache(None)
    def post(i,j):
        if i==a or j==b:
            return 0
        return max(i*(a-i-1)*(b-j)+post(i+1,j),
                   j*(b-j-1)*(a-i)+post(i,j+1))
    return pre,post(1,1)

def homology_scores(n,order):
    """Independent edge-by-edge triangle boundary reduction, GF(2)."""
    ids={e:k for k,e in enumerate(combinations(range(n),2))}
    parent=list(range(n)); seen=set(); basis={}; graph_rank=0
    def root(x):
        while parent[x]!=x:
            x=parent[x]
        return x
    def add_boundary(v):
        while v:
            p=v.bit_length()-1
            if p in basis: v^=basis[p]
            else: basis[p]=v; return
    def edge(i,j):return (min(i,j),max(i,j))
    for i,j in order:
        e=edge(i,j); assert i!=j and e not in seen
        x,y=root(i),root(j)
        if x!=y: parent[x]=y; graph_rank+=1
        for k in range(n):
            if k not in (i,j) and edge(i,k) in seen and edge(j,k) in seen:
                add_boundary((1<<ids[e])|(1<<ids[edge(i,k)])|(1<<ids[edge(j,k)]))
        seen.add(e)
        yield len(seen)-graph_rank-len(basis)

def witness34():
    a,b=5,7
    order=[(0,a)]; i=j=1
    while i<a or j<b:
        if i<a and i<=j:
            order.extend((i,a+k) for k in range(j)); i+=1
        else:
            order.extend((k,a+j) for k in range(i)); j+=1
    assert len(order)==a*b
    for y in range(1,b-1):order.extend((a+x,a+y) for x in range(y))
    for y in range(1,a):order.extend((x,y) for x in range(y))
    order.extend((a+x,a+b-1) for x in range(b-1))
    assert len(order)==comb(a+b,2)
    scores=list(homology_scores(a+b,order))
    assert sum(scores[:a*b])==370 and sum(scores[a*b:])==150
    return sum(scores)

def beta_complement(n,H):
    E=set(combinations(range(n),2)); H={tuple(sorted(e)) for e in H}
    return list(homology_scores(n,sorted(E-H)))[-1]

def boundary_rank(q):
    return (1+isqrt(1+8*q))//2

def clique(vertices):return set(combinations(vertices,2))

def boundary_witnesses(n):
    b=boundary_rank(n-4); t=boundary_rank(n-5)
    H=clique(range(3))|{(u,v) for u in (3,4) for v in range(u+1,n)}
    assert len(H)==2*n-6 and beta_complement(n,H)==4
    d=n-4-comb(b,2); center=b+1; leaves=list(range(center+1,n))
    H=clique(range(b+1))|{(center,v) for v in leaves}|{(leaves[0],v) for v in leaves[1:d+1]}
    assert len(H)==2*n-6 and beta_complement(n,H)==b
    if n==7:
        H=clique(range(3))|clique(range(3,6))|{(0,6),(3,6)}
        t=3
    else:
        d=n-5-comb(t,2); u=t+1; v=t+2; leaves=list(range(v+1,n))
        H=clique(range(t+1))|{(0,u),(u,v)}|{(v,x) for x in leaves}|{(leaves[0],x) for x in leaves[1:d+1]}
    assert len(H)==2*n-6 and beta_complement(n,H)==t
    return max(4,b),t

if __name__=='__main__':
    assert optimum(5,7)==(370,150)
    assert optimum(6,6)==(395,124)
    assert witness34()==520
    print('Conj.34: exact balanced optimum 519, direct witness 520')
    for n in range(7,31):boundary_witnesses(n)
    print('Boundary: 72 explicit graph witnesses verified, n=7..30')
    import sys
    if '--exhaust7' in sys.argv:
        E=list(combinations(range(7),2)); best=0; count=0
        for H in combinations(E,8):
            best=max(best,beta_complement(7,H)); count+=1
        assert count==comb(21,8) and best==4
        print('Exhaustive seven-vertex boundary:',count,'graphs, maximum',best)
