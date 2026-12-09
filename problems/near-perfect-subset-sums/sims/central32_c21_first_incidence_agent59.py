"""Exact arithmetic diagnostic for ordinary C21 incidence at (m,r)=(64,32)."""
from math import comb, prod, gcd
from itertools import combinations, product

m, r, d = 64, 32, 21
N = comb(m,r)
K = [11,17,19,37,41,43,47,53,59,61]
assert N == 2*9*49*prod(K)
assert all(all(p%j for j in range(2,int(p**0.5)+1)) for p in K)
for h,Q in [(7,70),(21,-2)]:
    b = 31//h
    assert sum((-1)**j*comb(63//h,j) for j in range(b+1)) == Q
    assert all(gcd(Q,p)==1 for p in K)
    assert gcd(31,h)==1 and (31+32)%h==0

n = [4]+[3]*20
P = [[0]*d for _ in range(r+1)]
P[0][0]=1
for i,c in enumerate(n):
    for _ in range(c):
        for k in range(r,0,-1):
            P[k] = [(P[k][y]+P[k-1][(y-i)%d])%3 for y in range(d)]
for i in range(d):
    Q = P[0][:]
    for k in range(1,r):
        Q = [(P[k][y]-Q[(y-i)%d])%3 for y in range(d)]
    D = [Q[(y-i)%d] for y in range(d)]
    assert D == [(int(y==10*i%d)-int(y==-10*i%d))%3 for y in range(d)]
assert gcd(10,d)==1 and 10%3==1

A = [i for i in range(1,d) if i%3==1]
B = [3,6,9]
assert sorted(A+B+[(-i)%d for i in A+B]) == list(range(1,d))
sels=set()
for C in combinations(A,3):
    for signs in product([1,-1],repeat=3):
        v=tuple(sorted([i if i in C else (-i)%d for i in A]+[s*i%d for s,i in zip(signs,B)]))
        assert len(set(v))==10 and sum(n[i] for i in v)==30
        sels.add(v)
assert len(sels)==comb(7,3)*8==280>98 and n[0]>=2
print("PASS: exact 21 incidence columns mod 3; 280 distinct full-fibre selections; kernel 98")
