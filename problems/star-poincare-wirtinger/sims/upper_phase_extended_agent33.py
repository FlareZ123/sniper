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
    M=max((p*(p-1)*(u+1)*power(I(v)/u,p-2)).l,
          (p*(p-1)*v/power(I(2),I(max(D(1),HI.subtract(ph,D(2)))))).l)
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
            err=HI.divide(HI.multiply(slope,slope),LO.multiply(LO.multiply(TWO,M),Rw.l))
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
    err=HI.divide(HI.multiply(TWO,(den*Rx).absmax()),LO.multiply(M,R.l))
    l=max(Z,LO.subtract(z,err));h=min(O,HI.add(z,err))
    return I(l,h)

def monotone(n,pl,ph,sign,max_nodes=100000):
    """Certify strict envelope difference monotonicity on [pl,ph]."""
    stack=[(pl,ph,0)];nodes=depth=0;minimum=None
    while stack:
        a,b,d=stack.pop();nodes+=1;depth=max(depth,d);assert nodes<=max_nodes and d<=55,(n,a,b,d)
        w1=window(n,1,a,b);w2=window(n,2,a,b)
        if w1 is not None and w2 is not None:
            p=I(a,b);r1,d1,_=ratio(n-2,1,p,w1,True);r2,d2,_=ratio(n-3,2,p,w2,True);diff=d2/r2-d1/r1
            margin=diff.l if sign>0 else diff.h.copy_negate()
            if margin>0:
                minimum=margin if minimum is None else min(minimum,margin);continue
        assert a<b,('failed derivative point',n,a,w1,w2)
        c=midpoint(a,b);assert a<c<b;stack.extend([(c,b,d+1),(a,c,d+1)])
    return nodes,depth,minimum

# All numerical root guesses below are just rational bracket candidates.
roots={20:D('3.74658')}
roots.update({n:D(r) for n,r in enumerate(["4.315773","4.795444","5.230125","5.638472","6.030006","6.410154","6.782240","7.148418","7.510141","7.868428","8.224014","8.577443","8.929127","9.279385","9.628465","9.976567","10.323849","10.670440","11.016447","11.361957","11.707043","12.051766","12.396178","12.740322","13.084235","13.427949","13.771492","14.114886","14.458153","14.801309","15.144371","15.487351","15.830261","16.173112","16.515913","16.858672","17.201396","17.544090","17.886762","18.229415","18.572055","18.914684","19.257307","19.599926","19.942545"],21)})

def check(n,top):
    import time
    p0=roots[n];prev=max(D(4),roots[n-1]);lo=p0-D('.01');hi=p0+D('.01')
    stats=[];t=time.monotonic()
    stats.append(compare(n,2,1,prev,lo))
    stats.append(compare(n,1,2,hi,top))
    stats.append(monotone(n,lo,hi,-1))
    stats.append(compare(n,2,1,p0,p0))
    stats.append(compare(n,1,2,p0+D('.000001'),p0+D('.000001')))
    for k in range(3,(n-1)//2+1):
        stats.append(compare(n,1,k,p0,top))
    print('PASS n',n,'root',p0,'calls',len(stats),'nodes',sum(s[0] for s in stats),'depth',max(s[1] for s in stats),'monotone',stats[2],'secs',round(time.monotonic()-t,2),flush=True)

if __name__=='__main__':
    import argparse,time
    parser=argparse.ArgumentParser()
    parser.add_argument('--orders',nargs=2,type=int)
    parser.add_argument('--base',action='store_true')
    parser.add_argument('--final',action='store_true')
    args=parser.parse_args()
    default=not(args.orders or args.base or args.final)
    t=time.monotonic();top=D(20)
    if default or args.base:
        for n in (19,20):
            stats=[compare(n,1,k,D(4),top) for k in range(2,(n-1)//2+1)]
            print('BASE',n,len(stats),sum(s[0] for s in stats),max(s[1] for s in stats),flush=True)
    if default or args.orders:
        a,b=args.orders or (21,65);assert 21<=a<=b<=65
        for n in range(a,b+1):check(n,top)
    if default or args.final:
        print('FINAL',66,compare(66,2,1,roots[65],top),flush=True)
    print('PASS elapsed',time.monotonic()-t,flush=True)
