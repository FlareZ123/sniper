#!/usr/bin/env python3
"""Exact rank-profile exclusion for seven injective maps, dimension four.
No field enumeration: every test is a necessary integer-rank condition
proved in seven-map-dimension-four-agent40.md. Python 3 standard library.
"""
from itertools import combinations
from collections import Counter

N=7
V=range(N)
EDGES=list(combinations(V,2))
TRIPLES=list(combinations(V,3))
QUADS=list(combinations(V,4))
PATTERNS=((2,2,2,1,0,0,0),(2,2,1,1,1,0,0),
          (2,1,1,1,1,1,0),(1,1,1,1,1,1,1))


def profiles(d):
    """One fixed ordering of d; enumerate all nonnegative e with
    row sums 4d and 1 <= r_ij=3-d_i-d_j+e_ij <= 4."""
    r=[[0]*N for _ in V]
    lo=[[max(0,d[i]+d[j]-2) for j in V] for i in V]
    hi=[[min(4*d[i],4*d[j],1+d[i]+d[j]) for j in V] for i in V]
    rem=[4*x for x in d]

    def visit(i):
        if i==N:
            yield [x[:] for x in r]
            return

        def row(j,s):
            if j==N:
                if s==0:
                    yield from visit(i+1)
                return
            for e in range(lo[i][j],min(hi[i][j],rem[j],s)+1):
                rem[j]-=e
                r[i][j]=r[j][i]=3-d[i]-d[j]+e
                yield from row(j+1,s-e)
                rem[j]+=e
        # All edges from earlier vertices already assigned. The row recursion
        # assigns every later edge exactly once, with exact residual degree.
        yield from row(i+1,rem[i])
    yield from visit(0)


def reason(r):
    assert sum(r[i][j] for i,j in EDGES)==35
    totals={t:sum(r[i][j] for i,j in combinations(t,2)) for t in TRIPLES}
    if min(totals.values())<4:
        return 'triangle'
    if any(sum(r[i][j] for i,j in combinations(t,2))<9 for t in QUADS):
        return 'four-set'
    def tight(i,j,k):
        return r[i][j]+r[i][k]+r[j][k]==4
    for i in V:
        nei=[j for j in V if i!=j]
        for m in range(3,7):
            for T in combinations(nei,m):
                if sum(r[i][j] for j in T)>4 and all(tight(i,j,k) for j,k in combinations(T,2)):
                    return 'star'
    E={e for t,v in totals.items() if v==4 for e in combinations(t,2)}
    def forced(i,j):
        return tuple(sorted((i,j))) in E
    def gram(T):
        vals=[r[i][j] for i,j in combinations(T,2)]
        return all(x in (2,3) for x in vals) and vals.count(3)<=1
    par=[None]*N
    for i in V:
        if par[i] is not None:
            continue
        par[i]=0; todo=[i]
        while todo:
            u=todo.pop()
            for v in V:
                if not forced(u,v):
                    continue
                p=par[u]^(r[u][v]%2)
                if par[v] is None:
                    par[v]=p; todo.append(v)
                elif par[v]!=p:
                    return 'determinant parity'
    for i in V:
        S=[k for k in V if r[i][k]==1 and forced(i,k)]
        if any(gram(T) for T in combinations(S,5)):
            return 'five-leaf Gram'
        for j in V:
            if i==j:
                continue
            if r[i][j]!=4 and any(gram(T) for T in combinations([k for k in S if r[j][k]==1],3)):
                return 'common-neighbor rigidity'
            if r[i][j]!=2 or not forced(i,j):
                continue
            for m in range(3,len(S)+1):
                for T in combinations(S,m):
                    if not gram(T):
                        continue
                    n1=sum(r[j][k]==1 for k in T)
                    n2=sum(r[j][k]==2 for k in T)
                    if 2*n1+n2>4:
                        return 'rank-two inclusion budget'
                    if m==3 and n1==1 and n2==2 and all(r[x][y]==2 for x,y in combinations(T,2)):
                        return 'orthogonal three-leaf obstruction'
    return 'SURVIVES'


def main():
    total=Counter()
    expected=(3,29,760,90495)
    for d,exp in zip(PATTERNS,expected):
        count=Counter()
        for r in profiles(d):
            count[reason(r)]+=1
        assert sum(count.values())==exp,(d,count)
        assert not count['SURVIVES'],(d,count)
        total.update(count)
        print(d,dict(sorted(count.items())))
    print('PASS',sum(total.values()),'profiles:',dict(sorted(total.items())))

if __name__=='__main__':main()
