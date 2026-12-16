#!/usr/bin/env python3
"""Exact rational certificates for the planar p=12 partial frontier (Agent15)."""
from fractions import Fraction as F
from math import comb
from itertools import combinations

m=6
n=m+1
d=[F(comb(m,i),2**m) for i in range(n)]
c=F(comb(2*m,m),4**m)
assert c==F(231,1024)==sum(x*x for x in d)
# Natural Gram shift obstruction: equal perpendicular-axis measure.
assert c-d[2]==-F(9,1024)
# Nonscalar low Schur lemma, z_2=0 in doubled-angle notation.
alpha,beta,rho=F(89,1024),F(135,1024),F(89,320)
low={2,3,4}
high=set(range(n))-low
coeff=[sum(d[i]*d[j] for i in low for j in high if abs(i-j)==h) for h in range(n)]
assert coeff[3]==F(220,4096) and coeff[4]==F(30,4096)
assert all(coeff[h]==0 for h in (0,5,6))
t=coeff[3]/(c*c)
assert t==F(56320,53361)
assert beta>rho*c*t and t<4*(1-alpha/beta)
# Eighth angular harmonic zero, i.e. z_4=0.
entries={(0,1):F(53,50),(0,2):F(57,50),(0,3):F(69,100),
         (0,4):F(109,100),(0,5):F(1),(0,6):F(1),
         (1,2):F(107,100),(1,3):F(132,125),(1,4):F(481,450),
         (1,5):F(43,20),(2,3):F(71,100),(2,4):F(576,625)}
T=[[F(0)]*n for _ in range(n)]
dist=[[F(0)]*n for _ in range(n)]
for i in range(n):
    T[i][i]=c/d[i]
    for j in range(i+1,n):
        x=entries[min((i,j),(n-1-j,n-1-i))]
        T[i][j]=T[j][i]=x
        dist[i][j]=dist[j][i]=1/x-(d[i]+d[j])/(2*c)
assert all(dist[i][j]>0 for i,j in combinations(range(n),2))
def check_lags(T,lags):
    assert sum(d[i]*T[i][i]*d[i] for i in range(n))==c
    for h in lags:
        assert sum(d[i]*d[i+h]*T[i][i+h] for i in range(n-h))==sum(d[i]*d[i+h] for i in range(n-h)),h
def pivots(A):
    G=[row[:] for row in A]
    result=[]
    for k in range(len(G)):
        p=G[k][k]
        assert p>0,(k,p)
        result.append(p)
        for i in range(k+1,len(G)):
            for j in range(k+1,len(G)):
                G[i][j]-=G[i][k]*G[k][j]/p
    return result
check_lags(T,(2,3,5,6))
ix=[i for i in range(n) if i!=3]
G=[[(dist[i][3]+dist[j][3]-dist[i][j])/2 for j in ix] for i in ix]
p=pivots(G)
for pivot,lo,hi in zip(p,[722,44,73,42,33,134],[723,45,74,43,34,135]):
    assert F(lo,1000)<pivot<F(hi,1000)
pivots(T)
# A globally positive metric for the unrestricted question (trace bound NOT checked).
for i in range(n-4):
    T[i][i+4]*=F(220,367)
    T[i+4][i]*=F(220,367)
assert T[0][4]==T[2][6]==F(1199,1835) and T[1][5]==F(473,367)
check_lags(T,range(2,7))
pivots(T)
# Pinned p=8,10 review arithmetic.
assert F(13,280)<F(27,128) and F(13,27)<F(1,2)
assert F(3,64)/F(35,128)**2==F(768,1225)
assert F(1729,320)**2>29
assert F(23,256)>F(17,256)*F(63,256)/F(80,256)
assert 1<4*(1-F(17,23))
print("PASS: p=8/10 scalar review, p=12 axis obstruction, nonscalar Schur constants, six exact Euclidean-distance pivots, four conditional lag identities, and globally positive full-lag metric. Full p=12 trace inequality remains unproved.")
