#!/usr/bin/env python3
"""Exact prefactor bounds from the independently aggregated rooted states."""
from mean_fort_dissymmetry import *

def deriv_bounds(z,by,weighted=True):
    out=[[0,0] for _ in range(4)]
    for n,cur in enumerate(by[1:],1):
        w=z**n; tot=sum(cur.values()); base=n*w*w/z
        v=tot*base/(1-w);outward_add(out[0],v,v)
        if not weighted:continue
        ccount=Counter(); bsum=Counter(); asum=0
        for (a,b,c,d),m in cur.items():
            ccount[c]+=m;bsum[c]+=m*b;asum+=m*a
        for c,m in ccount.items():
            if c==0:continue
            v=c*w
            e=m*c*c*base/(1-v);f=bsum[c]*c*base*(2-v)/(1-v)**2
            outward_add(out[1],e,e);outward_add(out[2],f,f)
        h=asum*base*(2-w)/(1-w)**2
        outward_add(out[3],h,h)
    N=len(by)-1
    def series(q):return q**(N+1)*((N+1)-N*q)/(1-q)**2/z
    t=[series(3*z*z)/(1-z**(N+1))]
    if weighted:
        q=series(3*P*P*z*z);v=(P*z)**(N+1)
        t += [q/(1-v),2*q/(1-v)**2,2*series(3*P*z*z)/(1-z**(N+1))**2]
    vals=[]
    for a,b in zip(out,t):
        l,h=scaled(a);vals.append((l,h+b))
    return vals

def prefactor_bounds(by):
    r0,r1=Q(3089,10000),Q(3091,10000);rho0,rho1=Q(3383,10000),Q(3384,10000)
    t0=tail_bounds(r0,by);t1=tail_bounds(r1,by)
    R0=rooted_interval(r0,t0[0])[0];R1=rooted_interval(r1,t1[0])[1]
    H0,H1=t0[3][0],t1[3][1];q0,q1=1+t0[2][0],1+t1[2][1]
    y0,y1=critical_y(R1,q1)[0],critical_y(R0,q0)[1]
    d0=[a[0] for a in deriv_bounds(r0,by)];d1=[a[1] for a in deriv_bounds(r1,by)]
    Rp0=R0*(1/r1+d0[0])/(1-R0);Rp1=R1*(1/r0+d1[0])/(1-R1)
    A0=y0*(q0+y0);A1=y1*(q1+y1)
    Q0=1/r1+d0[1]+Rp0*(A0+H0)+R0*(d0[3]+d0[2]*y0)
    Q1=1/r0+d1[1]+Rp1*(A1+H1)+R1*(d1[3]+d1[2]*y1)
    # rho*Q_R = 1+rho*L'(rho), increasing.
    v0=1+rho0*deriv_bounds(rho0,by,False)[0][0]
    v1=1+rho1*deriv_bounds(rho1,by,False)[0][1]
    C2lo=(r0*Q0)**3*(q0+2*y0)**2/(v1**3*(1/y0**2+2*R1))
    C2hi=(r1*Q1)**3*(q1+2*y1)**2/(v0**3*(1/y1**2+2*R0))
    from math import sqrt
    print('r Q range',float(r0*Q0),float(r1*Q1),'rho Q_R',float(v0),float(v1),'C range',sqrt(float(C2lo)),sqrt(float(C2hi)))
    assert Q(677,100)**2 < C2lo < C2hi < Q(685,100)**2
    print('PASS 6.77 < prefactor C < 6.85')

if __name__=='__main__':prefactor_bounds(states(N))
