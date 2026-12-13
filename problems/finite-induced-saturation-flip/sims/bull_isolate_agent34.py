"""Exact finite certificates for all bull-plus-isolates constructions."""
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
def padding(n,D,a,I,rows):
    def edge(u,v,f=None):
        return (u!=v and min((u-v)%n,(v-u)%n) in D) ^ (f is not None and {u,v}==f)
    def ind(X,f=None):return all(not edge(u,v,f) for u,v in combinations(X,2))
    def mask(X,f=None):return sum(1<<i for i,(u,v) in enumerate(P[5]) if edge(X[u],X[v],f))
    assert all(mask(X) not in H[5] for X in combinations(range(n),5))
    assert len(I)==a and ind(I)
    A=tuple(v for v in range(1,n) if not edge(0,v))
    assert not any(ind(Y) for Y in combinations(A,a))
    assert len(rows)==n//2
    for d,(kind,X) in enumerate(rows,1):
        assert len(set(X))==len(X) and min(X)>=0 and max(X)<n and {0,d}<=set(X)
        if kind=='B':assert len(X)==5 and mask(X,{0,d}) in H[5]
        else:assert kind=='I' and edge(0,d) and len(X)==a+1 and ind(X,{0,d})
    print(f'PASS padding n={n}: alpha={a}, all five-sets and {len(rows)} distance witnesses')

def h3():
    n=27;D={1,2,3,4,5,6,7,10,11}
    def edge(u,v,f=None):
        return (u!=v and min((u-v)%n,(v-u)%n) not in D) ^ (f is not None and {u,v}==f)
    def ind(I,f=None):return all(not edge(u,v,f) for u,v in combinations(I,2))
    def mask(X,f=None):return sum(1<<i for i,(u,v) in enumerate(P[5]) if edge(X[u],X[v],f))
    def anti(I,f=None):return tuple(x for x in range(n) if x not in I and all(not edge(x,u,f) for u in I))
    A=anti((0,))
    assert ind(tuple(range(8))) and not any(ind(Y) for Y in combinations(A,8))
    count=0
    for U in combinations(A,2):
        J=(0,)+U
        if not ind(J):continue
        for X in combinations(anti(J),5):
            count+=1
            assert mask(X) not in H[5]
    rows=[
      (2,3,4,0,1,8,9,24),(3,4,7,0,1,2,8,14),(1,2,5,0,3,4,8,12),
      (1,2,5,0,3,4,8,12),(1,2,7,0,3,5,8,18),(1,2,7,0,3,6,8,18),
      (2,3,23,0,1,7,19,25),(0,1,6,2,7,8,17,26),(0,4,9,2,3,5,11,20),
      (3,20,26,0,4,9,10,19),(16,17,21,0,10,11,14,19),
      (0,1,5,2,3,4,12,21),(0,2,6,1,3,4,13,22)]
    for d,W in enumerate(rows,1):
        assert len(set(W))==8 and min(W)>=0 and max(W)<n and {0,d}<=set(W)
        J,X=W[:3],W[3:]
        assert ind(J,{0,d}) and set(X)<=set(anti(J,{0,d})) and mask(X,{0,d}) in H[5]
    X=(0,1,2,10,19);J=(3,26)
    assert mask(X) in H[5] and ind(J) and set(J)<=set(anti(X))
    print(f'PASS n=27 H3: {count} local five-sets, 13 distance witnesses, alpha=8, B+2K1')

if __name__=='__main__':
    for n in DATA:check(n)
    padding(14,{3,4,7},3,(0,1,2),[
        ('B',(0,1,2,5,8)),('B',(0,2,1,4,7)),('I',(0,3,1,2)),('I',(0,4,5,6)),
        ('B',(0,5,2,6,12)),('B',(0,6,1,4,7)),('I',(0,7,1,2))])
    padding(13,{2,3},4,(0,1,5,6),[
        ('B',(0,1,2,3,6)),('I',(0,2,1,6,7)),('I',(0,3,4,8,9)),
        ('B',(0,4,1,2,5)),('B',(0,5,1,3,7)),('B',(0,6,1,2,3))])
    padding(20,{3,7,10},5,(0,2,4,6,8),[
        ('B',(0,1,3,6,10)),('B',(0,2,3,6,10)),('B',(0,3,4,7,10)),
        ('B',(0,4,1,3,7)),('B',(0,5,1,8,15)),('B',(0,6,2,9,16)),
        ('B',(0,7,1,4,17)),('B',(0,8,1,4,18)),('B',(0,9,2,5,19)),
        ('I',(0,10,2,4,6,8))])
    h3()
