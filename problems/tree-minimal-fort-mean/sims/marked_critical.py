#!/usr/bin/env python3
"""Certified boxes for joint asymptotic mean and covariance, exact fractions.
Aggregate jets by the unmarked C value before rational arithmetic.
"""
from marked_fort_jets import states, add, scale, Z, I
from mean_fort_dissymmetry import outward_add, scaled, log_iv, rooted_interval, critical_y, P
from fractions import Fraction as Q
from collections import defaultdict

# Jets in (alpha,t,s), value then gradient then symmetric Hessian.
ZZ=(0,)*10
ij=[(i,j) for i in range(3) for j in range(i,3)]
def jet(n,j):
    a,b,c,d,e,f=j
    return (a,n*a,b,c,n*n*a,n*b,n*c,d,e,f)
def zero(a):return (0,*a[1:])
def mul(a,b):
    return (a[0]*b[0],*(a[1+i]*b[0]+a[0]*b[1+i] for i in range(3)),*(a[4+k]*b[0]+a[1+i]*b[1+j]+a[1+j]*b[1+i]+a[0]*b[4+k] for k,(i,j) in enumerate(ij)))
def aggregate(by):
    out=[None]
    for n,cur in enumerate(by[1:],1):
        groups={};asum=Z;count=0
        for (a,b,c,d),m in cur.items():
            asum=add(asum,scale(a,m));count+=m
            if c[0]==0:continue
            C=zero(jet(n,c));B=jet(n,b);CC=mul(C,C);BC=mul(B,C);BCC=mul(B,CC)
            if c[0] not in groups:groups[c[0]]=[0,ZZ,ZZ,ZZ,ZZ,ZZ]
            g=groups[c[0]];g[0]+=m
            for i,j in enumerate((C,CC,B,BC,BCC),1):g[i]=add(g[i],scale(j,m))
        out.append((count,asum,groups));print('aggregate',n,len(groups),flush=True)
    return out

def sumtail(q,N,d):
    a=N+1
    if d==0:return q**a/(1-q)
    if d==1:return q**a*(a-(a-1)*q)/(1-q)**2
    return q**a*(a*a+(-2*a*a+2*a+1)*q+(a-1)**2*q*q)/(1-q)**3

def inner(v,d):
    if d==0:return 1/(1-v)
    if d==1:return (2-v)/(1-v)**2
    return (4-3*v+v*v)/(1-v)**3

def tails(z,agg):
    accum=[[[0,0] for _ in range(10)] for _ in range(4)]
    def record(idx,lo,hi):
        for a,b,o in zip(lo,hi,accum[idx]):outward_add(o,a,b)
    def singlelog(c,w,cnt,C,CC):
        v=c*w;l,h=log_iv(v);d1=v/(1-v);d2=1/(1-v)**2
        rest=add(scale(C,w*d1),scale(CC,w*w*d2/2))
        return add((cnt*l,0,0,0,0,0,0,0,0,0),rest),add((cnt*h,0,0,0,0,0,0,0,0,0),rest)
    def rational(c,w,B,BC,BCC):
        v=c*w
        return add(add(scale(B,w*v/(1-v)),scale(BC,w*w/(1-v)**2)),scale(BCC,w**3/(1-v)**3))
    for n,(cnt,asum,groups) in enumerate(agg[1:],1):
        w=z**n;W=zero(jet(n,I));WW=mul(W,W)
        l,h=singlelog(1,w,cnt,scale(W,cnt),scale(WW,cnt));record(0,l,h)
        for c,(m,C,CC,B,BC,BCC) in groups.items():
            l,h=singlelog(c,w,m,C,CC);record(1,l,h);a=rational(c,w,B,BC,BCC);record(2,a,a)
        A=jet(n,asum);a=rational(1,w,A,mul(A,W),mul(A,WW));record(3,a,a)
    N=len(agg)-1; qvals=[(3*z*z,z**(N+1)),(3*P*P*z*z,(P*z)**(N+1)),(3*P*P*z*z,(P*z)**(N+1)),(3*P*z*z,z**(N+1))];ans=[]
    for i,(q,v) in enumerate(qvals):
        lo=[];hi=[]
        for j,d in enumerate((0,1,1,1,2,2,2,2,2,2)):
            a,b=scaled(accum[i][j]);lo.append(a);hi.append(b+sumtail(q,N,d)*inner(v,d))
        ans.append((lo,hi))
    return ans

# Extend to jets in (alpha,t,s,beta).
IJ=[(i,j) for i in range(4) for j in range(i,4)]
def ext(a):
    h=dict(zip(ij,a[4:]));return (a[0],*a[1:4],0,*(h.get((i,j),0) for i,j in IJ))
def mul4(a,b):
    return (a[0]*b[0],*(a[i+1]*b[0]+a[0]*b[i+1] for i in range(4)),*(a[5+k]*b[0]+a[i+1]*b[j+1]+a[j+1]*b[i+1]+a[0]*b[5+k] for k,(i,j) in enumerate(IJ)))
def mono4(x,i):return (x,*(x if j==i else 0 for j in range(4)),*(x if j==k==i else 0 for j,k in IJ))
class IV:
    def __init__(self,l,h=None):self.l=Q(l);self.h=Q(l if h is None else h);assert self.l<=self.h
    def __add__(a,b):b=iv(b);return IV(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return IV(-a.h,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):b=iv(b);c=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h];return IV(min(c),max(c))
    __rmul__=__mul__
    def __truediv__(a,b):b=iv(b);assert b.l*b.h>0;return a*IV(1/b.h,1/b.l)
    def __repr__(a):return '[%.10g, %.10g]'%(a.l,a.h)
def iv(a):return a if isinstance(a,IV) else IV(a)

def moment_boxes(agg):
    r0,r1=Q(3089,10000),Q(3091,10000);t0=tails(r0,agg);t1=tails(r1,agg)
    R0=rooted_interval(r0,(t0[0][0][0],t0[0][1][0]))[0];R1=rooted_interval(r1,(t1[0][0][0],t1[0][1][0]))[1]
    L0,L1=t0[0][0],t1[0][1]
    d0=R0*(1+L0[1])/(1-R0);d1=R1*(1+L1[1])/(1-R1)
    dd0=d0*(1+L0[1])/(1-R0)**2+R0*L0[4]/(1-R0);dd1=d1*(1+L1[1])/(1-R1)**2+R1*L1[4]/(1-R1)
    y0=critical_y(R1,1+t1[2][1][0])[0];y1=critical_y(R0,1+t0[2][0][0])[1]
    def psi(R,d,dd,y,tail):
        R=ext((R,d,0,0,dd,0,0,0,0,0));y=mono4(y,3);v=mono4(1,2);E,F,H=map(ext,tail)
        return add(E,mul4(R,add(add(H,y),mul4(v,add(mul4(F,y),mul4(y,y))))))
    low=psi(R0,d0,dd0,y0,[x[0] for x in t0[1:]]);high=psi(R1,d1,dd1,y1,[x[1] for x in t1[1:]])
    box=[IV(l,h) for l,h in zip(low,high)];g=box[1:5];H=dict(zip(IJ,box[5:]));H.update({(j,i):x for (i,j),x in list(H.items())})
    den=1+g[0];mu=[(g[i]+int(i==1))/den for i in (1,2)];v=[H[3,i]-mu[j]*H[3,0] for j,i in enumerate((1,2))]
    cov=[[(H[i,j]-mu[a]*H[0,j]-mu[b]*H[i,0]+mu[a]*mu[b]*H[0,0]-v[a]*v[b]/H[3,3])/den for b,j in enumerate((1,2))] for a,i in enumerate((1,2))]
    print('r,R,y',IV(r0,r1),IV(R0,R1),IV(y0,y1),flush=True);print('mean',mu,'covariance',cov,flush=True)
    for x,l,h in [(mu[0],'.3062','.3081'),(mu[1],'.0817','.08271'),(cov[0][0],'.3155','.3513'),(cov[0][1],'.1039','.1249'),(cov[1][1],'.0565','.0709')]:
        assert Q(l)<x.l<=x.h<Q(h)
    assert cov[0][0].l*cov[1][1].l>cov[0][1].h**2
    print('PASS exact rational marked mean and covariance boxes',flush=True)
    return mu,cov
if __name__=='__main__':moment_boxes(aggregate(states(16)))
