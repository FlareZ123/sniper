"""Exact D-stability decision for rank-one complete 2x2 incidence.
All computations use rational arithmetic. See the accompanying proof.
"""
from fractions import Fraction as Q
def orientation(r,q,t,P):
    """Can q lead and t lag at a nonzero imaginary-axis eigenvalue?"""
    c=1-r
    if not (0<q<r and r/(2-r)<t<1):
        return False,None
    Lam=(1+r)/(1+q)
    A=1+t;J=A*t
    g0=(4*t-r*r*A*A)/(4*c*t*A)
    gmax=min(Q(1),(1+r)/A)
    lo=max(g0,P/Lam);hi=min(gmax,P)
    if lo>=hi:return False,None
    a2=J*(Lam*g0+P*(Lam+1))-Lam*((1+r)*t+A*A)
    a1=-J*(P*(Lam+1)*g0+P*P)+Lam*A*(2+r)
    a0=J*P*P*g0-Lam*(1+r)
    assert a2<0
    x=min(hi,max(lo,-a1/(2*a2)))
    def poly(b):return (a2*b+a1)*b+a0
    val=poly(x)
    assert val==(P-x)*(Lam*x-P)*J*(x-g0)-Lam*(1+r-A*x)*(1-t*x)*(1-x)
    return val>0,(lo,hi,x,val)
def d_stable(r,w,v):
    r=Q(r);w=sorted(map(Q,w),reverse=True);v=sorted(map(Q,v),reverse=True)
    assert 0<=r<1 and len(w)==len(v)==2 and min(w+v)>0
    q=w[1]/w[0];t=v[1]/v[0];P=w[0]*v[0]
    K=lambda z:max(Q(1),(1+z)/(1+r))
    if P*K(q)*K(t)>1:return False
    if P*(1+q)*(1+t)>=(1+r)**2:return False
    if r==0:return True
    return not (orientation(r,q,t,P)[0] or orientation(r,t,q,P)[0])
def shape_failure(r,q,t):
    """Existence of a strict-P non-D-stable coupling for this orientation."""
    c=1-r
    if not (0<q<r and r/(2-r)<t<1):return False
    if t<=r:
        return (r-q)*((2-r)*t-r)**2>4*c*(1+r)*(r-t)*(1-t)
    return (r-q)*r*r*(1-t)**2>4*c*(1-r*t)*(t-r)
if __name__=='__main__':
    r=Q(1,2)
    assert not d_stable(r,[Q(499,500),Q(1,200)],[1,Q(1,2)])
    assert d_stable(r,[Q(99,100),Q(1,2)],[Q(99,100),Q(1,2)])
    assert d_stable(r,[1,Q(1,10)],[Q(99,100),Q(99,1000)])
    assert d_stable(r,[1,Q(1,10)],[Q(99,100),Q(99,200)])
    for i in range(1,20):
        r=Q(i,20)
        for j in range(1,21):
            q=Q(j,20)
            for k in range(1,21):
                t=Q(k,20)
                K=lambda z:max(Q(1),(1+z)/(1+r))
                P=1/(K(q)*K(t))
                assert orientation(r,q,t,P)[0]==shape_failure(r,q,t)
                vals=[orientation(r,q,t,P*Q(l,20))[0] for l in range(1,21)]
                assert vals==sorted(vals)
    print('Exact rank-one order-four decision and shape checks passed.')
