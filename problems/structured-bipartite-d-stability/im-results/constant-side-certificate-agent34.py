"""Exact rational certificate for rank-two constant-side obstruction."""
from fractions import Fraction as F
from itertools import combinations

B=[[1,F(1,2),-1,-1,-1],
   [F(1,2),1,-1,-1,0],
   [-F(37,50),-F(37,50),1,F(1,2),F(1,2)],
   [-F(1,1000),-F(1,1000),F(1,2),1,F(1,2)],
   [-F(1,10000),0,F(1,2),F(1,2),1]]
D=[10,1000,1000,1,20]

def det(A):
    A=[[F(x) for x in row] for row in A]
    prod=F(1)
    for i in range(len(A)):
        j=next((j for j in range(i,len(A)) if A[j][i]),None)
        if j is None:return F(0)
        if j!=i:A[i],A[j]=A[j],A[i];prod=-prod
        v=A[i][i];prod*=v
        for j in range(i+1,len(A)):
            q=A[j][i]/v
            for k in range(i+1,len(A)):A[j][k]-=q*A[i][k]
            A[j][i]=0
    return prod

def minors(A,k):
    return [det([[A[i][j] for j in S] for i in S])
            for S in combinations(range(len(A)),k)]

def hurwitz(A):
    n=len(A)
    c=[F(1)]+[sum(minors(A,k)) for k in range(1,n+1)]
    H=[[c[2*j-i+1] if 0<=2*j-i+1<=n else F(0)
        for j in range(n)] for i in range(n)]
    return c,[det([row[:k] for row in H[:k]]) for k in range(1,n+1)]

m=[min(minors(B,k)) for k in range(1,6)]
assert m==[1,F(13,50),F(1,100),F(7499,1000000),F(1942241,20000000)]
c,h=hurwitz(B)
assert c==[1,5,F(75179,10000),F(46563,10000),F(12053991,10000000),F(1942241,20000000)]
assert all(x>0 for x in h)
cD,hD=hurwitz([[D[i]*x for x in row] for i,row in enumerate(B)])
assert cD==[1,2031,F(30707397,100),F(94188489,100),F(309254001,50),19422410]
assert hD[3]==F(-60887659527917679546233599,250000)
assert hD[3]<0
print("principal minor minima:",m)
print("B Hurwitz determinants:",h)
print("DB Hurwitz determinants:",hD)
