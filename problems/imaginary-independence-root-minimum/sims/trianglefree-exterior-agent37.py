#!/usr/bin/env python3
"""Exact branch/Farkas exclusion of order-29 witnesses with triangle-free exterior.
SciPy/HiGHS proposes LP solutions and rays; all closing rays are checked in integers.
Run with no arguments to exclude all core sizes 4..28.
"""
from math import floor
import numpy as np
from scipy.optimize import linprog
import sys

def mulx(v):
    a,b,c,d=v
    return (-d,a,b-3*d,c)
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def mul(a,k):
    return tuple(x*k for x in a)
u=[(1,0,0,0)]
for j in range(29):
    u.append(add(u[-1],mulx(u[-1])))
x=[mulx(v) for v in u]
xx=[mulx(v) for v in x]

def make(r,m):
    n=2*r-1
    rows=[]; b=[]
    def le(row,cap):
        rows.append(tuple(row)); b.append(cap)
    def eq(row,cap):
        le(row,cap); le(mul(row,-1),-cap)
    for i in range(4):
        eq(tuple(v[i] for v in x[:r]+xx[:r-1]),-u[r][i])
    eq((1,)*r+(0,)*(r-1),m)
    le((0,)*r+(1,)*(r-1),m*m//4)
    le((1,)*n,m+m*m//4)
    for k in range(1,r-1):
        le((0,)*k+(-m,)*(r-k)+(0,)*k+(4,)*(r-1-k),0)
    return rows,b

def farkas(rows,b):
    A=np.asarray(rows,dtype=float); B=np.asarray(b,dtype=float)
    scales=np.maximum(1,np.maximum(np.max(np.abs(A),axis=1),np.abs(B)))
    As=A/scales[:,None]; Bs=B/scales
    res=linprog(np.ones(len(b)),A_ub=np.vstack((-As.T,Bs)),
                b_ub=np.r_[np.zeros(A.shape[1]),-1.],bounds=(0,None),method='highs')
    if res.x is None:
        raise RuntimeError(('no numerical dual',res.message))
    ray=res.x/scales
    for s in (10**6,10**9,10**12,10**15,10**18,10**21):
        lam=[max(0,round(float(z)*s)) for z in ray]
        v=[sum(lam[i]*row[j] for i,row in enumerate(rows)) for j in range(A.shape[1])]
        repair=max(0,-min(v))
        idx=next(i for i,row in enumerate(rows) if all(t==1 for t in row))
        lam[idx]+=repair
        if (all(z>=0 for z in lam)
            and all(sum(lam[i]*row[j] for i,row in enumerate(rows))>=0 for j in range(A.shape[1]))
            and sum(l*z for l,z in zip(lam,b))<0):
            return lam
    raise RuntimeError('uncertified infeasible node')

def check_ray(rows,b,lam):
    if not (len(lam)==len(rows) and all(type(z)==int and z>=0 for z in lam)
            and all(sum(l*row[j] for l,row in zip(lam,rows))>=0 for j in range(len(rows[0])))
            and sum(l*z for l,z in zip(lam,b))<0):
        raise RuntimeError('invalid integer Farkas ray')

def prove(r,m):
    if not (4<=r<=28 and m==29-r):
        raise ValueError('core size outside stated proof range')
    rows,b=make(r,m); n=2*r-1
    nodes=0; leaves=0; mantel=0; varsplit=0; maxdepth=0
    def rec(rows,b,depth=0):
        nonlocal nodes,leaves,mantel,varsplit,maxdepth
        nodes+=1; maxdepth=max(maxdepth,depth)
        A=np.asarray(rows,dtype=float); B=np.asarray(b,dtype=float)
        scale=np.maximum(1,np.maximum(np.max(np.abs(A),axis=1),np.abs(B)))
        res=linprog(np.zeros(n),A_ub=A/scale[:,None],b_ub=B/scale,bounds=(0,None),method='highs')
        if res.status==2:
            lam=farkas(rows,b)
            check_ray(rows,b,lam)
            leaves+=1
            return
        if res.status!=0:
            raise RuntimeError((r,res.status,res.message))
        v=res.x
        violations=[]
        for k in range(1,r-1):
            a=sum(v[k:r]); e=sum(v[r+k:])
            t=min(m,max(0,floor(a+1e-7)))
            if e>t*t//4+1e-7:
                violations.append((e-t*t//4,k,t))
        if violations:
            _,k,t=max(violations)
            ar=(0,)*k+(1,)*(r-k)+(0,)*(r-1)
            er=(0,)*r+(0,)*k+(1,)*(r-1-k)
            mantel+=1
            rec(rows+[ar,er],b+[t,t*t//4],depth+1)
            rec(rows+[mul(ar,-1)],b+[-t-1],depth+1)
            return
        fracs=[(abs(z-round(z)),j,z) for j,z in enumerate(v) if abs(z-round(z))>1e-7]
        if fracs:
            _,j,z=max(fracs); t=floor(z)
            a=tuple(int(i==j) for i in range(n))
            varsplit+=1
            rec(rows+[a],b+[t],depth+1)
            rec(rows+[mul(a,-1)],b+[-t-1],depth+1)
            return
        w=[round(z) for z in v]
        if all(sum(a*z for a,z in zip(row,w))<=cap for row,cap in zip(rows,b)) and all(z>=0 for z in w):
            raise RuntimeError(('integer survivor',r,m,w))
        raise RuntimeError(('ambiguous numerical LP',r,m,v))
    rec(rows,b)
    if not (nodes==2*leaves-1 and leaves==mantel+varsplit+1):
        raise RuntimeError('incomplete branch traversal')
    print('PASS',r,m,'nodes',nodes,'leaves',leaves,'mantel',mantel,
          'varsplit',varsplit,'maxdepth',maxdepth,flush=True)
    return nodes,leaves,mantel,varsplit

if __name__=='__main__':
    rs=[int(z) for z in sys.argv[1:]] or list(range(4,29))
    stats=[prove(r,29-r) for r in rs]
    print('TOTAL',tuple(map(sum,zip(*stats))))
