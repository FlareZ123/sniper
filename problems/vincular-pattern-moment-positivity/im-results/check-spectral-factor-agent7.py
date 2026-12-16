#!/usr/bin/env python3
"""Exact corrected-head certificate for Class 1 q>=121/81.
NumPy floating Cholesky proposes factors; every acceptance test is integer/rational.
"""
import math
import functools
from fractions import Fraction as Q
import numpy as np

N2=72
S2=10**16
S3=10**12
Sratio=S2//S3
T2=Q(9,11)
R2=T2*T2

def cdiv(a,b): return -(-a//b)
def scale_hi(q,s=S2): return cdiv(q.numerator*s,q.denominator)

def rank_exact(t,N):
    r=t*t;u=[Q(1)];A=[Q(1),Q(1)]
    for n in range(1,N):
        p=[r**d*u[d] for d in range(n)]
        su=sum(p);pre=Q(0);v=[]
        for e in range(n+1):
            v.append(su+r**(n-1)*pre)
            if e<n:
                su-=p[e];pre+=u[e]
        u=v;A.append(sum(u))
    return A,u

def analytic_checks():
    T,R=T2,R2
    w=[Q(1),Q(21,10),Q(3),Q(3),Q(3),Q(2),Q(2),Q(2),Q(1)]
    assert all(R**d*sum(w[:d+1])<=w[d] for d in range(1,9))
    assert R*(sum(w)+1)<=sum(w)
    A,u=rank_exact(T,25)
    W25=sum(v*(w[d] if d<len(w) else 1) for d,v in enumerate(u))
    tail=3*R**24*(25-24*R)/(1-R)**2
    assert 0<tail<1 and max(A)<500 and W25/(1-tail)<500
    cmin=math.prod(1-R**j for j in range(1,50))*(1-R**50/(1-R))
    assert cmin>Q(1,15)
    gmax=math.prod(1+T*R**j for j in range(50))/(1-T*R**50/(1-R))
    hmax=1/(math.prod(1-T*R**j for j in range(50))*(1-T*R**50/(1-R)))
    assert gmax<8 and hmax<43
    assert 500+7500*R/(1-R)<16000
    assert 16000*R+7500*R**2/(2*(1-R))<16000
    assert 16000*(1/(1-R)+R/(2*(1-R)**2))<100000
    assert 1+2*(T+T**4/(1-T**5))<5
    assert R*Q(109,108)<1
    eps=5*100000*108*R**106+2*1500*T**(37**2)/(1-T**75)
    assert eps*43**2<Q(3,64000) and eps*43**2<Q(1,15)
    assert 500/(Q(5,7))+500<=1500
    assert 2*500*8*15*T**676/(1-T**53)<Q(1,S2)
    assert Q(62,61)*Q(123,121)*R<Q(3,4)
    assert Q(62,61)**2*R**2<Q(3,4)
    assert 4*2*61*T**121/(1-R)<Q(1,1000)
    assert 4*(2*61*121*T**120/(1-R)+(122)**2*T**242/(1-R)**2)<Q(1,1000)

C0tail=scale_hi(R2**51/(1-R2))
Ltail=scale_hi(100000*(2*N2)*R2**(2*N2-2))

@functools.lru_cache(maxsize=32)
def correction_data(t):
    a,b=t.numerator,t.denominator
    pmax=max((N2-1)**2,4*N2,2*60,26**2)
    lp=[S2];up=[S2]
    for _ in range(pmax):
        lp.append(lp[-1]*a//b);up.append(cdiv(up[-1]*a,b))
    l=[S2];u=[S2];al=[S2,S2];au=[S2,S2]
    for n in range(1,2*N2):
        lprod=[lp[2*d]*l[d]//S2 for d in range(n)]
        uprod=[cdiv(up[2*d]*u[d],S2) for d in range(n)]
        ls=sum(lprod);us=sum(uprod);lpre=upre=0
        ln=[];un=[]
        for e in range(n+1):
            ln.append(ls+lp[2*(n-1)]*lpre//S2)
            un.append(us+cdiv(up[2*(n-1)]*upre,S2))
            if e<n:
                ls-=lprod[e];us-=uprod[e];lpre+=l[e];upre+=u[e]
        l,u=ln,un;al.append(sum(l));au.append(sum(u))
    Llo=l[0];Lhi=u[0]+Ltail
    clo=chi=S2
    for j in range(1,51):
        clo=clo*(S2-up[2*j])//S2
        chi=cdiv(chi*(S2-lp[2*j]),S2)
    clo=clo*(S2-C0tail)//S2
    dlo=dhi=elo=ehi=0
    for j in range(1,61):
        lo,hi=lp[2*j],up[2*j]
        dlo+=2*j*lp[2*j-1]*S2//(S2-lo)
        dhi+=cdiv(2*j*up[2*j-1]*S2,S2-hi)
        elo+=2*j*(2*j-1)*lp[2*j-2]*S2//(S2-lo)
        ehi+=cdiv(2*j*(2*j-1)*up[2*j-2]*S2,S2-hi)
        elo+=(2*j)**2*lp[4*j-2]*S2*S2//(S2-lo)**2
        ehi+=cdiv((2*j)**2*up[4*j-2]*S2*S2,(S2-hi)**2)
    dhi+=S2//1000;ehi+=S2//1000
    gl=[S2];gu=[S2]
    for j in range(1,26):
        gl.append(gl[-1]*lp[2*j-1]//(S2-lp[2*j]))
        gu.append(cdiv(gu[-1]*up[2*j-1],S2-up[2*j]))
    DL=np.zeros((N2,N2),dtype=np.int64);DU=np.ones((N2,N2),dtype=np.int64)
    for i in range(N2-25,N2):
        for j in range(i,N2):
            ustart=N2-j;vstart=N2-i
            plo=phi=0
            for k in range(26-vstart):
                plo+=gl[vstart+k]*gl[ustart+k]
                phi+=gu[vstart+k]*gu[ustart+k]
            lo=Llo*plo//(S2*S2*Sratio)
            hi=cdiv(Lhi*phi+S2*S2,S2*S2*Sratio)
            DL[i,j]=DL[j,i]=lo;DU[i,j]=DU[j,i]=hi
    Ks=[]
    for s in (0,1):
        kl=np.zeros((N2,N2),dtype=np.int64);ku=kl.copy()
        for i in range(N2):
            for j in range(i,N2):
                if s==0 and i==j==0:
                    lo=hi=S3
                else:
                    k=(i-j)**2-(1 if s==0 and min(i,j)==0 else 0)
                    lo=al[i+j+s]*lp[k]//(S2*Sratio)
                    hi=cdiv(au[i+j+s]*up[k],S2*Sratio)
                kl[i,j]=kl[j,i]=lo;ku[i,j]=ku[j,i]=hi
        Ks.append((kl,ku))
    return Ks,DL,DU,(clo//Sratio,cdiv(chi,Sratio)),(dlo//Sratio,cdiv(dhi,Sratio)),(elo//Sratio,cdiv(ehi,Sratio))

def row_product_hi(a,b,divisor=S3):
    return np.array((a*b.astype(object)+divisor-1)//divisor,dtype=np.int64)

def row_product_lo(a,b,divisor=S3):
    return np.array((a*b.astype(object))//divisor,dtype=np.int64)

def corrected_bounds(data,s):
    Ks,DL,DU,c,_,_=data
    return Ks[s][0]-row_product_hi(c[1],DU),Ks[s][1]-row_product_lo(c[0],DL)

def row_sums_exact(a):
    assert int(np.max(np.abs(a)))*N2<2**62
    return np.sum(a,axis=1)

def factor_verify_np(low,shift):
    assert int(np.max(np.abs(low)))<2**60
    assert int(np.max(np.abs(shift)))<2**60
    assert np.array_equal(low,low.T)
    mat=low.astype(np.float64)/S3
    di=np.diag_indices(N2)
    mat[di]-=shift/S3
    try:L=np.linalg.cholesky(mat)
    except np.linalg.LinAlgError:return False
    f0=np.rint(L*10**6)
    if not np.all(np.isfinite(f0)) or np.max(np.abs(f0))>1e8:return False
    f=f0.astype(np.int64)
    assert int(np.max(np.abs(f)))**2*N2 < 2**61
    E=low-f@f.T;E[di]-=shift
    return np.max(row_sums_exact(np.abs(E)))<=S3//2000

def verify_interval(l,r):
    a=correction_data(l);b=correction_data(r);m=correction_data((l+r)/2)
    _,chi=a[3];crlo,_=b[3]
    dl=a[4][0];dr=b[4][1];el=a[5][0];er=b[5][1]
    sec=cdiv(max(abs(dl*dl-er*S3),abs(dr*dr-el*S3))*chi,S3*S3)
    ce=scale_hi(Q(sec,S3)*(r-l)**2/8,S3)
    for data in (a,b,m):
        assert np.max(data[2])<2**55 and np.min(data[1])>=0
        for kl,ku in data[0]:assert np.max(ku)<2**55 and np.min(kl)>=0
    Ddiff=np.maximum(b[2]-a[1],0)
    Dch=np.maximum(a[2]+b[2]-2*m[1],0)
    cp=(row_product_hi(ce,b[2]),row_product_hi(chi,Dch),
        row_product_hi(max(0,chi-crlo),Ddiff,4*S3))
    assert all(int(np.max(c))<2**59 and np.min(c)>=0 for c in cp)
    ceprod=sum(cp)
    for s in (0,1):
        kc=np.maximum(a[0][s][1]+b[0][s][1]-2*m[0][s][0],0)
        err=row_sums_exact(ceprod+kc)
        lowa,higha=corrected_bounds(a,s);lowb,highb=corrected_bounds(b,s)
        shift=err+np.maximum(row_sums_exact(higha-lowa),row_sums_exact(highb-lowb))+3*S3//1000+S3//2000
        if not factor_verify_np(lowa,shift) or not factor_verify_np(lowb,shift):
            return False
    return True

def main():
    analytic_checks()
    stack=[(Q(5,7),T2,0)]
    accepted=bisected=depth=0
    while stack:
        l,r,d=stack.pop()
        if verify_interval(l,r):
            accepted+=1;depth=max(depth,d)
        else:
            bisected+=1
            if d>=20:raise RuntimeError(("uncertified",l,r))
            mid=(l+r)/2
            stack.extend([(mid,r,d+1),(l,mid,d+1)])
    print("PASS:",accepted,"certified intervals,",bisected,"bisections, depth",depth)

if __name__=="__main__":
    main()
