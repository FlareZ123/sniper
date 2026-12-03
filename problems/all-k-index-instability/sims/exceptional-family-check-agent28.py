#!/usr/bin/env python3
"""Literal GL2(3) witnesses and rational finite bounds for orthogonal/exceptional proof."""
from fractions import Fraction as F
from itertools import product
import ast, re

def expminus(x,N=120):
    x=F(x);assert x>=0
    term=s=F(1)
    for i in range(1,N+1):
        term*=x/i;s+=term
    return 1/s

def seed(n,k,beta):
    p=F(19,20)*3*k/n;r=F(k,2);mp=n*p/6;x=n*p*p
    assert k%2==0 and 20<=k<=n//3 and p<=F(3,100) and mp<r
    ans=expminus((r-mp)**2/(2*r))+(n-6)*expminus(beta*x*(1-8*p))
    if beta==F(5,72):ans+=2*expminus(mp/2)
    return ans
for n,k,beta,bound in [(211341312,86016,F(5,72),F(675,1000)),(17971200,22464,F(1,12),F(173,1000)),(4245696,23328,F(1,12),F(1,10**6))]:
    ans=seed(n,k,beta);assert ans<bound;print(n,k,float(ans))
for n,k in [(251596800,368640),(11232,1872),(12096,2016),(35942400,5990400)]:
    assert k%2==0 and 20<=k<=n//3
    assert 2*n*expminus(F(k*(k-2),9*(n-6)))<1
for C,lower in [(2*3**21,F(3**9,270)),(F(17,8)*2**28,F(125*2**14,25920)),(F(17,8)*3**28,F(125*3**14,4*25920)),(4*2**52,F(2**20,8640)),(4*2**78,F(2**34,8640)),(4*2**133,F(2**65,8640)),(4*2**248,F(2**132,8640)),(4*3**28,F(98*3**8,100*90)),(3*5**14,F(62,1000)*384),(6*8**26,F(5,100)*8**4)]:
    assert C*expminus(lower)<1
assert 27**7*expminus(F(95,100)*26)+27**3*expminus(F(71,100)*26)<F(21,100)

# Lexicographically ranked invertible matrices over F3. Witness search was separate.
data="""2 [3, 42] [30, 33, 32, 31, 39, 19, 21, 5, 4, 14, 28, 46, 37, 2, 24, 10, 22, 6, 17, 35] [8, 26, 39, 34, 22, 18, 37, 9, 46, 35, 19, 12, 47, 43, 20, 21, 40, 27, 36, 25, 31]
3 [10, 33, 42] [21, 20, 44, 8, 41, 2, 40, 13, 4, 31, 45] [31, 6, 14, 23, 11, 21, 3, 42, 15, 41, 28, 29, 34, 1]
4 [1, 5, 6, 25] [45, 28, 32, 1, 35, 30, 3, 42, 21] [31, 39, 9, 47, 34, 12, 28, 3]
5 [5, 16, 19, 21, 33] [11, 40, 15, 2, 18, 32] [37, 9, 36, 22, 46]
6 [11, 12, 26, 27, 30, 44] [9, 42, 1, 26] [28, 44, 39, 17, 33, 23]
7 [7, 8, 29, 37, 38, 40, 42] [3, 38, 44, 42] [17, 8, 16]
8 [5, 12, 15, 24, 25, 31, 32, 46] [14, 32] [11, 20, 30]
9 [0, 6, 8, 12, 14, 27, 34, 41, 44] [19, 12] [42, 41, 22]
10 [3, 17, 21, 23, 28, 38, 39, 41, 42, 45] [47, 46] [16, 12, 14]
11 [1, 7, 12, 13, 15, 23, 26, 41, 42, 44, 47] [41, 29] [24, 12, 18]
12 [0, 3, 10, 18, 20, 23, 26, 29, 30, 31, 46, 47] [41, 22] [4, 47, 16]
13 [6, 9, 11, 14, 19, 27, 30, 35, 37, 38, 39, 40, 43] [13, 17, 15] [10, 8]
14 [1, 12, 18, 23, 24, 27, 30, 31, 32, 33, 39, 42, 43, 45] [33, 3, 24] [14, 46]
15 [1, 3, 9, 10, 13, 14, 18, 21, 25, 29, 31, 34, 38, 44, 47] [30, 34, 32] [39, 45]
16 [0, 1, 5, 12, 14, 16, 17, 20, 22, 24, 26, 30, 36, 38, 45, 47] [12, 31] [12, 40, 8]"""
G=[x for x in product(range(3),repeat=4) if (x[0]*x[3]-x[1]*x[2])%3];n=len(G);assert n==48
def mul(x,y):
    return tuple(sum(x[2*i+k]*y[2*k+j] for k in range(2))%3 for i in range(2) for j in range(2))
rows=[]
for row in data.splitlines():
    k=int(row.split()[0]);A,B,C=map(ast.literal_eval,re.findall(r'\[[^]]*\]',row));assert len(A)==k==len(set(A)) and len(B)!=len(C)
    for D in (B,C):
        assert len(D)==len(set(D));P={mul(G[a],G[b]) for a in A for b in D};assert len(P)==k*len(D)
        assert all(P.intersection(mul(G[a],g) for a in A) for g in G)
    rows.append(k)
assert rows==list(range(2,17))
print('PASS all finite exponential inequalities and 15 GL2(3) cardinalities')
