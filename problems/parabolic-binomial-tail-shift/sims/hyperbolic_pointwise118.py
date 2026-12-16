"""Pointwise hyperbolic Gaussian comparison certificate (Agent118).
All interval operations use outward-rounded fixed point integers.
"""
from math import isqrt
from fractions import Fraction as F
from functools import lru_cache
Q=10**14

def ceildiv(a,b):return -((-a)//b)
class I:
    __slots__=('l','r')
    def __init__(self,l,r=None,raw=False):
        if raw:self.l=l;self.r=l if r is None else r
        else:
            l=F(l);r=l if r is None else F(r)
            self.l=l.numerator*Q//l.denominator;self.r=ceildiv(r.numerator*Q,r.denominator)
        assert self.l<=self.r
    @staticmethod
    def as_i(x):return x if isinstance(x,I) else I(x)
    def __add__(a,b):
        b=I.as_i(b);return I(a.l+b.l,a.r+b.r,True)
    __radd__=__add__
    def __neg__(a):return I(-a.r,-a.l,True)
    def __sub__(a,b):return a+-I.as_i(b)
    def __rsub__(a,b):return I.as_i(b)+-a
    def __mul__(a,b):
        b=I.as_i(b);p=(a.l*b.l,a.l*b.r,a.r*b.l,a.r*b.r)
        return I(min(p)//Q,ceildiv(max(p),Q),True)
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I.as_i(b);assert b.l>0
        return a*I(Q*Q//b.r,ceildiv(Q*Q,b.l),True)
    def sq(a):
        return I((0 if a.l<=0<=a.r else min(a.l*a.l,a.r*a.r))//Q,ceildiv(max(a.l*a.l,a.r*a.r),Q),True)
    def sqrt(a):
        assert a.l>=0
        return I(isqrt(a.l*Q),isqrt(a.r*Q)+1,True)

def atan(x,n=12):
    s=sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)),F(0));t=s+(-1)**n*x**(2*n+1)/F(2*n+1)
    return min(s,t),max(s,t)
a,b=atan(F(1,5));c,d=atan(F(1,239));lo=16*a-4*d;hi=16*b-4*c
h0l=88622692545275;h0r=88622692545276
assert 4*F(h0l,Q)**2<lo and hi<4*F(h0r,Q)**2
coeff=[I(h0l,h0r,True),I(F(1,2))]
for j in range(2,25): coeff.append(coeff[j-2]/(2*j))
@lru_cache(maxsize=500000)
def H_pt(x):
    assert 0<=x<=2*Q
    u=I(x,x,True);p=I(1);s=coeff[0]
    for j in range(1,23):
        p=p*u;s=s+coeff[j]*p
    p=p*u;tail=coeff[23]*p+coeff[24]*p*u
    return s.l,s.r+ceildiv(tail.r*10,9)
def moments(u,n):
    assert u.l>=0 and u.r<=2*Q
    h=I(H_pt(u.l)[0],H_pt(u.r)[1],True)
    mm=[h]
    if n: mm.append((u*h+1)/2)
    for j in range(1,n):mm.append((u*mm[-1]+j*mm[-2])/2)
    return mm

def bound(a,t,z):
    # Here a,t are constant intervals enclosing exact c/m-1 and 1/m.
    B0=a/2+1
    p=B0-3*t/2
    f=1-p*t*z.sq();b=1-t*(1-t)*z.sq()
    if f.l<=0:return None
    Froot=f.sqrt();u=a*z;V=(a-t)*z/Froot
    V=I(max(0,V.l),V.r,True)
    if u.r>2*Q or V.r>2*Q:return None
    e=t*z
    d1=(z*(1-a/2-t/2)-t*(1-t).sq()*z*z.sq())/(Froot*(Froot+b))
    d2=(1-u*p*z/(Froot+1))/Froot
    h0,h1=moments(u,1)
    h2=moments(I(min(u.l,V.l),min(u.r,V.r),True),2)[2]
    vv=moments(V,6)
    # Taylor convexity bound on H(u)-H(V), and global sextic log cosh comparison.
    return d1*h0 + b/Froot*(d2*h1-e*d2.sq()*h2/2-e*vv[4]/(6*f)+2*e*e.sq()*vv[6]/(45*f.sq()))

def small_m(lo=1,hi=2):
    total=leaves=0;deepest=0;maxub=0
    target=347*Q//400
    for m in range(lo,hi+1):
        t=I(F(1,m));zmax=(I(F(m*m,m*m+1))).sqrt().r
        for c in range(2*m,62*m//25+1):
            a=I(F(c-m,m));stack=[(0,zmax,0)]
            while stack:
                l,r,depth=stack.pop();total+=1
                ub=bound(a,t,I(l,r,True))
                if ub is not None and ub.r<target:
                    leaves+=1;deepest=max(depth,deepest);maxub=max(maxub,ub.r);continue
                assert depth<40 and r-l>1,(m,c,l,r,depth,ub.r if ub else None)
                mid=(l+r)//2;stack.extend([(l,mid,depth+1),(mid,r,depth+1)])
        if m==lo or m%5==0 or m==hi:print('m',m,'total nodes',total,'leaves',leaves,'depth',deepest,'maxub',maxub,flush=True)
    return total,leaves,deepest,maxub

def diff_bound(a,t,z):
    B0=a/2+1;p=B0-3*t/2
    f=1-p*t*z.sq();b=1-t*(1-t)*z.sq()
    if f.l<=0:return None
    r=f.sqrt();u=a*z;V=(a-t)*z/r
    V=I(max(0,V.l),V.r,True)
    if u.r>2*Q or V.r>2*Q:return None
    e=t*z;B=B0*z;pn=-p*z;R1=pn/(r+1);q=z*(1-a/2)
    d1=(q-t*z/2-t*(1-t).sq()*z*z.sq())/(r*(r+b))
    d2=(1+u*R1)/r;d20=1-u*B/2
    d1diff=(-I(F(1,2))-(1-t).sq()*z.sq()-q/2*(pn+R1*b-(1-t)*z))/(r*(r+b))
    d2diff=(u*(I(F(3,2))+B*R1/2)/(r+1)-d20*R1)/r
    h0,h1=moments(u,1);hm=moments(I(min(u.l,V.l),min(u.r,V.r),True),2)[2];vv=moments(V,6)
    return d1diff*h0+(d2diff-d1*d2)*h1+b/r*(-d2.sq()*hm/2-vv[4]/(6*f)+2*e.sq()*vv[6]/(45*f.sq()))

def cert_continuous(tmax=F(1,3)):
    a0=I(1,F(37,25));t0=I(0,tmax);z0=I(0,1)
    sizes=[a0.r-a0.l,t0.r-t0.l,z0.r-z0.l]
    stack=[(a0,t0,z0,0)];total=leaves=depthmax=0;worst=-10**100
    while stack:
        a,t,z,depth=stack.pop();total+=1
        ub=diff_bound(a,t,z)
        if ub is not None and ub.r<0:
            leaves+=1;depthmax=max(depth,depthmax);worst=max(worst,ub.r);continue
        assert depth<60,(a.l,a.r,t.l,t.r,z.l,z.r,depth,ub.r if ub else None)
        x=[a,t,z];j=max(range(3),key=lambda j:F(x[j].r-x[j].l,sizes[j]));mid=(x[j].l+x[j].r)//2
        assert x[j].l<mid<x[j].r
        left=x[:];right=x[:];left[j]=I(x[j].l,mid,True);right[j]=I(mid,x[j].r,True)
        stack.append((*left,depth+1));stack.append((*right,depth+1))
    print('continuous result',total,leaves,depthmax,worst,'tmax',tmax,flush=True)
    return total,leaves,depthmax,worst

if __name__=='__main__':
    u=I(F(3,4));h0,h1=moments(u,1)
    fv=u*(h0-u*h1);assert 100*fv.l>49*Q
    print('F(3/4) lower numerator over Q',fv.l)
    print('small m',small_m())
    cert_continuous()
