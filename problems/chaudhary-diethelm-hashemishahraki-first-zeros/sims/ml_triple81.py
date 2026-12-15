#!/usr/bin/env python3
"""High-precision diagnostic for signed-cut triple roots (not a proof).

Run with mpmath. The analytic existence proof uses no numerical premise.
Seeds are approximate values from scaled-moment exploratory quadrature.
"""
import mpmath as mp
mp.mp.dps = 40

def cut_scaled(eta, r, t):
    a=2-eta
    d=r*eta/t**a
    b=a+d
    lam=-mp.cos(mp.pi/a)
    w=mp.sin(mp.pi/a)
    assert 0<d<eta
    k=mp.sin(mp.pi*d)/mp.sin(mp.pi*(eta-d))*t**a
    pre=(a/2)*mp.exp(lam*t)*mp.sin(mp.pi*(eta-d))/mp.pi*t**(d-1-a)
    ca=mp.cos(mp.pi*a)
    def f(v):
        if not v:
            return mp.mpf(0)
        u=(v/t)**a
        return mp.exp(-v)*v**(-d)*(k-v**a)/(1+2*ca*u+u*u)
    vals=[mp.quad(lambda v: v**j*f(v), [0,1,12,mp.inf]) for j in range(3)]
    H=pre*vals[0]
    Hp=pre*(lam*vals[0]-vals[1]/t)
    Q=vals[0]-2*lam*vals[1]/t+vals[2]/t**2
    phase=w*t+(1-b)*mp.pi/a
    return H,Hp,Q,phase,w,d,pre

def residual(e,r,delta,n,m):
    t=(2*n+1)*mp.pi+delta
    H,Hp,Q,phase,w,d,pre=cut_scaled(e,r,t)
    if m==1:
        return H+mp.cos(phase), Hp-w*mp.sin(phase), Q
    return H+mp.cos(phase), H**2+(Hp/w)**2-m**2, Q

def solve(n,m,e0,d0,t0):
    m=mp.mpf(m)
    e0,d0,t0=map(mp.mpf,(e0,d0,t0))
    r0=d0*t0**(2-e0)/e0
    root=mp.findroot(lambda x,y,h:residual(x,y,h,n,m),
                     (e0,r0,t0-(2*n+1)*mp.pi),
                     tol=mp.mpf('1e-32'),maxsteps=12)
    eta,r,dt=root
    t=(2*n+1)*mp.pi+dt
    H,Hp,Q,phase,w,d,pre=cut_scaled(eta,r,t)
    G=H+mp.cos(phase)
    Gp=Hp-w*mp.sin(phase)
    Gpp=pre*Q-w*w*G
    err=max(abs(v) for v in residual(*root,n,m))
    assert err<mp.mpf('1e-28')
    assert H<0 and Hp>0 and mp.cos(phase)>0
    if m==1:
        assert max(abs(G),abs(Gp),abs(Gpp))<mp.mpf('1e-25')
    else:
        assert Gp<0
        signs=[]
        for h in ('-0.2','-0.02','0.02','0.2'):
            s=t+mp.mpf(h)
            # d is held fixed, not the scaled variable r.
            R=d*s**(2-eta)/eta
            HH,_,_,ph,_,_,_=cut_scaled(eta,R,s)
            signs.append(mp.cos(ph)+HH)
        assert signs[0]<0<signs[1] and signs[2]<0<signs[3]
        print("split signs:",*[mp.nstr(x,12) for x in signs])
    print("n=",n,"m=",m,"eta=",mp.nstr(eta,18),
          "d=",mp.nstr(d,18),"t=",mp.nstr(t,18),
          "G'=",mp.nstr(Gp,8),"residual=",mp.nstr(err,5))

if __name__=="__main__":
    solve(100,"1","0.05317992749","3.55767956e-7","631.92085519")
    solve(1000,"1","0.007748534187","4.16609368e-10","6286.42668346")
    solve(10000,"1","0.00100655126044","5.150958818e-13","62835.01202561")
    solve(100,"0.999","0.05317809394","3.557521437e-7","631.92089674")
    print("PASS: numerical diagnostics; not interval certificates")
