#!/usr/bin/env python3
"""Exact endpoint positivity for C1 and C3 (Chaudhary et al., 2024).
Run with assertions enabled; depends on certify_agent24.py.
"""
from certify_agent24 import I, Q, S, PI, gamma_inv_psi, gamma_range, exp_i, log_i
from functools import lru_cache

N=23


def abs_upper(x):
    return I.of(Q(max(abs(x.lo),abs(x.hi)),S))


def gamma_any(l,r):
    if l>=2: return gamma_range(l,r)
    gl,pl=gamma_inv_psi(l); gr,pr=gamma_inv_psi(r)
    # Gamma(x)>= integral_1^infty exp(-u) du = 1/e > 1/3 for x>=1.
    # log Gamma convex implies reciprocal Gamma minimum at one endpoint.
    return I(min(gl.lo,gr.lo),3*S),I(pl.lo,pr.hi)


def endpoint_certificate(T,delta,beta,label):
    lt=log_i(I.of(T))
    assert Q(1)<T<3 and T*T<N+1

    @lru_cache(maxsize=16384)
    def point(a):
        x=exp_i(a*lt); p=I.of(1)
        v=d=I.of(0)
        for k in range(N+1):
            y=(k+delta)*a+beta
            g,psi=gamma_inv_psi(y)
            term=p*g
            if k%2: term=-term
            v+=term
            d+=term*(k*lt-(k+delta)*psi)
            p*=x
        return v,d

    def derivative2_bound(l,r):
        x=exp_i(r*lt); p=I.of(1); result=I.of(0)
        for k in range(N+1):
            yl=(k+delta)*l+beta; yr=(k+delta)*r+beta
            g,psi=gamma_any(yl,yr)
            q=abs_upper(k*lt-(k+delta)*psi)
            # trigamma(y)=sum_{j>=0}(y+j)^(-2) <= y^(-2)+y^(-1).
            trig=Q(1,yl*yl)+Q(1,yl)
            result+=p*g*(q*q+(k+delta)**2*trig)
            p*=x
        return I(0,result.hi)

    todo=[(Q(1),Q(2),0)]; leaves=0; depth=0; minmargin=None
    while todo:
        l,r,d=todo.pop(); mid=(l+r)/2; h=(r-l)/2
        v,dv=point(mid)
        assert v.hi>0,('nonpositive point',label,mid,v.show(16))
        # Taylor theorem applied to finite odd truncation Q_N(a), not to
        # an infinite series. The remainder is bounded on the entire cell.
        z=v-abs_upper(dv)*h-derivative2_bound(l,r)*h*h/2
        if z.lo>0:
            leaves+=1; depth=max(depth,d); minmargin=z.lo if minmargin is None else min(minmargin,z.lo)
        else:
            assert d<24,('unresolved',label,l,r,z.show(16))
            todo.extend([(l,mid,d+1),(mid,r,d+1)])
    print(label,'T',T,'leaves',leaves,'depth',depth,'certified margin lower 1e-12 units',minmargin*10**12//S,flush=True)
    return point


if __name__=='__main__':
    # For beta=a, T=2.93785; for beta=1, T=1.559.
    endpoint_certificate(Q('2.93785'),1,0,'C1(a)')
    endpoint_certificate(Q('1.559'),0,1,'C3(a)')
    # T cos(s)+s < pi on 0<=s<=pi/2 for T=2.93785.
    assert Q(294,100)+Q(6,11)/Q(29,10) < Q(314,100)
    assert Q(29,10)*Q(5,6)>1
    assert Q(1559,1000)<Q(157,100)
    print('PASS: two uniform positivity endpoints plus analytic lobe comparisons',flush=True)
