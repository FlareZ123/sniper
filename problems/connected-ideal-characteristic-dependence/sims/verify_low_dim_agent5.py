"""Exact standard-library certificate for order-seven separation and size identity."""
from itertools import combinations
V=set(range(7))
E={frozenset(map(int,s)) for s in '01 05 06 12 23 24 34 45'.split()}
def connected(S,E):
    S=set(S)
    if not S:return False
    seen={min(S)}
    while True:
        T=seen|{v for u in seen for v in S-seen if frozenset((u,v)) in E}
        if T==seen:return seen==S
        seen=T
def sets(s):return [frozenset(map(int,x)) for x in s.split()]
C={frozenset(S) for S in combinations(V,3) if connected(S,E)}
facets=sets('0126 0136 0156 0356 0456 1236 3456 2346 1234 2345')
assert len(facets)==len(C)==10 and set(facets)=={frozenset(V-S) for S in C}
for i,F in enumerate(facets):
    for G in facets[:i]:
        assert any(F&G <= F&H and len(F&H)==len(F)-1 for H in facets[:i])
Cbar={frozenset(S) for S in combinations(V,3)}-C
for e in sets('05 24 45 02 06 46 23 35 25 12 14 04 01 13 15'):
    N=set().union(*(S for S in Cbar if e<=S))
    assert len(N)>=3
    assert all(frozenset(S) in Cbar for S in combinations(N,3))
    Cbar={S for S in Cbar if not e<=S}
assert not Cbar
for v,S in enumerate(sets('234 345 056 015 016 123 123')):
    assert v not in S and S in C
    assert all(frozenset((v,w)) not in E for w in S)
print('PASS: 7 vertices, 10 facets, 45 shelling pairs, 15 chordal deletions, 7 failed splits')
# Exact Agent28 graph's incidence diagnostic (the architecture count is analytic).
ROWS="""1 10 11 15 16 17 19 24
0 4 11 16 18 19 23
6 15 17 18 20 21 22
8 13 14 16 20 24
1 5 6 9 14 16 18
4 6 7 9 10 12
2 4 5 7 17 18
5 6 8 12 13 17 19
3 7 13 19 20 23
4 5 10 14 15 21
0 5 9 11 12 15
0 1 10 12 13 18 22
5 7 10 11 13
3 7 8 11 12 14 21 22
3 4 9 13 16 21
0 2 9 10 17 20 21 24
0 1 3 4 14 24
0 2 6 7 15 19
1 2 4 6 11 20 22 23
0 1 7 8 17 23
2 3 8 15 18 23 24
2 9 13 14 15 22
2 11 13 18 21
1 8 18 19 20
0 3 15 16 20"""
A=[set(map(int,row.split())) for row in ROWS.splitlines()]
n=len(A);edges=[(i,j) for i,j in combinations(range(n),2) if j in A[i]]
assert all(i in A[j] for i,j in edges)
nonedges=[(i,j) for i,j in combinations(range(n),2) if j not in A[i]]
assert all(len(A[i]&A[j])<=2 and all(b in A[a] for a,b in combinations(A[i]&A[j],2)) for i,j in nonedges)
k=sum(len(A[i]&A[j])==3 for i,j in edges)
assert all(len(A[i]&A[j]) in (2,3) for i,j in edges)
f=sum(len(A[i]&A[j]) for i,j in edges)//3
N0=sum(not(A[i]&A[j]) for i,j in nonedges)
penalty=sum((len(a)-6)*(len(a)-7)//2 for a in A)
assert (n,len(edges),f,k,N0,penalty)==(25,80,55,5,32,8)
assert n*(n-19)//2-7*k==N0+penalty
print('PASS: order-25 diagnostic n,e,f,k,N0,penalty =',n,len(edges),f,k,N0,penalty)
