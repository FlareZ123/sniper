"""Exact finite certificates for bull+K1 and disjoint-union paw port."""
from itertools import combinations, permutations
B=((0,1),(0,2),(1,2),(0,3),(1,4))
P={k:list(combinations(range(k),2)) for k in (5,6)}
H={k:{sum(1<<P[k].index(tuple(sorted((p[i],p[j])))) for i,j in B)
      for p in permutations(range(k),5)} for k in P}
DATA={
 24:({1,5,6,7,8,11,12},[
 (0,1,2,3,7,8),(0,1,2,6,8,16),(0,1,3,5,6,11),
 (0,1,4,6,8,12),(0,1,2,5,6,13),(0,1,2,6,8,14),
 (0,1,2,3,7,8),(0,3,4,8,11,16),(0,1,2,4,9,17),
 (0,1,6,8,10,17),(0,1,2,6,11,18),(0,1,2,8,12,20)]),
 36:({1,3,6,11,12,13,15},[
 (0,1,2,4,13,25),(0,2,1,3,6,15),(0,3,5,6,18,30),
 (0,4,1,2,7,25),(0,5,1,11,12,23),(0,6,2,3,15,27),
 (0,7,1,2,4,13),(0,8,1,11,12,35),(0,9,1,3,18,24),
 (0,10,1,2,12,13),(0,11,1,3,12,24),(0,12,2,3,15,27),
 (0,13,1,2,7,25),(0,14,1,2,8,26),(0,15,5,6,18,30),
 (0,16,1,2,4,13),(0,17,1,11,12,35),(0,18,1,3,9,24)])}
def check(n):
    D,rows=DATA[n]
    def edge(u,v):
        return u!=v and min((u-v)%n,(v-u)%n) not in D
    def mask(X,flip=None):
        return sum(1<<i for i,(u,v) in enumerate(P[len(X)])
                   if edge(X[u],X[v]) ^ (flip is not None and {X[u],X[v]}==flip))
    anti=tuple(v for v in range(1,n) if not edge(0,v))
    checked=0
    for X in combinations(anti,5):
        assert mask(X) not in H[5],X
        checked+=1
    assert len(rows)==n//2
    for d,X in enumerate(rows,1):
        assert len(set(X))==6 and min(X)>=0 and max(X)<n and {0,d}<=set(X)
        assert mask(X,{0,d}) in H[6],(n,d,X)
    if n==36:
        I=(0,1,12,13,24,25)
        assert not any(edge(u,v) for u,v in combinations(I,2))
        assert not any(not any(edge(u,v) for u,v in combinations(Y,2))
                       for Y in combinations(anti,6))
        paw=(0,2,10,11);Z=(23,35)
        assert {frozenset((u,v)) for u,v in combinations(paw,2) if edge(u,v)}=={
            frozenset((0,2)),frozenset((0,10)),frozenset((2,10)),frozenset((2,11))}
        assert not edge(*Z) and all(not edge(u,v) for u in paw for v in Z)
        assert mask((0,1,2,5,14)) in H[5]
    print(f'PASS n={n}: {checked} five-sets in anti(0), {len(rows)} distance witnesses'
          +(', alpha=6, paw port and induced bull' if n==36 else ''))
if __name__=='__main__':
    for n in DATA:check(n)
