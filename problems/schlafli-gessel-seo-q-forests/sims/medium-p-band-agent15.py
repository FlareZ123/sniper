#!/usr/bin/env python3
"""Continuous rho=0 band, p in [1/2,5/8]."""
import importlib.util
from pathlib import Path
import numpy as np
from functools import lru_cache
import sys,time
spec=importlib.util.spec_from_file_location('continuous',Path(__file__).with_name('continuous-p-frontier-agent15.py'))
c=importlib.util.module_from_spec(spec);spec.loader.exec_module(c)
I=c.I
@lru_cache(maxsize=1024)
def hc(a,b,N):
    p=I(a,b);den=I(1);ds=[den]
    for j in range(1,81):
        den=den*(1-c.power(p,2*j))
        if j<=N+9:ds.append(den)
    C=den*I((1-c.power(p,162)/(1-p.sqr())).l,1)
    k=np.arange(N+10);d=I(np.array([a.l for a in ds]),np.array([a.h for a in ds]))
    ck=c.power(p,k*k)/d
    j=np.arange(N);r=np.arange(N,N+10)
    T=ck[r[:,None]-j[None,:]]
    return -C*c.mat(T.T(),T)+I(-2.**-130,0)
def correction(p,N):return hc(float(p.l),float(p.h),N)
c.correction=correction
def derivative(box,N=40,delta=2.**-12):
    a,b,l,h=box;p=I(a,b);L=I(l,h);pc=I((a+b)/2);lc=I((l+h)/2)
    hp=(b-a)/2;hl=(h-l)/2
    Jc=c.jet(pc,lc,1,N);Jb=c.jet(p,L,1,N,True)
    R=Jc[0].mid();D=R[1:,1:]
    try:
        u0=np.r_[1,-np.linalg.solve(D,R[1:,0])]
        u1=np.r_[0,-np.linalg.solve(D,(Jc[1].mid()@u0)[1:])]*hp
        u2=np.r_[0,-np.linalg.solve(D,(Jc[2].mid()@u0)[1:])]*hl
    except np.linalg.LinAlgError:return False
    U={(0,0):I(u0),(1,0):I(u1),(0,1):I(u2)}
    umax=c.polyabs(U);unorm=c.norm2(umax)
    A,E=c.taylor(Jc,Jb,hp,hl)
    AU=c.polymul(A,U,c.mat)
    res=c.up(c.polyabs({k:v[1:] for k,v in AU.items()})+c.mat(E,umax).h[1:])
    head=c.norm2(res);r=2.**-36;rp=2.**-39
    tails=c.power(I(b),(N-np.arange(N))**2)
    tail=c.up(2*c.dot(umax,tails).h+c.up(r*unorm))
    rn=c.up(head+tail);e=c.up(rn/delta)
    A1,E1=c.taylor(Jc,Jb,hp,hl,True)
    A1U=c.polymul(A1,U,c.mat);UA1U=c.polymul(U,A1U,c.dot)
    dv=c.polybound(UA1U)
    dr=c.dot(umax,c.mat(E1,umax)).h
    upper=c.up(dv.h+dr)
    v=c.up(c.polyabs({k:x[1:] for k,x in A1U.items()})+c.mat(E1,umax).h[1:])
    vnorm=c.up(c.norm2(v)+c.up(rp*unorm))
    normR=c.up(c.row_norm(Jb[2])+rp)
    upper=c.up(upper+c.up(2*e*vnorm))
    upper=c.up(upper+c.up(c.up(e*e)*normR))
    return bool(upper<0)
def negative(box,N=12):
    a,b,l,h=box;p=I(a,b);L=I(l,h);pc=I((a+b)/2);lc=I((l+h)/2)
    hp=(b-a)/2;hl=(h-l)/2
    Jc=c.jet(pc,lc,1,N);Jb=c.jet(p,L,1,N)
    R=Jc[0].mid();R=(R+R.T)/2
    try:_,V=np.linalg.eigh(R);u=I(V[:,0])
    except np.linalg.LinAlgError:return False
    A,E=c.taylor(Jc,Jb,hp,hl)
    z=c.polybound({k:c.dot(u,c.mat(v,u)) for k,v in A.items()})
    rem=c.dot(u.abs(),c.mat(E,u.abs())).h
    return bool(c.up(z.h+rem)<0)
def intersects(box,kind):
    a,b,l,h=box
    low=lambda p:17.5-16.3125*p
    high=lambda p:18.-16.3125*p
    if kind=='pos':return l<=low(a)
    if kind=='der':return l<=high(a) and h>=low(b)
    if kind=='neg':return h>=high(b)
    return l<=high(a)
def run(kind):
    l,h={'pd0':(0.,10.),'pd3':(0.,10.),'pos':(0.,10.),'der':(7.,10.),'neg':(7.,60.)}[kind]
    stack=[((.5,.625,l,h),0)];n=fail=skip=deep=0
    start=time.monotonic()
    while stack:
        box,dep=stack.pop()
        if not intersects(box,kind):skip+=1;continue
        if kind=='pd0':ok=c.pd_box(box,0,2.**-10,32)
        elif kind=='pd3':ok=c.pd_box(box,3,2.**-6,32)
        elif kind=='pos':ok=c.pd_box(box,1,2.**-18,32)
        elif kind=='der':ok=derivative(box)
        else:ok=negative(box)
        if ok:n+=1;deep=max(deep,dep)
        else:
            fail+=1
            if fail>1000000 or dep>=45:raise RuntimeError(('failed',kind,box,dep,n,fail))
            a,b,l,h=box
            if (b-a)*40>(h-l):
                m=(a+b)/2;sub=[(a,m,l,h),(m,b,l,h)]
            else:
                m=(l+h)/2;sub=[(a,b,l,m),(a,b,m,h)]
            stack.extend((v,dep+1) for v in sub)
        if (n+fail)%500==0:print(kind,'accepted',n,'split',fail,'skipped',skip,'pending',len(stack),'seconds',round(time.monotonic()-start,1),flush=True)
    print(kind,'PASS','accepted',n,'split',fail,'skip',skip,'maxdepth',deep,'seconds',round(time.monotonic()-start,1),flush=True)
if __name__=='__main__':
    for kind in sys.argv[1:] or ['pd0','pd3','pos','der','neg']:run(kind)
