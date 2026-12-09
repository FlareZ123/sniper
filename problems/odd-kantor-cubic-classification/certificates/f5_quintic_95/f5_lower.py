#!/usr/bin/env python3
"""Lower-degree exact linear restriction solver for three ternary leading types."""
from itertools import product
from pathlib import Path
from math import comb
import numpy as np
from f5_local import rref,null,space
P=5
BASE=Path(__file__).parent
DIRS=[(1,i,j) for i in range(5) for j in range(5)]+[(0,1,j) for j in range(5)]
DIRS=sorted(DIRS,key=lambda d:(d[2]!=0,d[0]==0,d[1],d[2]))
MONS=lambda k:[(i,j,k-i-j) for i in range(k+1) for j in range(k-i+1)]
M3=MONS(3);M2=MONS(2)
POW=np.array([5**i for i in range(6)],dtype=np.int64)

def coeff(m,d,k,i,j):
    # Coefficient in X^k s^i r^j after evaluating at X*d+s*p+r*w.
    a,b,c=d; pivot=0 if a else 1; other=1-pivot
    if i>m[other] or j>m[2] or sum(m)!=k+i+j:return 0
    return comb(m[other],i)*comb(m[2],j)*d[other]**(m[other]-i)*d[2]**(m[2]-j)%5

def top(h,d):
    m=[(4-j,2+j,0) for j in range(3)]
    return tuple((6-i)*sum(v*coeff(mm,d,6-i,i,0) for v,mm in zip(h,m))%5 for i in (2,3,4))

def Rmat(d):
    ell=-1 if d[0] else 1
    return np.array([[ell*coeff(m,d,k,i,j)%5 for m in M3] for k,i,j in [(3,0,0),(2,1,0),(2,0,1),(1,2,0),(1,1,1),(1,0,2)]],dtype=np.int64)

def blockmat(d,deg):
    mons=MONS(deg)
    terms=[(3,0,0),(2,1,0),(2,0,1),(1,2,0),(1,1,1),(1,0,2)] if deg==3 else [(2,0,0),(1,1,0),(1,0,1)]
    return np.array([[v*coeff(m,d,k,i,j)%5 for v in d for m in mons] for k,i,j in terms],dtype=np.int64)

def lmat(d):
    x,y,z=d
    return np.array([x*x,x*y,x*z,y*y,y*z,z*z],dtype=np.int64)%5

def hval(h,d):
    x,y,z=d
    return sum(v*x**(4-j)*y**(2+j) for j,v in enumerate(h))%5

def enc(a):return a@POW[:a.shape[-1]]

def load(h):
    dirs=[]
    for d in DIRS:
        t=top(h,d);a=np.load(BASE/('f5_leaf_'+''.join(map(str,t))+'.npy'))
        keys=enc(a[:,:6]);mask=np.zeros(5**6,dtype=bool);mask[keys]=True
        dirs.append((d,t,a,mask,Rmat(d),blockmat(d,3),blockmat(d,2),lmat(d)))
    return dirs

def p4_search(h,dirs):
    d,t,a,mask,R,*_=dirs[0]; U=np.unique(a[:,:6],axis=0)
    rr,piv=rref(R,10);assert len(piv)==6
    RR,pivs=rref(np.hstack([R,np.eye(6,dtype=np.int64)]),10)
    C=np.zeros((len(U),10),dtype=np.int64);C[:,piv]=U@RR[:,10:].T%5
    ker=space(null(R,10));A=((C[:,None,:]+ker[None,:,:])%5).reshape((-1,10));initial=len(A)
    counts=[]
    for d,t,a,mask,R,*_ in dirs[1:]:
        A=A[mask[enc(A@R.T%5)]];counts.append(len(A))
    print('H',h,'P4 search',initial,counts,flush=True)
    return A


def affine_solve(M,rhs,n):
    if not len(M):return np.zeros(n,dtype=np.int64),np.eye(n,dtype=np.int64)
    R,piv=rref(np.hstack([np.array(M,dtype=np.int64).reshape((-1,n)),np.array(rhs,dtype=np.int64).reshape((-1,1))]),n)
    if np.any(R[len(piv):,n]):return None,None
    p=np.zeros(n,dtype=np.int64);p[piv]=R[:len(piv),n];return p,null(R[:,:n],n)

def norm_p4(h,A):
    # Hess(H)(u) v = (-y,x,0) Q(u) (x*v_y-y*v_x), Q=2a*x²+bxy+2c*y².
    q={(2,0,0):2*h[0]%5,(1,1,0):h[1],(0,2,0):2*h[2]%5}
    trans=np.zeros((2,10),dtype=np.int64)
    for i,(x,y,z) in enumerate(M3):
        if y:trans[0,i]=-q.get((x,y-1,z),0)%5
        if x:trans[1,i]=q.get((x-1,y,z),0)%5
    R,piv=rref(trans,10);assert len(piv)==2
    Aset={tuple(a) for a in A}
    for v in R[:2]:assert all(tuple((a+v)%5) in Aset for a in A)
    A0=A[np.all(A[:,piv]==0,axis=1)];assert len(A)==25*len(A0)
    return A0

def hull(U):
    v=U[0];return null((U-v)%5,U.shape[1]),v

def p3_hull(h,dirs,A):
    count=0;dims={}; viable=[]
    for p4 in A:
        opts=[];M=[];rhs=[]
        for d,t,a,mask,R,B,C,L in dirs:
            rows=a[np.all(a[:,:6]==R@p4%5,axis=1)];assert len(rows)
            U=np.unique(rows[:,6:12],axis=0);N,v=hull(U);M.extend(N@B%5);rhs.extend(N@v%5);opts.append((d,rows,B,C,L))
        p,K=affine_solve(M,rhs,30)
        if p is None:dims['inconsistent']=dims.get('inconsistent',0)+1;continue
        dim=len(K);dims[dim]=dims.get(dim,0)+1;viable.append((p4,p,K,opts))
    print('H',h,'P3 hull dims',dims,flush=True)
    return viable

def p3_search(h,viable):
    nall=0;npass=0;out=[]
    for p4,p,K,opts in viable:
        A=(p+space(K))%5;nall+=len(A)
        opts2=[]
        for d,rows,B,C,L in opts:
            mask=np.zeros(5**6,dtype=bool);mask[enc(rows[:,6:12])]=True
            A=A[mask[enc(A@B.T%5)]]
            if not len(A):break
        npass+=len(A)
        for p3 in A:
            out.append((p4,p3,[(d,rows[np.all(rows[:,6:12]==B@p3%5,axis=1)],C,L) for d,rows,B,C,L in opts]))
    print('H',h,'P3 exact',nall,'survivors',npass,flush=True)
    return out

def p2_search(h,viable):
    dims={};nall=0;npass=0;out=[]
    for p4,p3,opts in viable:
        M=[];rhs=[]
        for d,rows,C,L in opts:
            U=np.unique(rows[:,12:15],axis=0);assert len(U)
            N,v=hull(U);M.extend(N@C%5);rhs.extend(N@v%5)
        p,K=affine_solve(M,rhs,18)
        if p is None:dims['inconsistent']=dims.get('inconsistent',0)+1;continue
        dim=len(K);dims[dim]=dims.get(dim,0)+1;assert dim<=9
        A=(p+space(K))%5;nall+=len(A)
        for d,rows,C,L in opts:
            mask=np.zeros(125,dtype=bool);mask[enc(rows[:,12:15])]=True
            A=A[mask[enc(A@C.T%5)]]
            if not len(A):break
        npass+=len(A)
        for p2 in A:out.append((p4,p3,p2,[(d,rows[np.all(rows[:,12:15]==C@p2%5,axis=1)],L) for d,rows,C,L in opts]))
    print('H',h,'P2 hull',dims,'exact',nall,'survivors',npass,flush=True)
    return out

def p1_search(h,viable):
    dims={};nall=0;npass=0;out=[]
    for p4,p3,p2,opts in viable:
        M=[];rhs=[]
        for d,rows,L in opts:
            U=np.unique(rows[:,15]);assert len(U)
            if len(U)==1:M.append(L);rhs.append((int(U[0])-hval(h,d))%5)
        p,K=affine_solve(M,rhs,6)
        if p is None:dims['inconsistent']=dims.get('inconsistent',0)+1;continue
        dim=len(K);dims[dim]=dims.get(dim,0)+1
        A=(p+space(K))%5;nall+=len(A)
        for d,rows,L in opts:
            mask=np.zeros(5,dtype=bool);mask[rows[:,15]]=True
            A=A[mask[(A@L+hval(h,d))%5]]
            if not len(A):break
        npass+=len(A)
        for p1 in A:out.append((p4,p3,p2,p1))
    print('H',h,'P1 hull',dims,'exact',nall,'survivors',npass,flush=True)
    return out

def check_radical(h,viable):
    out=[]
    for p4,p3,p2,p1 in viable:
        # w=e3, scalar projection sees only P3,P2,P1. x,y base coords, z=line variable.
        C=p3[2*10+M3.index((0,0,3))];D=p2[2*6+M2.index((0,0,2))]+np.array([p3[20+M3.index((1,0,2))],p3[20+M3.index((0,1,2))]])@np.array(list(product(range(5),repeat=2))).T
        X=np.array(list(product(range(5),repeat=2)),dtype=np.int64);x,y=X.T
        E=np.full(25,p1[5],dtype=np.int64)
        for v,(i,j,k) in zip(p3[20:],M3):
            if k==1:E+=v*x**i*y**j
        for v,(i,j,k) in zip(p2[12:],M2):
            if k==1:E+=v*x**i*y**j
        if np.all((D*D-3*C*E)%5==0) and (C or np.all(E%5!=0)):out.append((p4,p3,p2,p1))
    print('H',h,'radical survivors',len(out),flush=True)
    return out

def finish(h):
    dirs=load(h);A=norm_p4(h,p4_search(h,dirs));print('normalised',len(A),flush=True)
    expected={(4,0,0):(25,14,14,14),(4,0,1):(25,4,4,4),(4,0,2):(29,65,65,41)}[h]
    assert len(A)==expected[0]
    v=p3_hull(h,dirs,A);v=p3_search(h,v);assert len(v)==expected[1]
    v=p2_search(h,v);assert len(v)==expected[2]
    v=p1_search(h,v);assert len(v)==expected[3]
    v=check_radical(h,v);assert len(v)==0
    return v

if __name__=='__main__':
    for h in [(4,0,0),(4,0,1),(4,0,2)]:finish(h)
