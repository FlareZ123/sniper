#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import product,combinations
from math import comb,prod,isqrt,factorial,ceil
from functools import lru_cache
from fiverow37 import X,Y,Z,C,H,W,icbrt
P0=128

def intervals(c):return list(zip((0,)+c,c+(5,)))
def groupspec(box,c):return [(sum(box[i][0] for i in range(l,r)),r-l,all(box[i][1] for i in range(l,r))) for l,r in intervals(c)]
def R(u,v,k,l):return F(prod(u+v+j for j in range(1,k+l+1)),prod(u+j for j in range(1,k+1))*prod(v+j for j in range(1,l+1)))
@lru_cache(maxsize=200000)
def minR(u,fu,v,fv,k,l,minm=0):
 if fu and fv:return R(u,v,k,l)
 if fu:return minR(v,fv,u,fu,l,k,minm)
 if fv:
    u=max(u,minm-v,ceil(F(k*v,l))-1)
    return R(u,v,k,l)
 m=max(u+v,minm);Q=k+l
 am=F(prod(m+j for j in range(1,Q+1)),1)/(F(k,Q)**k*F(l,Q)**l*(m+F(Q+2,2))**Q)
 return max(F(comb(Q,k)),am)

def rlower(box,d,c,p0=P0):
 cut=next(iter(set(d)-set(c)));l=max([0]+[x for x in c if x<cut]);r=min([5]+[x for x in c if x>cut]);u=sum(x[0] for x in box[l:cut]);v=sum(x[0] for x in box[cut:r]);fu=all(x[1] for x in box[l:cut]);fv=all(x[1] for x in box[cut:r]);
 outside=box[:l]+box[r:];minm=p0-sum(x[0] for x in outside) if all(x[1] for x in outside) else 0
 return minR(u,fu,v,fv,cut-l,r-cut,minm)

def mmin(box,c,p0=P0):
 g=[u+k for u,k,f in groupspec(box,c)];g.sort();n=max(p0+5,sum(g));r=n;M=1
 for s in g[:-1]:M*=comb(r,s);r-=s
 return M

def sq_up(x):
 x=F(x);num=(x.numerator*10**6+x.denominator-1)//x.denominator
 return F(isqrt(num-1)+1 if num else 0,1000)

def root_lower(n,d):return isqrt(n) if d==2 else icbrt(n)

def certbox(box,p0=P0,detail=False):
 M={c:mmin(box,c,p0) for c in C};r={(d,c):rlower(box,d,c,p0) for d in C for c in C if len(d)==len(c)+1 and set(c)<set(d)}
 h=[6,2,2,6];s=[31,24,24,31];u=[10,9,9,10];e=[11,5,5,11];f=[6,4,4,6];K={};J={};Q={};sx={}
 for i,c in enumerate(X):
    z=r[c,W];m=M[c];rt=root_lower(m,3);hc=icbrt(h[i]-1)+1
    co=F(3*h[i],p0)+F(4*hc*hc,rt)+F(12*hc,rt*rt)+F(9,m)
    J[c]=F(3*h[i],p0*p0)+F(6*hc,rt*rt)+F(9,m)
    Q[c]=F(h[i],p0**3)+F(3,m)
    K[c]=e[i]+co+F(s[i],1)/z
    low=f[i]-J[c]-F(u[i],1)/z
    if low<0:return '3X',None
    sx[c]=low
 if max(sx[c]*r[c,W] for c in X)<3:return '3W',None
 a2={};k2={}
 for c in X:
    ds=[d for d in Y if set(c)<set(d)];tot=sum(r[d,c] for d in ds)
    for d in ds:
        a2[d,c]=r[d,c]/tot;k2[d,c]=K[c]*a2[d,c]+F(1,M[c])
 def overhead(x,m):return 3*sq_up(x)/isqrt(m)+F(4,m)
 hy={d:(2 if max(set(H)-set(d))-min(set(H)-set(d))==1 else 1) for d in Y};ey={d:hy[d]+1 for d in Y}
 ly={};ey0={};lowY={};highY={};d3={};supper={}
 for d in Y:
    cs=[c for c in X if set(c)<set(d)]
    if sum(k2[d,c]/r[d,c] for c in cs)>hy[d]:return '2',None
    ly[d]=F(2*hy[d],p0)+overhead(hy[d],M[d])+sum(overhead(k2[d,c],M[c])/r[d,c] for c in cs)
    ey0[d]=F(1,M[d])+sum(F(1,M[c])/r[d,c] for c in cs)
    lowY[d]=1-F(hy[d],p0*p0)-2*ey0[d];d3[d]=ey[d]+ly[d]
    highY[d]=1+d3[d]/p0+F(2,M[d])
    if lowY[d]<0:return '4Y',None
 for i,c in enumerate(X):
    ds=[d for d in Y if set(c)<set(d)]
    supper[c]=f[i]+2*K[c]/p0+sum(overhead(k2[d,c],M[c]) for d in ds)
 a3={};k3={};qz={}
 for c in Y:
    ds=[d for d in Z if set(c)<set(d)];tot=sum(r[d,c] for d in ds)
    for d in ds:a3[d,c]=r[d,c]/tot;k3[d,c]=d3[c]*a3[d,c]+F(1,M[c])
 for d in Z:
    cs=[c for c in Y if set(c)<set(d)]
    if sum(k3[d,c]/r[d,c] for c in cs)>1:return '3',None
    qz[d]=F(1,p0)+F(1,M[d])+sum(F(1,M[c])/r[d,c] for c in cs)
 dis=[c for c in Y if hy[c]==1];load=max(sum(highY[c]/r[d,c] for c in dis if set(c)<set(d)) for d in Z)
 theta=min(F(1),1/load) if load else F(1)
 alpha={d:1/r[H,d] for d in Z}
 lh=sum((1+qz[d])*alpha[d] for d in Z)
 for c in dis:
    ds=[d for d in Z if set(c)<set(d)]
    sav=max(F(0),theta*lowY[c]-F(1,M[c]));lh-=sav*alpha[ds[0]]*alpha[ds[1]]
 if lh>1:return '4H',None
 a4={};d4={};
 for c in X:
    d4[c]=1+2/r[c,W]+Q[c]+supper[c]/p0+F(1,M[c])
    ds=[d for d in Y if hy[d]==2 and set(c)<set(d)];tot=sum(r[d,c] for d in ds)
    for d in ds:a4[d,c]=r[d,c]/tot
 for d in Y:
    if hy[d]!=2:continue
    load=sum((d4[c]*a4[d,c]+F(1,M[c]))/r[d,c] for c in X if (d,c) in a4)
    if load>lowY[d]:return '4X',None
 return 'ok',(a2,a3,a4,theta,lh) if detail else None

def boxes(K=5,p0=P0):
 for i in range(5):
    for vals in product(range(K+1),repeat=4):
        if 0 not in vals:continue
        b=[(v,v<K) for v in vals];b.insert(i,((p0+4)//5,False));yield tuple(b)

def prior_box(b):
    pos=tuple(i for i,(u,f) in enumerate(b) if u>0)
    if pos==(0,4):return True
    return (pos==(0,1) and b[1][0]>=4) or (pos==(3,4) and b[3][0]>=4)

if __name__=='__main__':
 import sys,time
 K=int(sys.argv[1]) if len(sys.argv)>1 else 5;p0=int(sys.argv[2]) if len(sys.argv)>2 else P0
 from collections import Counter
 cc=Counter();fail=[];st=time.monotonic()
 for b in boxes(K,p0):
    if sum(not f for u,f in b)==1 and sum(u for u,f in b if f)<=5:
        cc['near']+=1;continue
    z,_=certbox(b,p0)
    if z!='ok':
        if prior_box(b):z='prior-run'
        else:fail.append((z,b))
    cc[z]+=1
 print(cc,'seconds',time.monotonic()-st);print('fail',fail[:100])
 assert not fail
