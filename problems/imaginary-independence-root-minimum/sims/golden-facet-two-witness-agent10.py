#!/usr/bin/env python3
"""Independent exact graph and polynomial checker, multiplicity-two order 87."""
from math import comb
D=[4]*15+[5]*3+[10]+[11]*6+[14]
L=[4,5,7,11,14,16,20,21,23,24,25]
R=[0,1,2,3,6,8,9,10,12,13,15,17,18,19,22]
P=[0,0,1,0,4,0,0,1,0,0,0,0,1,0,0,0,0,0,1,1,0,0,0,0,0,0]
E=[(25,18,8),(23,19,8),(24,22,7),(23,13,3),(24,3,2),(16,19,1),(16,1,1),(16,22,1),(16,3,1),(16,17,1),(7,0,1),(7,6,1),(7,9,1),(25,19,1),(25,0,1),(25,6,1),(25,9,1),(25,22,1),(25,17,1),(5,10,1),(5,8,1),(5,15,1),(5,17,1),(14,10,1),(14,8,1),(14,15,1),(14,17,1),(21,12,1),(21,10,1),(21,0,1),(21,8,1),(21,6,1),(21,15,1),(21,9,1),(21,1,1),(21,22,1),(21,3,1),(21,17,1),(24,2,1),(24,1,1),(11,2,1),(11,12,1),(11,15,1),(11,1,1),(20,2,1),(20,18,1),(20,12,1),(20,10,1),(20,0,1),(20,8,1),(20,13,1),(20,6,1),(20,15,1),(20,9,1),(20,22,1)]
assert sorted(L+R)==list(range(26)) and not set(L)&set(R)
assert len({(i,j) for i,j,w in E})==len(E)==55
assert all(i in L and j in R and 0<w<min(D[i],D[j]) for i,j,w in E)
d=P[:]
for i,j,w in E:d[i]+=w;d[j]+=w
assert d==D and min(P)>=0
V=[1<<i for i,p in enumerate(P) for _ in range(p)] + [(1<<i)|(1<<j) for i,j,w in E for _ in range(w)]
n=len(V);assert n==87
A=[sum(1<<j for j,T in enumerate(V) if j!=i and T&S) for i,S in enumerate(V)]
# Independent clique enumeration, not inclusion-exclusion.
C=[0]*(n+1)
def visit(S,k):
 C[k]+=1
 while S:
  b=S&-S;S^=b;visit(S&A[b.bit_length()-1],k+1)
visit((1<<n)-1,0)
while C[-1]==0:C.pop()
assert C==[1,87,505,1416,3046,4896,5922,5515,4036,2342,1068,370,91,14,1]
# Direct maximal-clique enumeration by pivoted Bron--Kerbosch.
M=[]
def bk(S,P,X):
 if P==X==0:M.append(S);return
 U=P|X;u=(U&-U).bit_length()-1
 B=P&~A[u]
 while B:
  b=B&-B;B^=b;v=b.bit_length()-1;bk(S|b,P&A[v],X&A[v]);P^=b;X|=b
bk(0,(1<<n)-1,0)
K=[sum(1<<j for j,T in enumerate(V) if T>>i&1) for i in range(len(D))]
assert sorted(M)==sorted(K) and len(M)==26
assert all(sum(k>>j&1 for k in M)<=2 for j in range(n))
q=C[:];Q=[0]*(len(C)-4)
for i in range(len(C)-1,3,-1):
 b=q[i];Q[i-4]=b;q[i]=0;q[i-2]-=3*b;q[i-4]-=b
assert not any(q)
print('PASS: n=87, maximal clique count 26, membership at most two, exact quartic quotient',Q)
