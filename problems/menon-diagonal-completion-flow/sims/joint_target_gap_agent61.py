"""Joint target-gap diagnostic. Extreme log scales are floating illustrations."""
import math
import numpy as np
from scipy.integrate import solve_ivp, quad
from unequal_target_agent61 import rhs, rankone_clock

def section(N,A,B,chi,logeps,s0=.97,phi=2.3,psi=1.9,a=2.,b=.9):
    p=1-2/N;al=2/N;m=(A+B)/2;d=(A-B)/2
    eps=math.exp(logeps) if logeps>-745 else 0.
    ini=np.array([math.log(a),math.log(b),math.log(abs(math.tan(phi/2))),
                  math.log(abs(math.tan(psi/2)))])
    tau=0.
    if -math.tanh(ini[2])<.85:
        def align(t,y):return -math.tanh(y[2])-.85
        align.terminal=True;align.direction=1
        sol=solve_ivp(lambda t,y:rhs(t,y,N,A,B,chi,eps),(0,100),ini,
                      method='DOP853',rtol=3e-11,atol=2e-12,events=align)
        assert sol.success and len(sol.t_events[0]),sol.message
        ini=sol.y[:,-1];tau=sol.t[-1]
    def lsrhs(ls,yy):
        lh,lf,lp,tau=yy
        v=math.exp(lh-ls);r=(1+chi*v)/2;q=(1-chi*v)/2
        cp=-math.tanh(lf);cq=-math.tanh(lp);sphys=math.exp(ls+logeps)
        x=sphys*r*cp;y=sphys*q*cq
        fs=(m-x)*cp+(d-y)*cq;fh=(m-x)*cp-(d-y)*cq
        aa=sum(v**(al*j) for j in range(N))
        assert fs>0
        return [chi*v**p*fh/fs,-aa*(m-x)/(N*r*fs),
                -aa*(d-y)/(N*q*fs),math.exp(-p*ls)/(N*fs)]
    L=math.log(s0)-logeps
    sol=solve_ivp(lsrhs,(ini[0],L),[ini[1],ini[2],ini[3],tau],
                  rtol=3e-11,atol=2e-12,method='DOP853')
    assert sol.success
    return np.array([L,sol.y[0,-1],sol.y[1,-1],sol.y[2,-1]]),sol.y[3,-1]

def equal_section(N,L,t=1.,s0=.97,psi=1.9):
    lp0=math.log(math.tan(psi/2))-L
    def fun(s,y):
        c=-math.tanh(y[0]);return [c/(N*(t-s*(1+c*c)/2))]
    sol=solve_ivp(fun,(0.,s0),[lp0],rtol=1e-11,atol=1e-12)
    assert sol.success
    return sol.y[0,-1]

def escape(N,chi,le,s0=.97,angle=.1):
    Delta=le**(-.5);A=1+Delta/2;B=1-Delta/2
    p=1-2/N;al=2/N;m=(A+B)/2;d=(A-B)/2
    L=Delta*le/(N*A)
    sec,tau=section(N,A,B,chi,-le,s0=s0)
    logUeff=math.log(math.tan(1.9/2))-math.log(1-s0)/N
    seederr=sec[3]+L-logUeff
    ini=sec.copy();ini[:2]-=le
    def energy(Y):
        ls,lh,lf,lp=Y;s=math.exp(ls);h=chi*math.exp(lh)
        x=(s+h)/2*(-math.tanh(lf));y=(s-h)/2*(-math.tanh(lp))
        return (x-m)**2+(y-d)**2
    def stop(t,y):return energy(y)-1e-18
    stop.terminal=True;stop.direction=-1
    def exit_(t,y):return y[3]-math.log(math.tan(angle/2))
    exit_.terminal=False;exit_.direction=1
    sol=solve_ivp(lambda t,y:rhs(t,y,N,A,B,chi,1.),(0,100+10*L),
                  ini,method='DOP853',rtol=3e-10,atol=2e-12,max_step=.2,
                  events=[stop,exit_])
    assert sol.success and len(sol.t_events[0]),sol.message
    assert len(sol.t_events[1]) and energy(sol.y[:,-1])<=1.01e-18
    lam=B*A**p
    I=quad(lambda s:(s**(1+p)-1)/(N*s**(1+p)*(1-s)),
           s0,1,epsabs=1e-12)[0]
    pred=rankone_clock(N,1.,1.,math.tan(angle/2))-logUeff-I
    off=sol.t_events[1][0]-L/lam
    return dict(L=L,seederr=seederr,offset=off,pred=pred,
                c=math.exp(sol.y[1,-1]+le),E=energy(sol.y[:,-1]))

if __name__=='__main__':
    for N in [3,8]:
        for chi in [1,-1]:
            for L in [.5,2.]:
                pred=equal_section(N,L)
                for le in [100.,1000.,10000.]:
                    Delta=N*L/(le-N*L/2);A=1+Delta/2;B=1-Delta/2
                    sec,T=section(N,A,B,chi,-le)
                    print('finite',N,chi,L,le,'angle_log_error',sec[3]-pred,
                          'normalized_h',math.exp(sec[1]))
                    if le==10000.:assert abs(sec[3]-pred)<.008
            for le in [1000.,10000.,100000.,1000000.]:
                out=escape(N,chi,le)
                print('divergent',N,chi,le,out)
                if le==1000000.:assert abs(out['offset']-out['pred'])<.011
