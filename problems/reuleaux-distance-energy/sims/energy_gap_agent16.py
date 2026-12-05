#!/usr/bin/env python3
"""Cancellation-free Finch Q1 certificate, using fixed rational trial gap.
Reuses the interval arithmetic and exactly checked quadrature rules of
free_boundary_agent16.py. All floating solves only propose coefficients.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','2')
import free_boundary_agent16 as fb
from free_boundary_agent16 import I,ii,rat,ar,exact,bound,check,dn,up,K,H,r,L,F,np,la,z,u,w,N,Q,DEL,cheb,val,geom,T,BT,R,tail,REL
from bisect import bisect_right
import time
A=F('0.0007708517254161'); B=F('0.0007708517254169'); EPS=F(1,10**42)
RHO=F(17,4); DEG=2*Q-N
# Chebyshev ellipse bounds in a geometric ratio-2 cell, radius 3m/4.
# For a source cell K(center)<=128*K(real point), disk bound 65536.
REL2=F(1280)*65536*RHO**(-DEG-1)/(1-1/RHO)+F(128)*65536*DEL*2**60/(1-3/RHO)
assert REL2<F(1,10**21)
OBS=F(12)*1300*RHO**(-N)/(1-1/RHO)
# General absolute quadrature errors for a disk-bound A0, sum radii<=1/2.
QERR2=F(10)*RHO**(-DEG-1)/(1-1/RHO)+DEL*2**60/(1-3/RHO)
# Same for positive candidate's narrower ratio-5/4 cells.
QERR1=F(5)*tail+DEL*2**59/(1-R)
cos15=(I(6).sqrt()+I(2).sqrt())/4
sin15=(I(6).sqrt()-I(2).sqrt())/4

def kreal(x,y):
    rr=r.mid();hh=H.mid();p=hh*x;q=hh*y;P=(1-rr*p)/(rr+p);Qq=(1-rr*q)/(rr+q);j=4/(rr+q)**2
    def J(p,q):
        pq=p*q; B=p*p+pq+q*q-rr*pq*(p+q)+pq*pq
        return q*q*(rr-q)**2*(1+p*p)**L(1.5)/(8*(1+q*q)**L(1.5)*B**L(1.5))
    return hh*(J(p,q)+J(P,q)+j*(J(p,Qq)+J(P,Qq)))

def signed():
    cs=geom(EPS,F(2)); m=[(a+b)/2 for a,b in zip(cs,cs[1:])];b=[(bb-aa)/2 for aa,bb in zip(cs,cs[1:])]; nc=len(m); n=nc*N
    x=ar([mm+bb*v for mm,bb in zip(m,b) for v in z]);y=ar([mm+bb*v for mm,bb in zip(m,b) for v in u]);W=ar([bb*v for bb in b for v in w])
    X=cheb(ar(z)); Y=cheb(ar(u)); A0=np.empty((n,n),dtype=L); wm=W.mid().reshape(nc,Q);ym=Y.mid(); xx=x.mid();yy=y.mid()
    print('signed proposal',nc,n,len(yy),flush=True)
    t0=time.monotonic()
    for i in range(0,n,48):
        km=kreal(xx[i:i+48,None],yy[None,:]).reshape(-1,nc,Q)
        A0[i:i+48,:]=np.einsum('icq,cqk->ick',km,wm[:,:,None]*ym[None,:,:],optimize=True).reshape(-1,n)
    for j in range(nc):A0[j*N:(j+1)*N,j*N:(j+1)*N]+=X.mid()
    lu=la.lu_factor(np.asarray(A0,dtype=np.float64));c=np.asarray(la.lu_solve(lu,np.ones(n)),dtype=L)
    for _ in range(7):c+=la.lu_solve(lu,np.asarray(1-A0@c,dtype=np.float64)).astype(L)
    del A0,lu
    c=c.reshape(nc,N);ss=I(abs(c)).sum();assert np.all(ss.b<2) and exact(np.max(ss.b))*3**(N-1)<2**60
    print('signed proposal ready',time.monotonic()-t0,'max l1',np.max(ss.b),flush=True)
    hx=val(c,X);hy=val(c,Y);hx=I(hx.a.ravel(),hx.b.ravel());hy=I(hy.a.ravel(),hy.b.ravel());wy=W*hy;mx=L(0)
    for i in range(0,n,32):
        t=K(x[i:i+32,None],y[None,:]);res=(hx[i:i+32]+(t*wy[None,:]).sum()-1)*x[i:i+32].sqrt();mx=max(mx,np.max(res.absmax()))
        if i%1024==0:print('signed residual rows',i,'of',n,'mx',mx,flush=True)
    b0=rat(exact(mx))+rat(REL2*F(5,8));e0=rat(F(3,2))*(5*b0+rat(OBS))
    # For x<EPS, h0=0; K<=3/y+11 and |h0|<=2; log(1/EPS)<100.
    etail=rat(EPS).sqrt()*(1+2*(3*100+11))
    e=rat(F(8,3))*rat(max(exact(e0.b),exact(etail.b)))
    print('signed residual',mx,'interior',e0,'tail',etail,'weighted error',e,flush=True)
    return c,cs,y,wy,e,ss

def normalize(y,wy,e,quad):
    p=H*y;q=(1-r*p)/(r+p); D=2*H/(1+p.sq());V=2+4*(p/(1+p.sq()).sqrt()+q/(1+q.sq()).sqrt());W=(cos15+sin15*p)/(1+p.sq()).sqrt()
    # On ratio-2 or narrower complex disks |D|<1, |DV|<20, |DW|<4.
    Bd=(wy*D).sum().widen(quad+2*e);Vd=(wy*D*V).sum().widen(20*quad+12*e);Wd=(wy*D*W).sum().widen(4*quad+2*e)
    k=8-Vd;C=1/(3*k+6*Bd);atom=C*k;E=atom+8*C;assert C.a>0 and atom.a>0
    return C,atom,E,6*C*Wd,Bd,Vd

def gap_polys(pos):
    c,cs,x,y,W,hy,wy,e,phi,ss=pos;aa=rat(A)
    mids=[F(2*j+1,16) for j in range(8)];rad=F(1,16)
    t=ar([m+rad*v for m in mids for v in z]);vals=[]
    for i in range(0,len(t.a),32):
        tt=t[i:i+32];vals.append((1-(K(aa*tt[:,None],y[None,:])*wy[None,:]).sum())/(1+(H*aa*tt).sq()).p32())
    vv=I(np.concatenate([v.a for v in vals]).reshape(8,N),np.concatenate([v.b for v in vals]).reshape(8,N))
    # Untrusted interpolating coefficient proposal; validate at all nodes.
    cp=vv.mid()@BT.mid().T
    vv0=val(cp,cheb(ar(z)));mx=np.max((vv0-vv).absmax())
    # Analytic disk radius 1/2, ellipse rho=14 (semimajor<8 in normalized z).
    # Source quadrature error <=15 REL, true positive density error <=50 e.
    pe=5*(rat(exact(mx))+rat(15*REL))+rat(F(12)*5000*F(14)**(-N)/(1-F(1,14)))+50*e
    ps=[]
    for row in cp:
        pp=[F(0)]*N
        for k,cc in enumerate(row):
            cc=exact(cc)
            for i,v in enumerate(T[k]):pp[i]+=cc*v
        ps.append(pp)
    # Exact local antiderivative H(v)=int_v^1(t-v)P(t)dt.
    polys=[None]*8;mass=moment=F(0)
    for j in range(7,-1,-1):
        p=ps[j];m=mids[j];b=rad
        h=[F(0)]*(N+2)
        h[0]=b*b*sum(p[k]/(k+2) for k in range(N))+moment-m*mass
        h[1]=-b*b*sum(p[k]/(k+1) for k in range(N))-b*mass
        for k in range(N):h[k+2]=b*b*p[k]/((k+1)*(k+2))
        polys[j]=h
        mp0=sum(2*p[k]/(k+1) for k in range(0,N,2));mp1=sum(2*p[k]/(k+2) for k in range(1,N,2))
        moment+=b*m*mp0+b*b*mp1;mass+=b*mp0
    norms=[sum(abs(a) for a in p) for p in polys];assert max(norms)<1
    pnorm=max(exact(x) for x in I(abs(cp)).sum().b);assert pnorm<F(1,5)
    print('gap P error',pe,'P sup',float(pnorm),'H poly sup',float(max(norms)),flush=True)
    return polys,norms,pe

def horner(p,zv):
    out=rat(p[-1])
    for a in reversed(p[:-1]):out=out*zv+rat(a)
    return out

def integrate(sg,polys,norms,pe):
    c,cs,y,wy,e,ss=sg;aa=rat(A);bounds=sorted(set([v for v in cs if v<A]+[A*j/8 for j in range(1,9)]));
    # Union of signed approximation cell boundaries and H polynomial cells.
    qx=[];qw=[];ci=[];hj=[];z1=[];z2=[];hab=F(0)
    for left,right in zip(bounds,bounds[1:]):
        m=(left+right)/2;b=(right-left)/2;i=bisect_right(cs,m)-1;j=min(7,int(8*m/A));cm=(cs[i]+cs[i+1])/2;cr=(cs[i+1]-cs[i])/2;hm=A*F(2*j+1,16);hr=A/16
        assert abs(m-cm)+b<=cr and abs(m-hm)+b<=hr
        qx.extend(m+b*v for v in u);qw.extend(b*v for v in w);ci.append(i);hj.append(j);z1.extend((m+b*v-cm)/cr for v in u);z2.extend((m+b*v-hm)/hr for v in u)
        hab+=(right-left)*exact(ss.b[i])
    xx=ar(qx);W=ar(qw);Z1=ar(z1);Z2=ar(z2);CV=cheb(Z1)
    cv=np.repeat(c[np.array(ci)],Q,axis=0);h=(I(cv)*CV).sum();hp=[]
    for k,j in enumerate(hj):hp.append(horner(polys[j],Z2[k*Q:(k+1)*Q]))
    hh=I(np.concatenate([v.a for v in hp]),np.concatenate([v.b for v in hp]))
    J=(W*h*hh/(1+(H*xx).sq()).p32()).sum()
    # h*H polynomial degree <=64 on each common cell. Expand (1+H^2 x^2)^(-3/2)
    # through degree 14 in x, making total degree <=78; error <10^-48 since
    # (Hx)^2<10^-7, |h|<2, |H_poly|<1. Coefficient l1 <=2^61.
    qerr=rat(A*(F(6,10**48)+DEL*2**61))
    # Weighted h error against exact piecewise H bound, plus uniform P error.
    wnorm=I(0)
    for j,norm in enumerate(norms):wnorm+=2*rat(norm)*(rat(A*F(j+1,8)).sqrt()-rat(A*F(j,8)).sqrt())
    # Integral |h_s| <= sum cell length*coefficient l1 + 2 e sqrt(A).
    herr=e*wnorm;perr=pe/2*(rat(hab)+2*e*aa.sqrt());J=J.widen(qerr+herr+perr)
    print('gap J',J,'h residual contribution',herr,'forcing contribution',perr,'quad',qerr,flush=True)
    return J

def main():
    fb.schur();pos=fb.end(A)
    # The exact positive root bracket and uniform positivity were proved by
    # free_boundary_agent16.py; independently recheck upper endpoint here.
    pu=fb.end(B);assert pos[8].b<0<pu[8].a
    c,cs,x,y,W,hy,wy,e,phi,ss=pos
    strip=rat(B-A);first=rat(exact(ss.b[0]))+37*e;hd=rat(F(8,3))*45*first*strip
    assert np.min((I(c[:,0])-I(abs(c[:,1:])).sum()).a)>up(37*(e+hd).b)
    Cp,ap,Ep,Wp,Bp,Vp=normalize(y,wy,e,rat(QERR1));print('positive trial',Cp,ap,Ep,Wp,flush=True)
    bcoef=-8*Cp*H.sq()*rat(A).sq()*phi/cos15
    sg=signed();Cs,ass,Es,Ws,Bs,Vs=normalize(sg[2],sg[3],sg[4],rat(QERR2));print('signed',Cs,ass,Es,Ws,'W diff',Wp-Ws,flush=True)
    polys,norms,pe=gap_polys(pos);J=integrate(sg,polys,norms,pe)
    trial=bcoef*(Wp-Ws)-96*Cp*Cs*H.sq()*H*rat(A).sq()*J
    # TV distance of trial and true optimizer <=100*(hd+first*strip).
    tv=100*(hd+first*strip);bound(tv,F(1,10**10))
    opt=2*I(0,bcoef.absmax())*tv
    result=trial-I(0,opt.b)
    print('trial b',bcoef,'TV bound',tv,'optimality correction',opt,flush=True)
    print('PASS Q1 M-M+',result,'trial',trial,'bW correction',bcoef*(Wp-Ws),flush=True)
    assert F('6.08990627737e-18')<exact(result.a)<=exact(result.b)<F('6.08990627758e-18')
if __name__=='__main__':main()
