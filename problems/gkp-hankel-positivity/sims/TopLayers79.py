"""Exact checks of the top two intensity degrees of arbitrary cumulant Hankel minors.
Run with Python 3 and sympy. No random floating-point arithmetic.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial, prod
from random import Random
import sympy as sp

def dim(lam):
    n=len(lam)
    return prod((Q(lam[i]-lam[j]+j-i,j-i) for i in range(n) for j in range(i+1,n)),start=Q(1))

def schur_one(lam):
    n=len(lam)
    if n==1:return {lam[0]:Q(1)}
    out={}
    for mu in product(*(range(lam[i+1],lam[i]+1) for i in range(n-1))):
        a=sum(lam)-sum(mu);out[a]=out.get(a,0)+dim(mu)
    return out

def formula(I,J,k):
    r=len(I);d=r*(r-1)//2;K=sum(I)+sum(J);L=K-2*d
    lam=tuple(I[i]-i for i in range(r-1,-1,-1));mu=tuple(J[i]-i for i in range(r-1,-1,-1))
    p=schur_one(lam);q=schur_one(mu);S=dim(lam)*dim(mu)
    a2=r*sum((a+b)**2*x*y for a,x in p.items() for b,y in q.items())/S
    Q2=((r+1)*a2-r*L-L*L)/2
    ell=Q(L*(r-1),2);assert Q2+ell>=0
    pref=S*prod(factorial(i) for i in range(r))
    leading=pref*k[1]**L*k[2]**d
    corr=Q(r*(r-1)*(r-2),12)*(Q(k[4],k[2]**2)-Q(k[3]**2,k[2]**3))+ell*Q(k[3],k[1]*k[2])+Q2*Q(k[2],k[1]**2)
    return K-d,leading,leading*corr

def moments(k,N):
    t=sp.Poly(sp.Symbol('t'),sp.Symbol('t'),domain=sp.QQ)
    M=[sp.Poly(1,t.gen,domain=sp.QQ)]
    for n in range(1,N+1):
        M.append(t*sum(comb(n-1,j-1)*k[j]*M[n-j] for j in range(1,n+1)))
    return M

def det(mat):
    a=[row.copy() for row in mat];n=len(a);sign=1
    p=a[0][0]*0+1
    for k in range(n-1):
        if a[k][k].is_zero:
            h=next((h for h in range(k+1,n) if not a[h][k].is_zero),None)
            if h is None:return p*0
            a[k],a[h]=a[h],a[k];sign=-sign
        for i in range(k+1,n):
            for j in range(k+1,n):a[i][j]=(a[i][j]*a[k][k]-a[i][k]*a[k][j]).exquo(p)
        p=a[k][k]
    return sign*a[-1][-1]

def check():
    rng=Random(79);cnt=0
    for r in range(2,8):
        for trial in range(35):
            I=sorted(rng.sample(range(r+4),r));J=sorted(rng.sample(range(r+4),r))
            N=I[-1]+J[-1];k=[0]+[rng.randint(1,7) for _ in range(max(N,4))]
            M=moments(k,N);D=det([[M[i+j] for j in J] for i in I]);n,top,nxt=formula(I,J,k)
            assert D.degree()==n,(I,J,D.degree(),n)
            assert D.nth(n)==top,(I,J,D.nth(n),top)
            assert D.nth(n-1)==nxt,(I,J,D.nth(n-1),nxt)
            cnt+=1
    print('PASS arbitrary minors with arbitrary integral cumulants:',cnt)

if __name__=='__main__':check()
