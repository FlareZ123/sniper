#!/usr/bin/env python3
"""Exact determinant checks of the general NW-puncture derivative law."""
from math import comb,factorial,lcm
from fractions import Fraction as F

def choose(n,k):
    if k<0:return 0
    if n>=0:return comb(n,k) if k<=n else 0
    return (-1)**k*comb(-n+k-1,k)

def det(a):
    a=[row[:] for row in a]; n=len(a); d=1; sign=1
    if not n:return 1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*p-a[i][k]*a[k][j]; assert x%d==0; a[i][j]=x//d
        for i in range(k+1,n):a[i][k]=0
        d=p
    return sign*a[-1][-1]

def mat(la,t,punc=True):
    mu=[int(punc)]+[0]*(len(la)-1)
    return [[choose(t+l-m-1,l-m-i+j) for j,m in enumerate(mu)] for i,l in enumerate(la)]

def omega(la,t,punc=True):return det(mat(la,t,punc))

def derivative(r,s,nu,k):
    la=[r+1]+[x+1 for x in nu]+[1]*(s-len(nu))
    a=mat(la,-k)
    assert all(x==0 for x in a[0])
    row=[F((-1)**k*factorial(r-k-1)*factorial(k),factorial(r))]
    row += [F((-1)**(j+k)*factorial(r-k)*factorial(j+k),factorial(r+1+j)) for j in range(1,len(la))]
    den=lcm(*(x.denominator for x in row)); a[0]=[int(x*den) for x in row]
    return F(det(a),den)

def parts(n,m):
    if n==0:yield ()
    else:
        for j in range(1,min(n,m)+1):
            for p in parts(n-j,j):yield (j,)+p

if __name__=='__main__':
    good=bad=0;badrows=[]
    for N in range(1,13):
      for nu in parts(N,N):
        for r,s in ((nu[0],len(nu)),(nu[0]+2,len(nu)+2),(max(nu[0],len(nu))+2,)*2):
          for k in range(min(r,s)):
            x=derivative(r,s,nu,k);y=F(factorial(r)*factorial(s),factorial(r+s+1))*omega(nu,1-k)
            if x!=y:
              bad+=1
              if len(badrows)<30:badrows.append((r,s,nu,k,x,y))
            else:good+=1
    print('good',good,'bad',bad);print(*badrows,sep='\n')
    assert bad==0 and good==4322
