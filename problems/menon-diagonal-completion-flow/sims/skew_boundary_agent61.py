"""Log-coordinate diagnostic for skew-plane boundary-layer asymptotics.
Python 3, numpy, scipy. Finite numerical illustration, not proof.
"""
import math
import warnings
import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import expit

def rhs(t, Y, N, eps, skew=False):
    p=1-2/N; alpha=2/N
    logs,logH,J,L=Y
    s=math.exp(logs)
    lu=logH+p*logs
    lt=-np.logaddexp(0.,lu)/p
    ratio=math.exp(lt) if lt>-745 else 0.
    om=-math.expm1(lt)
    h=s*ratio
    q=s*om/2; r=(s+h)/2
    c=-math.tanh(L); v2=1. if skew else float(expit(-2*J))
    x=r*c
    A=s**(1+p)*sum(math.exp(alpha*j*lt) for j in range(N))
    if lu < -30:
        rat=s**(1+p)/p
    elif lu > 700:
        rat=0.
    else:
        rat=s**(1+p)*om/math.exp(lu)
    return np.array([N*s**p*((1-x)*c-q*v2),-N*p*rat*v2,
                     A if not skew else 0., -A/r*(1-x)])/eps**p

def state(Y,N,skew=False):
    logs,logH,J,L=Y; p=1-2/N
    s=np.exp(logs); lu=logH+p*logs
    lt=-np.logaddexp(0.,lu)/p
    ratio=np.exp(lt)
    q=s*(-np.expm1(lt))/2;r=s*(1+ratio)/2
    c=-np.tanh(L); x=r*c
    v=1. if skew else np.exp(-.5*np.logaddexp(0,2*J))
    y=q*v
    logw=np.log(r)+np.log(2)-abs(L)-np.log1p(np.exp(-2*abs(L)))
    if skew: logz=-np.inf
    else:
        logq=np.log(s/2)+(np.log(-np.expm1(lt)) if lt<-1e-14 else lu-np.log(p))
        logz=logq-.5*np.logaddexp(0,-2*J)
    return dict(s=s,h=s*ratio,x=x,y=y,E=(x-1)**2+y*y,logw=logw,
                logz=logz,logH=logH,J=J,L=L)

def integrate(N,eps,kfactor=None,a=2.,b=1.,phi=1.):
    p=1-2/N;k=b**(-p)-a**(-p);star=k/(N*p)
    skew=kfactor is None
    j0=0 if skew else -kfactor*star/eps**p
    Y0=[math.log(eps*a),math.log(eps**(-p)*k),j0,math.log(math.tan(phi/2))]
    def event(t,Y):
        st=state(Y,N,skew)
        return max(math.log10(max(st['E'],1e-300))+18,
                   18-Y[2] if not skew else -1.)
    event.terminal=True;event.direction=-1
    sol=solve_ivp(lambda t,y:rhs(t,y,N,eps,skew),
                  (0,20+10*(0 if skew else kfactor*star)),Y0,
                  method='Radau',rtol=1e-8,atol=2e-10,events=event)
    out=state(sol.y[:,-1],N,skew)
    assert sol.success and len(sol.t_events[0]), sol.message
    assert out['E']<1.01e-18
    out.update(star=star,scaled_logw=eps**p*out['logw'],
               scaled_logz=eps**p*out['logz'],
               scaled_H=np.exp(np.log(eps)*p+out['logH']))
    return out

if __name__=='__main__':
    # Radau's finite-difference Jacobian can warn on overflow of its
    # adaptive perturbation factors when j/logH are very large in magnitude.
    # Such warnings do not enter the RHS and do not count as a proof failure.
    warnings.filterwarnings('ignore', category=RuntimeWarning,
                            module='scipy.integrate._ivp.common')
    print('numpy',np.__version__)
    for N,e in [(3,1e-8),(3,1e-12),(4,1e-8),(8,1e-6)]:
        for kf in [None,.5,1.,1.5]:
            o=integrate(N,e,kf)
            print(N,e,kf,'E %.3g w %.8f z %.8f H %.8f K* %.8f' %
                  (o['E'],o['scaled_logw'],o['scaled_logz'],o['scaled_H'],o['star']))
