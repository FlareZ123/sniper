#!/usr/bin/env python3
"""Independent exact outward interval checker for a three-orbit ellipse witness.
All arithmetic used by certify is integer; no numerical optimizers or floating point.
The recursive boxes use midpoint mean value bounds. Replays A55 on request.
"""
from dataclasses import dataclass
from math import isqrt
from fractions import Fraction
import argparse
S=1<<48

def ceil(n,d):
    assert d>0
    return -((-n)//d)

@dataclass(frozen=True,slots=True)
class I:
    l:int
    u:int
    @classmethod
    def rat(cls,n,d=1):
        x=Fraction(n,d);return cls(x.numerator*S//x.denominator,ceil(x.numerator*S,x.denominator))
    def __add__(a,b):
        b=iv(b);return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a):return I(-a.u,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);p=[x*y for x in (a.l,a.u) for y in (b.l,b.u)]
        return I(min(p)//S,ceil(max(p),S))
    __rmul__=__mul__
    def inv(a):
        assert a.l>0
        return I(S*S//a.u,ceil(S*S,a.l))
    def __truediv__(a,b):return a*iv(b).inv()
    def __rtruediv__(a,b):return iv(b)*a.inv()
    def sq(a):
        return I(0 if a.l<=0<=a.u else min(a.l*a.l,a.u*a.u)//S,ceil(max(a.l*a.l,a.u*a.u),S))
    def sqrt(a):
        assert a.l>=0
        lo=isqrt(a.l*S);hi=isqrt(a.u*S)
        return I(lo,hi+(hi*hi<a.u*S))
    def mag(a):return max(abs(a.l),abs(a.u))

def iv(x):return x if isinstance(x,I) else I.rat(x)
Z=I(0,0);ONE=I(S,S)

@dataclass(frozen=True,slots=True)
class J:
    v:I
    dc:I=Z
    dt:I=Z
    def __add__(a,b):
        b=jet(b);return J(a.v+b.v,a.dc+b.dc,a.dt+b.dt)
    __radd__=__add__
    def __neg__(a):return J(-a.v,-a.dc,-a.dt)
    def __sub__(a,b):return a+-jet(b)
    def __rsub__(a,b):return jet(b)+-a
    def __mul__(a,b):
        b=jet(b);return J(a.v*b.v,a.dc*b.v+a.v*b.dc,a.dt*b.v+a.v*b.dt)
    __rmul__=__mul__
    def inv(a):
        inv=a.v.inv();scale=-inv.sq();return J(inv,scale*a.dc,scale*a.dt)
    def __truediv__(a,b):return a*jet(b).inv()
    def __rtruediv__(a,b):return jet(b)*a.inv()
    def sq(a):return J(a.v.sq(),2*a.v*a.dc,2*a.v*a.dt)
    def sqrt(a):
        v=a.v.sqrt();scale=(2*v).inv();return J(v,scale*a.dc,scale*a.dt)

def jet(x):return x if isinstance(x,J) else J(iv(x))
F=Fraction

# Configurations: (positive orbit b, negative tip orbits, endpoint weights,
# compact c extent, rational target). Remaining negative weight at minor axis.
W3=(F(19,4),(F(17,32),),(F(348,5000),),(F(139,5000),),6,F(1,10000))
W4=(F(57,16),(F(3,8),F(11,8)),(F(81,1000),F(58,1000)),(F(45,1000),F(63,1000)),5,F(1,1000))
W55=(F(13,4),(F(0),F(3,4),F(3,2),F(9,4)),tuple(F(x,10**6) for x in (54011,19050,113185,51079)),tuple(F(x,10**6) for x in (23593,39999,45669,96078)),5,F(1,1000))

def scalar(c,t,config):
    B,bs,w0,w1,_,_=config
    lam=t/25;C=c.sq();g=c*(1-lam*C/4).sqrt();G=g.sq();H=1-lam*C/2
    # Stable minor-axis offset K=a(K_minor-X_c).
    p=H.sq()+lam*(1+lam*G)
    r=(p.sq()-4*lam.sq()*lam*G).sqrt()
    K=(1+lam*G-2*lam.sq()*G/(p+r))/(((p+r)/2).sqrt()+H)
    # D_b=4L_b + C = R_plus + R_minus - b^2 + two opposite-side corrections.
    def D(z):
        b=jet(z);b2=b.sq();gb=b*(1-lam*b2/4).sqrt();yp=g+gb;ym=g-gb
        if z==0:
            rp=rm=c*(1+(1-lam)*C/4).sqrt()
        else:
            rp=((C-b2).sq()/4+yp.sq()).sqrt()
            if c.v.l>=b.v.u:ab=c-b
            elif c.v.u<=b.v.l:ab=b-c
            else:raise AssertionError('cusp split')
            rm=ab*(c+b)*(F(1,4)+((1-lam*(C+b2)/4)/yp).sq()).sqrt()
        h=2-lam*(C+b2)/2
        def j(y):return lam*y.sq()/((h.sq()+lam.sq()*y.sq()).sqrt()+h)
        return rp+rm-b2+j(yp)+j(ym)
    # Correlate cancellation exactly: 4F = D_B - sum w_b D_b + (1-W)(C-4K).
    weights=[jet(u)+(v-u)*t for u,v in zip(w0,w1)]
    return (D(B)-sum(w*D(b) for b,w in zip(bs,weights))+(1-sum(weights))*(C-4*K))/4

def evaluate(c0,c1,t0,t1,config):
    return scalar(J(I(c0,c1),ONE,Z),J(I(t0,t1),Z,ONE),config)

def certify(config,save=None):
    B,bs,w0,w1,extent,tar=config
    assert all(w>=0 for w in w0+w1) and max(sum(w0),sum(w1))<=F(1,4)
    cs=sorted(set((F(0),*bs,B,F(extent))));cs=[int(c*S) for c in cs]
    assert all(F(x,S)==q for x,q in zip(cs,sorted(set((F(0),*bs,B,F(extent))))))
    boxes=[(c0,c1,0,S,0) for c0,c1 in zip(cs,cs[1:])];leaves=[];visit=depthmax=0;least=1<<100
    threshold=I.rat(tar).u
    while boxes:
        c0,c1,t0,t1,depth=boxes.pop();visit+=1;depthmax=max(depthmax,depth)
        cm=(c0+c1)//2;tm=(t0+t1)//2
        try:
            v=evaluate(c0,c1,t0,t1,config)
            if v.v.l>threshold:lb=v.v.l;dc=dt=0
            else:
                m=evaluate(cm,cm,tm,tm,config)
                dc=ceil(v.dc.mag()*max(cm-c0,c1-cm),S)
                dt=ceil(v.dt.mag()*max(tm-t0,t1-tm),S)
                lb=m.v.l-dc-dt
        except AssertionError:
            lb=-(1<<100);dc=c1-c0;dt=t1-t0
        if lb>threshold:
            least=min(least,lb);leaves.append((c0,c1,t0,t1,lb));continue
        assert depth<50 and c0<cm<c1 and t0<tm<t1,(c0,c1,t0,t1,depth)
        if dc>=dt:boxes.extend([(c0,cm,t0,t1,depth+1),(cm,c1,t0,t1,depth+1)])
        else:boxes.extend([(c0,c1,t0,tm,depth+1),(c0,c1,tm,t1,depth+1)])
    print('PASS',len(leaves),'leaves',visit,'visited','max depth',depthmax,'least scaled',least,'scale',S,flush=True)
    if save:
        import json
        with open(save,'w') as f:json.dump(leaves,f,separators=(',',':'))
    return leaves

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--config',choices=['3','4','55'],default='3');p.add_argument('--save');a=p.parse_args()
    certify({'3':W3,'4':W4,'55':W55}[a.config],a.save)
