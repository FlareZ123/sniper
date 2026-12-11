#!/usr/bin/env python3
"""Independent exact finite certificate using Apéry Dijkstra and min-plus thresholds.
No finite-target bound is used for the unbounded length-gap argument.
"""
from heapq import heappush,heappop
from math import inf
G=(49,51,52,53,54,56,57,61,97)
a,s=49,48
w=[inf]*a;w[0]=0;heap=[(0,0)]
while heap:
    x,r=heappop(heap)
    if w[r]!=x:continue
    for g in G:
        y=x+g;t=y%a
        if y<w[t]:w[t]=y;heappush(heap,(y,t))
c=max(w)-a+1
assert c==243 and s<w[s%a]
# In residue r, (p,n) belongs iff p>=max(w[r+is]-is), i=0..n.
# Since s and a are coprime, only i=0..a-1 matter.
B=[[max(w[(r+i*s)%a]-i*s for i in range(min(n,a-1)+1))
    for r in range(a)] for n in range(2*a-1)]
assert all(B[1][r]>0 for r in range(a))
P=lambda p:p>=0 and p>=B[1][p%a]
J=lambda p:p>=0 and p>=B[a-1][p%a]
# Finite positive columns are all p in each residue between the first
# positive-height and first infinite-height thresholds.
finite=[]
for r in range(a):
    for p in range(B[1][r],B[a-1][r],a):
        H=max(n for n in range(1,a-1) if p>=B[n][r])
        finite.append((p,H))
assert sorted(finite)==[(49,1),(98,2),(146,1)]
# At height n>=2, the least reducible start in each residue is the
# min-convolution over all positive splits. Both columns stabilize at a-1;
# for n>=2(a-1), every split threshold equals a threshold already available
# at n=2(a-1), and conversely. No untested height remains.
R={}
for n in range(2,2*a-1):
    # p1 and p2 have fixed residues. Minimum start is B[i]+B[n-i].
    D=[min(B[i][u]+B[n-i][(r-u)%a] for i in range(1,n) for u in range(a)) for r in range(a)]
    R[n]={p for r in range(a) for p in range(B[n][r],D[r],a)}
assert all(R[n]==R[2*a-2] for n in range(4,2*a-1))
assert R[2]=={52,53,54,56,57,61,100,148,243}
assert R[3]==R[2]|{195} and R[4]==R[3]|{147}
assert all(J(p) for p in R[4])
# Irreducible generators of P computed in each residue by least split.
# P has a fixed residue threshold and is stable under adding a.
D2=[min(B[1][u]+B[1][(r-u)%a] for u in range(a)) for r in range(a)]
E={p for r in range(a) for p in range(B[1][r],D2[r],a)}
assert E=={49,52,53,54,56,57,61,100,146,148,243}
assert E-R[2]=={49,146}
assert 2*146==243+49 and 146+2*49==4*61 and 6*49==3*61+57+54
for x in (196,245):assert {p for p in R[4] if P(x-p)}=={147}
assert 245==5*49==147+98 and P(98)
assert 156==3*52==52+104 and P(104)
print('PASS: independent Apéry shortest paths, exact unbounded height/start min-convolution, full atom rays and P generators, all replacement and exceptional checks')
print('a, c, max finite height:',a,c,max(h for _,h in finite))
print('P generators:',sorted(E))
