#!/usr/bin/env python3
"""Exhaustive exact weighted-basis bound for R10 and ALL 3^10 minors."""
from fractions import Fraction as Q
from itertools import combinations
# Standard integral totally unimodular representation [I5 | D5].
D=[[-1,1,0,0,1],[1,-1,1,0,0],[0,1,-1,1,0],[0,0,1,-1,1],[1,0,0,1,-1]]
A=[1<<i for i in range(5)]
A += [sum((D[i][j]&1)<<i for i in range(5)) for j in range(5)]
# All 2^10 subset ranks over F2, bit-exact and field-exact.
ranks=[0]*1024
for mask in range(1024):
    pivots=[0]*5
    for i,col in enumerate(A):
        if mask>>i&1:
            v=col
            while v:
                p=v.bit_length()-1
                if pivots[p]:v^=pivots[p]
                else:pivots[p]=v;break
    ranks[mask]=sum(v!=0 for v in pivots)
# Check TU of the integer matrix by all 252 maximal minors.
# Every lower-order minor of D can be completed using I5.
def det(mat):
    n=len(mat)
    if n==0:return 1
    out=0
    for j in range(n):
        minor=[row[:j]+row[j+1:] for row in mat[1:]]
        out+=((-1)**j)*mat[0][j]*det(minor)
    return out
maximal=0
columns=[[int(i==j) for i in range(5)] for j in range(5)]
columns += [[D[i][j] for i in range(5)] for j in range(5)]
for chosen in combinations(range(10),5):
    val=det([[columns[j][i] for j in chosen] for i in range(5)])
    assert abs(val)<=1,(chosen,val)
    maximal+=(val!=0)
assert maximal==162
gamma=Q(45,64);eta=Q(5,16)
best={m:(Q(0),None) for m in range(11)}
count=0
for contracted in range(1024):
    available=1023^contracted
    remaining=available
    while True:
        m=remaining.bit_count()
        k=ranks[contracted|remaining]-ranks[contracted]
        base_count=0
        sub=remaining
        while True:
            if sub.bit_count()==k and ranks[contracted|sub]==ranks[contracted]+k:
                base_count+=1
            if sub==0:break
            sub=(sub-1)&remaining
        z=base_count*gamma**k*eta**(m-k)
        bound=Q(1) if m==0 else gamma if m==1 else gamma**2
        assert z<=bound,(contracted,remaining,m,k,base_count,z,bound)
        if z>best[m][0]:best[m]=(z,(contracted,remaining,k,base_count))
        count+=1
        if remaining==0:break
        remaining=(remaining-1)&available
assert count==3**10==59049
assert best[10][1][3]==162
print("PASS: R10 TU, 162 bases, all 59049 deletion-contraction minors")
for m in range(11):print(m,best[m][0],best[m][1])
