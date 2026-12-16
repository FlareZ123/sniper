#!/usr/bin/env python3
"""Exact order-25 exclusion for K4-free exterior; requires scipy/numpy.
No numerical LP infeasibility is trusted without an exact checked Farkas ray.
"""
from math import floor, isqrt
from pathlib import Path
import importlib.util
import numpy as np
from scipy.optimize import linprog
import sys
spec = importlib.util.spec_from_file_location("trianglefree37", Path(__file__).with_name("trianglefree-exterior-agent37.py"))
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
u, x, xx, mulx, mul, check_ray, farkas = (getattr(base,k) for k in ("u","x","xx","mulx","mul","check_ray","farkas"))
xxx=[mulx(v) for v in xx]

def make(r,m):
    n=3*r-3;rows=[];b=[]
    def le(row,cap):rows.append(tuple(row));b.append(cap)
    def eq(row,cap):le(row,cap);le(mul(row,-1),-cap)
    def row(s,k):
        off=[0,r,2*r-1][s-1];size=r+1-s
        return (0,)*(off+k)+(1,)*(size-k)+(0,)*(n-off-size)
    for i in range(4):eq(tuple(v[i] for v in x[:r]+xx[:r-1]+xxx[:r-2]),-u[r][i])
    eq(row(1,0),m)
    le(row(2,0),m*m//3);le(row(3,0),m*m*m//27)
    le((1,)*n,m+m*m//3+m*m*m//27)
    for k in range(r-1):
        a=row(1,k);e=row(2,k)
        le(tuple(3*z-m*w for z,w in zip(e,a)),0)
        if k<r-2:
            t=row(3,k);le(tuple(9*z-m*w for z,w in zip(t,e)),0)
    return rows,b,row

def prove(r,m):
    rows,b,row=make(r,m);n=3*r-3
    nodes=0;leaves=0;steps=0;varsplit=0;maxdepth=0
    def rec(rows,b,depth=0):
        nonlocal nodes,leaves,steps,varsplit,maxdepth
        nodes+=1;maxdepth=max(maxdepth,depth)
        A=np.asarray(rows,dtype=float);B=np.asarray(b,dtype=float)
        scale=np.maximum(1,np.maximum(np.max(np.abs(A),axis=1),np.abs(B)))
        res=linprog(np.zeros(n),A_ub=A/scale[:,None],b_ub=B/scale,bounds=(0,None),method='highs')
        if res.status==2:
            lam=farkas(rows,b);check_ray(rows,b,lam);leaves+=1;return
        if res.status!=0:raise RuntimeError((r,res.status,res.message))
        v=res.x; violations=[]
        for k in range(r-1):
            a=sum(v[k:r]);e=sum(v[r+k:2*r-1]);aa=min(m,max(0,floor(a+1e-7)))
            bound_e=aa*aa//3
            if e>bound_e+1e-7:violations.append((e-bound_e,1,k,aa))
            if k<r-2:
                t=sum(v[2*r-1+k:]);ee=min(m*m//3,max(0,floor(e+1e-7)))
                bound_t=isqrt(ee**3//27)
                if t>bound_t+1e-7:violations.append((t-bound_t,2,k,ee))
                bound_t2=aa*aa*aa//27
                if t>bound_t2+1e-7:violations.append((t-bound_t2,1,k,aa))
        if violations:
            _,s,k,t=max(violations)
            ar=row(s,k); rr=[ar]; bb=[t]
            if s==1:
                rr.append(row(2,k));bb.append(t*t//3)
                if k<r-2:
                    rr.append(row(3,k));bb.append(t*t*t//27)
                    rr.append(tuple(9*z-t*w for z,w in zip(row(3,k),row(2,k))));bb.append(0)
            else:rr.append(row(3,k));bb.append(isqrt(t**3//27))
            steps+=1
            rec(rows+rr,b+bb,depth+1)
            rec(rows+[mul(ar,-1)],b+[-t-1],depth+1)
            return
        fracs=[(abs(z-round(z)),j,z) for j,z in enumerate(v) if abs(z-round(z))>1e-7]
        if fracs:
            _,j,z=max(fracs);t=floor(z);a=tuple(int(i==j) for i in range(n));varsplit+=1
            rec(rows+[a],b+[t],depth+1)
            rec(rows+[mul(a,-1)],b+[-t-1],depth+1)
            return
        w=[round(z) for z in v]
        if all(sum(a*z for a,z in zip(row,w))<=cap for row,cap in zip(rows,b)) and all(z>=0 for z in w):
            raise RuntimeError(('integer survivor',r,m,w))
        raise RuntimeError(('ambiguous numerical LP',r,m,v))
    rec(rows,b)
    if nodes!=2*leaves-1 or leaves!=steps+varsplit+1:
        raise RuntimeError("incomplete branch traversal")
    print('PASS',r,m,'nodes',nodes,'leaves',leaves,'steps',steps,'varsplit',varsplit,'maxdepth',maxdepth,flush=True)
    return nodes,leaves,steps,varsplit

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 25
    if not 5<=N<=29:raise ValueError("supported order: 5..29")
    rs=[int(z) for z in sys.argv[2:]] or list(range(4,N))
    if not all(4<=r<N for r in rs):raise ValueError("core range: 4..N-1")
    stats=[prove(r,N-r) for r in rs]
    print('TOTAL',tuple(map(sum,zip(*stats))))
