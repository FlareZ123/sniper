#!/usr/bin/env python3
"""Exact small-anchor residual certificate. NumPy proposes rounded inverse
vectors; every proof decision is exact integer/rational arithmetic."""
from fractions import Fraction as F
from itertools import product
from math import comb, prod
import numpy as np

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def ps_for(ms,k,msks,need):
    suffix=[0]*(len(ms)+1)
    for i in range(len(ms)-1,-1,-1): suffix[i]=suffix[i+1]+ms[i]
    def rec(j,r,seen,p):
        if j==len(ms):
            if r==0 and seen==need: yield tuple(p)
            return
        for v in range(max(0,r-suffix[j+1]),min(ms[j],r)+1):
            yield from rec(j+1,r-v,seen|(msks[j] if v else 0),p+[v])
    return list(rec(0,k,0,[]))

def positive_definite_integer(a):
    """Bareiss elimination: diagonal pivots are successive leading minors."""
    a=[list(r) for r in a]; m=len(a); previous=1
    assert all(a[i][j]==a[j][i] for i in range(m) for j in range(m))
    for i in range(m):
        p=a[i][i]; assert p>0,('nonpositive pivot',i,p)
        for j in range(i+1,m):
            for h in range(j,m):
                x=p*a[j][h]-a[j][i]*a[i][h]
                q,r=divmod(x,previous); assert r==0
                a[j][h]=a[h][j]=q
        previous=p

def edge_pd(n,k,D,den=1000):
    """All harmonic Gram blocks for A_R+(D-1/den)I, R=edge residual."""
    ms=(k,k,n-2*k)
    ps=ps_for(ms,k,(1,2,0),3)
    count=0
    for js in product(*(range(m//2+1) for m in ms)):
        pp=[p for p in ps if all(j<=x<=m-j for m,j,x in zip(ms,js,p))]
        if not pp: continue
        w=[prod(C(m-2*j,x-j) for m,j,x in zip(ms,js,p)) for p in pp]
        a=[[w[i]*(den*prod((-1)**j*C(m-x-j,y-j) for m,j,x,y in zip(ms,js,p,q))+(den*D-1)*(i==h)) for h,q in enumerate(pp)] for i,p in enumerate(pp)]
        positive_definite_integer(a);count+=1
    return count

def bound(m,k,D,den=1000,Q=10**15):
    """Upper bound on 1^T(A_R+D I)^(-1)1, exact rational."""
    cells=[(i,x) for i,x in enumerate(m) if x]
    ms=[x for i,x in cells]; masks=[i for i,x in cells]
    ps=ps_for(ms,k,masks,len(m)-1)
    if not ps:return F(0)
    w=[prod(C(a,b) for a,b in zip(ms,p)) for p in ps]
    a=[[prod(C(a-b,c) for a,b,c in zip(ms,p,q))+(D if p==q else 0) for q in ps] for p in ps]
    y=np.linalg.solve(np.asarray(a,dtype=float),np.ones(len(ps)))
    z=[int(round(float(t)*Q)) for t in y]
    az=[sum(x*v for x,v in zip(row,z)) for row in a]
    return F(2*Q*sum(x*v for x,v in zip(w,z))-sum(x*u*v for x,u,v in zip(w,z,az))+den*sum(x*(Q-v)**2 for x,v in zip(w,az)),Q*Q)

def edge(n,k):return (n-2*k,k,k,0)

def extend(m,k,forbid):
    """One representative per orbit of a new k-set disjoint from forbid mask."""
    cells=[(i,x) for i,x in enumerate(m) if x and not i&forbid]
    for pp in product(*(range(x+1) for i,x in cells)):
        if sum(pp)!=k:continue
        if any(sum(x for i,x in cells if i&bit)==k and all(v==(x if i&bit else 0) for (i,x),v in zip(cells,pp)) for bit in (1<<j for j in range(len(m).bit_length()-1))):continue
        mm=list(m)+[0]*len(m)
        for (i,x),v in zip(cells,pp):mm[i]-=v;mm[i+len(m)]=v
        yield tuple(mm)

def c4s(n,k):
    # left endpoints 1,4, right endpoints 2,8; cross supports disjoint.
    for a in range(1,k+1):
        for b in range(1,k+1):
            if 2*k+a+b>n:continue
            m=[0]*16;m[1]=m[4]=a;m[5]=k-a;m[2]=m[8]=b;m[10]=k-b;m[0]=n-2*k-a-b
            yield tuple(m)

def check_q(n,k,q):
    N=C(n,k); M=C(n-1,k);d=C(n-k,k);g=d-C(n-k-2,k-2)
    assert n<3*k
    l=q
    while g*l*(N-l)<M*N:
        assert l<=N//2 and l*d-2*(l*l//4)>=M, ('cut',n,k,l)
        l+=1
    assert l<=N//2

def check(n,k,D,q,mode):
    check_q(n,k,q); blocks=edge_pd(n,k,D); alpha=C(n-1,k-1)
    L=q-1; need=alpha+1-L
    e=bound(edge(n,k),k,D)
    if mode=='edge':
        assert (D+F(L,2))*e<need
        maxima=[e];counts=[1]
    elif mode=='p3':
        assert (D+1)*e<need
        pp=list(extend(edge(n,k),k,1)); p=max(bound(m,k,D) for m in pp)
        assert (D+F(L,2))*p<need
        maxima=[e,p];counts=[1,len(pp)]
    elif mode=='dense14':
        assert (n,k,q)==(14,5,11)
        assert (D+3)*e<need
        cc=list(c4s(n,k)); c=max(bound(m,k,D) for m in cc)
        assert (D+F(23,5))*c<need
        rr=[mmm for m in cc for mm in extend(m,k,5) for mmm in extend(mm,k,2+8+16)]
        r=max(bound(m,k,D) for m in rr)
        assert (D+5)*r<need
        maxima=[e,c,r];counts=[1,len(cc),len(rr)]
    else: raise ValueError(mode)
    print(n,k,q,D,mode,'blocks',blocks,'anchors',counts,'upper',*[float(t) for t in maxima],flush=True)

if __name__=='__main__':
    for args in [(14,5,66,11,'dense14'),(17,6,242,18,'p3'),(20,7,902,30,'edge'),(23,8,3383,50,'edge'),(26,9,12760,85,'edge'),(29,10,48372,143,'edge'),(32,11,184195,241,'edge')]:check(*args)
