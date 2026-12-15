#!/usr/bin/env python3
"""Exact local spectral and scalar saddle path certificate."""
from pathlib import Path
exec(Path(__file__).with_name('half-symmetric-agent16.py').read_text().split("klo=I('4.4880048')")[0])
log2=logpoint(I(2))
def logsmallpoint(x):
    n=0
    while x<Q(1,2): x*=2;n+=1
    return logpoint(I(x))-n*log2
def logsmall(x):
    x=I(x);a=logsmallpoint(x.lo());b=logsmallpoint(x.hi());return I.raw(a.l,b.u)

def certlocal(KN=100,TN=80):
    ts=[Q('0.12')+Q('0.16')*i/TN for i in range(TN+1)]
    logs=[logsmall(I(t)) for t in ts]
    def d(k,t,lt):
        v=nu(k);z=-v*lt;u=v*sinh(z)/cosh(z);C=I(t).sqrt()/cosh(z);cp=C/I(t)*(I('0.5')+u)
        return u,C,cp
    worst=Q(100)
    for h in range(KN):
        k=I(Q('4.1')+Q('0.6')*h/KN,Q('4.1')+Q('0.6')*(h+1)/KN)
        al=(k/(8*I('0.56'))+Q(1,4)+I('0.56')/(8*k)).lo()
        vs=I('0.25')-1/k
        arr=[d(k,t,lt) for t,lt in zip(ts,logs)]
        jhi=Q(0)
        for i in range(TN):
            ui=I(arr[i+1][0].lo(),arr[i][0].hi());ti=I(ts[i],ts[i+1])
            jj=I('0.5')+ti/k+k/(2*ti)*(1+2*ui)*(vs-ui*ui)
            jhi=max(jhi,jj.hi())
        dlow=Q(100);kfac=(k*vs/2).lo()
        for i in range(TN):
            ui=arr[i][0].hi();ci=arr[i+1][1].hi()
            for j in range(i,TN):
                slope=arr[j+1][2].lo()
                if j>i:slope=max(slope,(arr[j+1][1].lo()-ci)/(ts[j+1]-ts[i+1]))
                assert slope>0
                dl=kfac*slope*slope/(ui+arr[j][0].hi());dlow=min(dlow,dl)
        z=al+dlow-jhi/2
        gap=z*z-al*al-dlow*dlow
        worst=min(worst,gap)
        assert z>0 and gap>0,(h,k,al,dlow,jhi)
    assert worst>Q('0.00579')
    print('PASS local weighted cycle Poincare squared margin',float(worst),flush=True)

def certscalar():
    kstar=I('4.4880048','4.4880049')
    tstar=I(tau_bracket(I(kstar.lo())).lo(),tau_bracket(I(kstar.hi())).hi())
    def B(k,t):
        v=nu(k);z=-v*logsmall(t);u=v*sinh(z)/cosh(z)
        j=k/8+(Q(1,2)-k/8)*t+t*t/4+t**3/(6*k)-k*t*u/2
        return Q(4,3)*j-k/12
    for q,t in [('4.1','0.12'),('4.1','0.191'),('4.7','0.197'),('4.7','0.28')]:
        assert B(I(q),I(t)).hi()<Q('0.3458649')
    M=300;kp=I(70);worst=-Q(10000)
    for i in range(M):
        t=I(Q('0.191')+Q('0.006')*i/M,Q('0.191')+Q('0.006')*(i+1)/M)
        k=kstar+kp*(t-tstar)
        assert k.lo()>=Q('4.1') and k.hi()<=Q('4.7')
        v=nu(k);vp=kp/(2*v*k*k);vpp=-(kp*kp/k**3+vp*vp)/v
        L=-logsmall(t);Lp=-1/t;Lpp=1/(t*t)
        z=v*L;zp=vp*L+v*Lp;zpp=vpp*L+2*vp*Lp+v*Lpp
        T=sinh(z)/cosh(z);Tp=(1-T*T)*zp;Tpp=(1-T*T)*(zpp-2*T*zp*zp)
        u=v*T;up=vp*T+v*Tp;upp=vpp*T+2*vp*Tp+v*Tpp
        jpp=-kp/4+Q(1,2)+t/k-kp*t*t/(k*k)+kp*kp*t**3/(3*k**3)-(k*t*upp+2*(kp*t+k)*up+2*kp*u)/2
        worst=max(worst,jpp.hi())
        assert jpp.hi()<0,(i,jpp)
    assert worst<Q('-5.68')
    print('PASS scalar saddle path strict second derivative, max jpp=',float(worst),flush=True)
if __name__=='__main__':
    certlocal();certscalar()
