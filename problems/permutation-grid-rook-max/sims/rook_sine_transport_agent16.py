import math
from fractions import Fraction as R
import numpy as np

def rational_checks():
    q,r,y,a=map(lambda k:R(k,1000),(116,152,108,8))
    assert (r-q)/(r+q)*(1-10*(r-q)**2/24)>R(13,100)
    assert q*q*30 < R(64,100)**2
    s=(y/r)*(1-10*y*y/6)*(1-10*r*r/2)/(1-R(49,5)*r*r/6+100*r**4/120)
    assert s>R(64009,100000)
    assert 2-2*s+2*a/y<R(868,1000)
    assert a/128>R(1,20000)
    assert (2*(q-y)-a)*R(12,100)**2/2>R(1,20000)
    print("PASS exact rational bounds")

def kernel(m):
    lam=2*(m-1)/m
    l=lam/2*(1+np.cos(np.pi*np.arange(m)/(m-1)))
    l[-1]=0
    T=np.cumsum(l-1)
    B=np.ones(m)
    for j in range(m-2,0,-1):
        B[j]=B[j+1]/(1+l[j]/T[j-1])
    B[0]=0
    b=np.diff(B)
    L=np.tril(np.broadcast_to(b,(m-1,m-1)),k=0)/B[1:,None]
    F=np.zeros((m,m)); F[1:,:-1]=L
    F+=F[::-1,::-1].copy()
    assert np.max(np.abs(F.sum(axis=0)-lam))<1e-8
    assert np.max(np.abs(np.tril(F,-1).sum(axis=1)[1:]-1))<1e-8
    assert np.max(np.abs(np.triu(F,1).sum(axis=1)[:-1]-1))<1e-8
    H=-sum(float(x)*math.log(float(x)) for x in F.ravel() if x>0)
    return F,H

def check_grid(m):
    F,H=kernel(m); lam=2*(m-1)/m; n=m*m+2*m
    w=list(range(m-1,-1,-1))+[m+b*m+a for a in range(m) for b in range(m)]+list(range(n-1,n-m-1,-1))
    inv=np.argsort(w)
    rows=[(i,s) for i in range(n) for s in (-1,1) if (s==-1 and w[i]>0) or (s==1 and w[i]<n-1)]
    cols=[(j,s) for j in range(n) for s in (-1,1) if (s==-1 and inv[j]>0) or (s==1 and inv[j]<n-1)]
    row={r:i for i,r in enumerate(rows)}; col={c:i for i,c in enumerate(cols)}
    P=np.zeros((len(row),len(col)))
    def add(i,j,x):
        assert j!=w[i]
        P[row[i,1 if j>w[i] else -1],col[j,1 if i>inv[j] else -1]]+=x
    for a in range(m):
        for b in range(m):
            for c in range(m):
                for d in range(m):
                    if b!=c and a!=d: add(m+a*m+b,m+c*m+d,F[b,c]*F[d,a]/lam)
    for i in range(m-1): add(i,m-2-i,1)
    for a in range(m): add(m+a*m,a,1)
    for c in range(m): add(c,m+c*m,1)
    start=n-m
    for i in range(1,m): add(start+i,n-i,1)
    for a in range(m): add(m+a*m+m-1,start+a,1)
    for c in range(m): add(start+c,m+c*m+m-1,1)
    assert np.max(np.abs(P.sum(axis=0)-1))<1e-8
    assert np.max(np.abs(P.sum(axis=1)-1))<1e-8
    actual=-sum(float(x)*math.log(float(x)) for x in P.ravel() if x>0)
    expected=2*m*H+2*m*(m-1)*math.log(lam)
    assert abs(actual-expected)<1e-7
    return 2+2*math.log(n)-actual/n

if __name__=='__main__':
    rational_checks()
    for m in range(3,13): print('grid',m,check_grid(m))
    for m in [25,50,100,200,500,1000,2000]:
        F,H=kernel(m); print('kernel',m,2+2*math.log(m*m+2*m)-(2*m*H+2*m*(m-1)*math.log(2*(m-1)/m))/(m*m+2*m))
    print('limit upper',2+4*math.log(math.pi)-2*math.log(2))
