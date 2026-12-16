#!/usr/bin/env python3
"""Exact rational p=18 sparse certificate and fixed-diagonal distance no-go."""
from fractions import Fraction as F
from math import comb

m = 9
d = [F(comb(m,i),2**m) for i in range(m+1)]
c = sum(x*x for x in d)
H = (2,5,7,8,9)
data = [
 (0,1,'145123/100000'),(0,2,'91833/50000'),(0,3,'54133/50000'),
 (0,4,'4493/5000'),(0,5,'81277/100000'),(0,6,'51703/50000'),
 (0,7,'3133/2500'),(0,8,'1'),(0,9,'1'),
 (1,2,'114157/100000'),(1,3,'84047/50000'),(1,4,'68639/100000'),
 (1,5,'58329/50000'),(1,6,'1094223/1400000'),
 (1,7,'8247/4000'),(1,8,'1453/1875'),
 (2,3,'49341/50000'),(2,4,'28449/25000'),(2,5,'79403/100000'),
 (2,6,'146187/100000'),(2,7,'64561/50000'),
 (3,4,'32369/50000'),(3,5,'817127/918750'),(3,6,'18751/25000'),
 (4,5,'28211/50000'),
]
T = [[c/d[i] if i==j else F(0) for j in range(m+1)] for i in range(m+1)]
for i,j,t in data:
    for a,b in {(i,j),(m-j,m-i)}:
        T[a][b]=T[b][a]=F(t)
assert all(T[i][j]>0 for i in range(m+1) for j in range(m+1))
for h in H:
    assert sum(d[i]*d[i+h]*(T[i][i+h]-1) for i in range(m+1-h)) == 0
X = [[1/T[i][j]-(d[i]+d[j])/(2*c) for j in range(m+1)] for i in range(m+1)]
assert all(X[i][i]==0 for i in range(m+1))
G = [[(X[0][i]+X[0][j]-X[i][j])/2 for j in range(1,m+1)] for i in range(1,m+1)]
for k in range(m):
    assert G[k][k]>F(1,100), (k,G[k][k])
    for i in range(k+1,m):
        for j in range(k+1,m):
            G[i][j]-=G[i][k]*G[k][j]/G[k][k]
print("PASS: five exact lag identities, nine strict LDL pivots > 1/100")

for m,expected in [(8,(F(399971,60817408),F(338975,18612224),F(260729,100820))),
                   (9,(F(810407,150339584),F(9289497,532676608),F(4065147,1612900)))]:
    d=[F(comb(m,i),2**m) for i in range(m+1)]
    c=sum(x*x for x in d)
    s=lambda i,j:(d[i]+d[j])/(2*c)
    R=lambda i,j:d[i]*d[j]/s(i,j)
    loss=lambda h:sum(R(i,i+h)-d[i]*d[i+h] for i in range(m+1-h))
    coeff=[sum(R(a,b)*max(1,2*s(i,i+2)/s(a,b))
               for a,b in [(i-2,i+2),(i,i+4)] if 0<=a<b<=m)/R(i,i+2)
           for i in range(m-1)]
    assert (loss(2),loss(4),max(coeff))==expected
    assert loss(4)>max(coeff)*loss(2)
    print("PASS exact m=%d obstruction, positive gap %s"%(m,loss(4)-max(coeff)*loss(2)))
