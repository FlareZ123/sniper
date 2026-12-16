#!/usr/bin/env python3
"""One-dimensional directed certificates for upper-exponent star thresholds.
Run without -O alongside star_continuum_agent6.py; float witnesses are heuristic.
"""
from star_continuum_agent6 import (D,I,LO,HI,NE,Z,O,TWO,power,ratio,midpoint,radius,witness)
from functools import lru_cache

@lru_cache(maxsize=100000)
def fixed(n,k,pl,ph):
    p=I(pl,ph); p0=midpoint(pl,ph); u,v=n-1-k,k
    z=witness(u,v,p0); x=I(z); a=(v+x)/u; b=(v+(u+1)*x)/u; y=1-x
    den=u*power(b,p)+v*power(y,p)
    dx=p*((u+1)*power(b,p-1)-v*power(y,p-1))
    R,Rp,Rx=ratio(u,v,p,x,True)
    R0=ratio(u,v,I(p0),x)
    M=(p*(p-1)*(u+1)*power(I(v)/u,p-2)).l
    assert M>0
    return z,R,Rp,Rx,R0,den,dx,M

def compare(n,kw,kc,pl,ph,max_nodes=100000):
    """Strictly compare entire branch kc with a feasible kw witness at every p."""
    assert pl>2 and kw!=kc and 1<=kw<=(n-1)//2 and 1<=kc<=(n-1)//2
    if 2*kc==n-1:
        assert 2*kw<n-1
        return 0,0,None
    stack=[(pl,ph,0)]; nodes=depth=0; minimum=None
    while stack:
        a,b,d=stack.pop();nodes+=1;depth=max(depth,d);assert nodes<=max_nodes and d<=55,(n,kw,kc,a,b,d)
        z,Rw,Rwp,_,Rw0,_,_,_=fixed(n,kw,a,b)
        zc,Rc,Rcp,Rcx,Rc0,den,dx,M=fixed(n,kc,a,b)
        margin=None
        dp=HI.multiply((Rcp-Rwp).absmax(),radius(a,b));delta0=Rc0-Rw0
        delta=I(max((Rc-Rw).l,LO.subtract(delta0.l,dp)),min((Rc-Rw).h,HI.add(delta0.h,dp)))
        if Rw.l>=1 and delta.h<0:
            h=(delta*den).h
            slope=(den*Rcx+delta*dx).absmax()
            err=HI.divide(HI.multiply(slope,slope),LO.multiply(TWO,M))
            margin=LO.subtract(h.copy_negate(),err)
        if margin is not None and margin>0:
            minimum=margin if minimum is None else min(minimum,margin);continue
        assert a<b,('failed point',n,kw,kc,a,delta,margin)
        p0=midpoint(a,b);assert a<p0<b
        stack.extend([(p0,b,d+1),(a,p0,d+1)])
    return nodes,depth,minimum

def window(n,k,a,b):
    """Localize the unique maximum via the strong concavity tangent bound."""
    z,R,Rp,Rx,R0,den,dx,M=fixed(n,k,a,b)
    if R.l<1:return None
    err=HI.divide(HI.multiply(TWO,(den*Rx).absmax()),M)
    l=max(Z,LO.subtract(z,err));h=min(O,HI.add(z,err))
    return I(l,h)

def monotone(n,pl,ph,sign,max_nodes=100000):
    """Certify strict envelope difference monotonicity on [pl,ph]."""
    stack=[(pl,ph,0)];nodes=depth=0;minimum=None
    while stack:
        a,b,d=stack.pop();nodes+=1;depth=max(depth,d);assert nodes<=max_nodes and d<=55,(n,a,b,d)
        w1=window(n,1,a,b);w2=window(n,2,a,b)
        if w1 is not None and w2 is not None:
            p=I(a,b);v1=ratio(n-2,1,p,w1,True)[1];v2=ratio(n-3,2,p,w2,True)[1];diff=v2-v1
            margin=diff.l if sign>0 else diff.h.copy_negate()
            if margin>0:
                minimum=margin if minimum is None else min(minimum,margin);continue
        assert a<b,('failed derivative point',n,a,w1,w2)
        c=midpoint(a,b);assert a<c<b;stack.extend([(c,b,d+1),(a,c,d+1)])
    return nodes,depth,minimum

if __name__=='__main__':
    import time
    t=time.monotonic()
    def run(n,kw,kc,a,b):
        s=compare(n,kw,kc,D(a),D(b));print('CMP',n,kw,kc,a,b,s,flush=True);return s
    def cross(n,a,b,al,ah):
        s=monotone(n,D(a),D(b),-1);print('MON',n,a,b,s,flush=True)
        run(n,2,1,al,al);run(n,1,2,ah,ah)
    for n in (19,20):
        for k in range(3,(n-1)//2+1):run(n,1,k,'2.9','4')
    run(19,2,1,'2.9','2.91');run(19,1,2,'2.93','4')
    cross(19,'2.91','2.93','2.91964','2.91965')
    run(20,2,1,'2.9','3.73');run(20,1,2,'3.76','4')
    cross(20,'3.73','3.76','3.74658','3.74659')
    run(21,2,1,'3.73','4')
    print('PASS elapsed',time.monotonic()-t,flush=True)
