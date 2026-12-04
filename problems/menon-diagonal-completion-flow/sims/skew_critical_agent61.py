"""Critical-window diagnostic; finite numerical illustration, not proof."""
import math
import warnings
import numpy as np
from scipy.integrate import quad, solve_ivp
from scipy.special import digamma
from skew_boundary_agent61 import rhs, state

def F(h,N):
    p=1-2/N; alpha=2/N
    val=0.
    for l in range(N):
        e=alpha*l-p
        term=math.log(2*h) if abs(e)<1e-12 else (h**e-.5**e)/e
        # The second integrals are convergent at zero because e>-1.
        term+=quad(lambda x:x**e/(1-x),0,h,epsabs=2e-12)[0]
        term-=quad(lambda x:x**e/(1-x),0,.5,epsabs=2e-12)[0]
        val+=term
    return val/N

def D(N):
    return (digamma(2/N)+np.euler_gamma)/N

def tuned(N,eps,C,a=2.,b=1.,phi=1.,auxiliary=False):
    p=1-2/N; k=b**(-p)-a**(-p)
    if auxiliary:
        H=eps**(-p)-1
        Y0=[0.,math.log(H),F(eps,N)+C,-400.]
    else:
        H=eps**(-p)*k
        Y0=[math.log(eps*a),math.log(H),
            F((1+H)**(-1/p),N)-D(N)+C,math.log(math.tan(phi/2))]
    def event(t,Y):
        st=state(Y,N)
        return max(math.log10(max(st['E'],1e-300))+18,18-Y[2])
    event.terminal=True;event.direction=-1
    sol=solve_ivp(lambda t,y:rhs(t,y,N,eps,False),(0,40),Y0,
                  method='Radau',rtol=1e-10,atol=2e-12,events=event)
    out=state(sol.y[:,-1],N)
    assert sol.success and len(sol.t_events[0]),sol.message
    assert out['E']<=1.01e-18 and out['J']>=18-1e-8
    return math.exp(out['logz']),out['h'],out['E'],len(sol.t)

if __name__=='__main__':
    warnings.filterwarnings('ignore',category=RuntimeWarning,
                            module='scipy.integrate._ivp.common')
    for N,e in [(3,1e-8),(4,1e-8),(8,1e-6)]:
        print('N',N,'eps',e,'D',D(N))
        for C in [-3.,0.,3.]:
            print('C',C,'actual',tuned(N,e,C),'auxiliary',
                  tuned(N,e,C,auxiliary=True))
