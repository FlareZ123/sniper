"""Independent exact directed-integer interval proof of the Qi-Li contact.

Binet expansion through B16, next-term signed remainder for derivatives 0..3.
See accompanying proof for analytic justification. No floating point arithmetic.
"""
from functools import lru_cache
from math import prod

S=1<<160
ceil=lambda a,b: -((-a)//b)
class I:
    __slots__=('l','h')
    def __init__(self,l,h=None):
        self.l=l; self.h=l if h is None else h
        assert self.l<=self.h
    @staticmethod
    def q(p,q=1):
        assert q>0
        return I(p*S//q,ceil(p*S,q))
    @staticmethod
    def of(x): return x if isinstance(x,I) else I.q(x)
    def __add__(a,b):
        b=I.of(b); return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a): return I(-a.h,-a.l)
    def __sub__(a,b): return a+-I.of(b)
    def __rsub__(a,b): return I.of(b)+-a
    def __mul__(a,b):
        b=I.of(b); z=[x*y for x in (a.l,a.h) for y in (b.l,b.h)]
        return I(min(z)//S,ceil(max(z),S))
    __rmul__=__mul__
    def inv(a):
        assert a.l>0 or a.h<0
        return I(S*S//a.h,ceil(S*S,a.l))
    def __truediv__(a,b): return a*I.of(b).inv()
    def __rtruediv__(a,b): return I.of(b)*a.inv()
    def __pow__(a,n):
        assert n>=0
        r=I.q(1)
        for _ in range(n):r=r*a
        return r

def atanh_log(p,q):
    assert 0<=3*p<=q
    u=I.q(p,q); v=u*u; z=u; y=I.q(0)
    for i in range(80):
        y+=2*z/(2*i+1); z*=v
    return y+I(0,ceil(S,3**160))
LOG2=atanh_log(1,3)
@lru_cache(maxsize=32768)
def logpoint(v):
    assert v>0
    k=v.bit_length()-S.bit_length()
    p,q=(v,S<<k) if k>=0 else (v<<(-k),S)
    assert q<=p<2*q
    return atanh_log(p-q,p+q)+k*LOG2

def log(x):
    x=I.of(x)
    return I(logpoint(x.l).l,logpoint(x.h).h)

def atan(q):
    a=I.q(0)
    for j in range(80): a+=I.q((-1)**j,(2*j+1)*q**(2*j+1))
    e=ceil(S,161*q**161)
    return a+I(-e,e)
LOG2PI=log(2*(16*atan(5)-4*atan(239)))
# B_(2n), n=1..9. The 9th term bounds the signed remainder.
BERN=[(1,6),(-1,30),(1,42),(-1,30),(5,66),(-691,2730),(7,6),(-3617,510),(43867,798)]
@lru_cache(maxsize=32768)
def point(v):
    x=I(v); z=x+32; iz=1/z; lz=log(z); half=I.q(1,2)
    out=[(z-half)*lz-z+half*LOG2PI, lz-half*iz,
         iz+half*iz**2, -iz**2-iz**3]
    for n,(p,q) in enumerate(BERN,1):
        a=2*n-1
        for j in range(4):
            c=I.q(p*(-1)**j*prod(range(a,a+j)),q*(2*n)*a)*iz**(a+j)
            if n==9:out[j]+=I(min(0,c.l),max(0,c.h))
            else:out[j]+=c
    fact=I.q(1)
    for j in range(32):
        y=x+j; iy=1/y; fact*=y
        out[1]-=iy;out[2]+=iy**2;out[3]-=2*iy**3
    out[0]-=log(fact)
    return tuple(out)

def special(x):
    a,b=point(x.l),point(x.h)
    return (I(a[0].l,b[0].h),I(a[1].l,b[1].h),I(b[2].l,a[2].h),I(a[3].l,b[3].h))

def G(x,t,n):
    L,P,P1,P2=special(x)
    A=x*x+t; B=x+t; D=log(A/B); D1=2*x/A-1/B
    if n==0:return P*D-L*D1
    D2=2*(t-x*x)/A**2+1/B**2
    if n==1:return P1*D-L*D2
    D3=4*x*(x*x-3*t)/A**3-2/B**3
    assert n==2
    return P2*D+P1*D1-P*D2-L*D3

def cover(a,b,t,n,bound):
    pending=[(a*S,b*S,0)];accepted=0
    while pending:
        l,h,d=pending.pop(); x=I(l,h); y=G(x,t,n)
        if n==0 and y.l<=bound.h:
            mid=(l+h)//2
            y=G(I(mid),t,0)+G(x,t,1)*I(l-mid,h-mid)
        if y.l>bound.h:accepted+=1;continue
        assert d<25,(a,b,n,l,h,d,y.l,y.h)
        mid=(l+h)//2;pending.extend(((l,mid,d+1),(mid,h,d+1)))
    return accepted

def main():
    # The full contact box, independently proved with a strictly positive curvature margin.
    a=cover(2,8,I.q(213),0,I.q(0));b=cover(10,64,I.q(213),0,I.q(0))
    m=I.q(1,1000);c=0
    for j in range(16):c+=cover(8,10,I(212*S+j*S//16,212*S+(j+1)*S//16),2,m)
    assert log(I.q(4096,277)).l>2*S
    print('outside positivity cells',a,b,'; convexity cells',c,flush=True)
    lo=I.q(212437324847311,10**12);hi=I.q(212437324847312,10**12)
    x=I.q(8891410405152421857,10**18)
    g=G(x,lo,0);d=G(x,lo,1)
    assert g.l>0 and (2*m*g-d*d).l>0
    assert G(x,hi,0).h<0
    t=I(lo.l,hi.h)
    xlo=I.q(88914104051,10**10);xhi=I.q(88914104052,10**10)
    assert G(xlo,t,1).h<0 and G(xhi,t,1).l>0
    print('Certified: 212.437324847311 < tau* < 212.437324847312',flush=True)
    print('Certified: 8.8914104051 < unique x* < 8.8914104052',flush=True)
    print('ALL EXACT CHECKS PASSED',flush=True)

if __name__=='__main__':main()

# Compactify the parameter: u=1/tau, including u=0 as a limit.
# H=G/u extends to u=0; the normalized log difference is stable there.
@lru_cache(maxsize=32768)
def ellpoint(v):
    if v==0:return I.q(1)
    z=I(v)
    # ell(z)=log(1+z)/z; integral of 1/(1+s*z), decreasing for z>=0.
    if v<S//1000000:return I((1/(1+z)).l,S)
    return log(1+z)/z

def ell(z):
    assert z.l>=0
    return I(ellpoint(z.h).l,ellpoint(z.l).h)

def normD(x,u):
    # D/u increases in x>1 and decreases in u>=0 by its integral.
    def val(x,u):
        h=x*(x-1);b=1+u*x
        return h/b*ell(u*h/b)
    a=val(I(x.l),I(u.h));b=val(I(x.h),I(u.l))
    return I(a.l,b.h)

def H(x,u):
    L,P,P1,_=special(x)
    A=1+u*x*x;B=1+u*x;D=normD(x,u)
    D1=2*x/A-1/B
    D2=2*(1-u*x*x)/A**2+u/B**2
    return P*D-L*D1,P1*D-L*D2

def no_double():
    # Complete rectangle including the infinite-parameter boundary, not a sampled grid.
    boxes=[(2*S,64*S,0,I.q(1,213).h,0)];accepted=[0,0]; maxd=0
    while boxes:
        l,h,a,b,d=boxes.pop();x=I(l,h);u=I(a,b);g,gx=H(x,u)
        if g.l>0 or g.h<0:accepted[0]+=1;maxd=max(maxd,d);continue
        if gx.l>0 or gx.h<0:accepted[1]+=1;maxd=max(maxd,d);continue
        assert d<48,(l,h,a,b,d,g.l,g.h,gx.l,gx.h)
        # Alternate dimension, weighted by initial scale; x derivative cancellation
        # tends to require finer x boxes, so use four x subdivisions per two u splits.
        if (d%3)!=2:
            mid=(l+h)//2;boxes.extend(((l,mid,a,b,d+1),(mid,h,a,b,d+1)))
        else:
            mid=(a+b)//2;boxes.extend(((l,h,a,mid,d+1),(l,h,mid,b,d+1)))
    print('No double critical point on [2,64] x [0,1/213]:',accepted,'cells; depth',maxd,flush=True)

if __name__=='__main__':no_double()

def limit_brackets():
    assert LOG2.h<I.q(7,10).l and log(64).l>4*S
    a=H(I.q(559597317,10**8),I.q(0))[0]
    b=H(I.q(559597318,10**8),I.q(0))[0]
    assert a.l>0 and b.h<0
    def phi(y):
        z=y*y; return 2*z-(1+z)*log(1+z)
    assert phi(I.q(198029130,10**8)).l>0
    assert phi(I.q(198029131,10**8)).h<0
    print('Certified: 5.59597317 < a < 5.59597318; 1.98029130 < beta < 1.98029131',flush=True)

if __name__=='__main__':limit_brackets()
