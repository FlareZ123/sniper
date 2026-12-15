"""Outward dyadic interval certificate for the dense four-row opposite limit.
No floating point is used in the proof. Python 3 standard library only.
"""
from functools import lru_cache
from collections import Counter
P=64
S=1<<P
class I:
    __slots__=('a','b')
    def __init__(self,a,b=None): self.a=a*S; self.b=(a if b is None else b)*S
    @staticmethod
    def raw(a,b):
        x=object.__new__(I);x.a=a;x.b=b;assert a<=b;return x
    def __add__(x,y):
        y=cv(y);return I.raw(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I.raw(-x.b,-x.a)
    def __sub__(x,y):return x+-cv(y)
    def __rsub__(x,y):return cv(y)+-x
    def __mul__(x,y):
        y=cv(y);v=(x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b)
        return I.raw(min(v)//S,-(-max(v)//S))
    __rmul__=__mul__
    def inv(x):
        assert x.a>0 or x.b<0
        return I.raw(S*S//x.b,-((-S*S)//x.a))
    def __truediv__(x,y):return x*cv(y).inv()
    def __rtruediv__(x,y):return cv(y)*x.inv()
    def __pow__(x,n):
        assert isinstance(n,int) and n>=0
        z=I(1)
        while n:
            if n&1:z=z*x
            n//=2
            if n:x=x*x
        return z
    def mag(x):return max(abs(x.a),abs(x.b))
    def __repr__(x):return '[%s,%s]'%(x.a/S,x.b/S)
def cv(x):return x if isinstance(x,I) else I(x)
def ratio(a,b):return I.raw(a*S//b,-((-a*S)//b))
def atanh2(a,b):
    # 0 <= a/b <= 1/3. Tail after 32 terms < 2^-100 < 1/S.
    assert 0<=3*a<=b
    v=ratio(a,b);vv=v*v;term=v;z=I(0)
    for j in range(32):z=z+term/(2*j+1);term=term*vv
    z=2*z
    return I.raw(z.a,z.b+1)
LN2=atanh2(1,3)
@lru_cache(maxsize=131072)
def logpoint(q):
    assert q>0
    e=q.bit_length()-1; m=1<<e
    return atanh2(q-m,q+m)+(e-P)*LN2

def log(x):
    assert x.a>0
    return I.raw(logpoint(x.a).a,logpoint(x.b).b)
@lru_cache(maxsize=131072)
def exppoint(q):
    if q<0:return exppoint(-q).inv()
    k=max(0,q.bit_length()-(P-3));v=I.raw(q//(1<<k),-((-q)//(1<<k)))
    assert 0<=v.a<=v.b<=S//8
    # Taylor through degree 24, tail < 2^-100 < 1/S.
    z=term=I(1)
    for j in range(1,25):term=term*v/j;z=z+term
    z=I.raw(z.a,z.b+1)
    for j in range(k):z=z*z
    return z

def exp(x):return I.raw(exppoint(x.a).a,exppoint(x.b).b)
def power(x,y):
    assert x.a>=0
    if x.a==0:
        assert y.a>0
        if x.b==0:return I(0)
        hi=exp(I.raw(y.a if x.b<=S else y.b,y.a if x.b<=S else y.b)*log(I.raw(x.b,x.b))).b
        return I.raw(0,hi)
    return exp(y*log(x))

# First-order interval automatic differentiation. Only used away from zero bases.
class AD:
    __slots__=('v','t','u')
    def __init__(self,v,t=0,u=0):self.v=cv(v);self.t=cv(t);self.u=cv(u)
    def __add__(x,y):
        y=ad(y);return AD(x.v+y.v,x.t+y.t,x.u+y.u)
    __radd__=__add__
    def __neg__(x):return AD(-x.v,-x.t,-x.u)
    def __sub__(x,y):return x+-ad(y)
    def __rsub__(x,y):return ad(y)+-x
    def __mul__(x,y):
        y=ad(y);return AD(x.v*y.v,x.t*y.v+x.v*y.t,x.u*y.v+x.v*y.u)
    __rmul__=__mul__
    def inv(x):
        v=x.v.inv();return AD(v,-x.t*v*v,-x.u*v*v)
    def __truediv__(x,y):return x*ad(y).inv()
    def __rtruediv__(x,y):return ad(y)*x.inv()
    def __pow__(x,n):
        assert isinstance(n,int) and n>=0
        if n==0:return AD(1)
        v=x.v**n;d=n*x.v**(n-1);return AD(v,d*x.t,d*x.u)
def ad(x):return x if isinstance(x,AD) else AD(x)
def pw(x,y):
    if isinstance(x,AD):
        y=ad(y);l=log(x.v);v=exp(y.v*l)
        return AD(v,v*(y.t*l+y.v*x.t/x.v),v*(y.u*l+y.v*x.u/x.v))
    return power(x,y)

def schur(t,u):
    D=(t*t*u*u-t*u*u+3*t*u+t+2)/((t+1)*(u+1))
    U=-(t*t*u*u-t*u*u+2*t*u-t+4)/(u+1)**2
    L=-(t*t*u*u-t*u*u+4*t*u-t+1)/(t+1)**2
    Q=t*(2*t*u-u+3)**2/((t+1)**2*(u+1)**2)
    p=(t-1)*pw(1+u,t-2);q=pw(1-u,t)/t
    z=(t-1)*(t-2)*(t-3)*pw(1+2*u,t-4)
    w=pw(1-2*u,t+2)/(t*(t+1)*(t+2))
    A=p*q
    return 1-2*D*A+Q*A*A-z*w+L*z*q*q+U*p*p*w

def cert():
    # Adaptive exact cover of [1,6] x [0,1/2]. Integer endpoint boxes.
    stack=[(S,6*S,0,S//2,0)];stats=Counter();minimum=None;maxdepth=0
    while stack:
        a,b,c,d,depth=stack.pop();maxdepth=max(maxdepth,depth)
        t=I.raw(a,b);u=I.raw(c,d)
        v=schur(t,u)
        if v.a>0:
            stats['direct']+=1;minimum=v.a if minimum is None else min(minimum,v.a);continue
        if d<S//2:
            mt=(a+b)//2;mu=(c+d)//2
            mid=schur(I.raw(mt,mt),I.raw(mu,mu))
            v=schur(AD(t,1,0),AD(u,0,1))
            err=(max(mt-a,b-mt)*v.t.mag()+max(mu-c,d-mu)*v.u.mag()+S-1)//S
            lb=mid.a-err
            if lb>0:
                stats['mean_value']+=1;minimum=lb if minimum is None else min(minimum,lb);continue
        assert depth<50,(a,b,c,d)
        # t width relative to u width; u has a stronger influence.
        if b-a>8*(d-c):
            m=(a+b)//2;assert a<m<b
            stack.extend([(a,m,c,d,depth+1),(m,b,c,d,depth+1)])
        else:
            m=(c+d)//2;assert c<m<d
            stack.extend([(a,b,c,m,depth+1),(a,b,m,d,depth+1)])
        stats['split']+=1
        if stats['split']%5000==0:print(dict(stats),'pending',len(stack),'depth',maxdepth,flush=True)
    print('PASS',dict(stats),'maxdepth',maxdepth,'minimum lower bound numerator',minimum,'over',S,flush=True)
def rational_checks():
    from fractions import Fraction as F
    from itertools import permutations
    from math import prod
    q=(2,1,1,0)
    count=0
    for t0 in range(1,7):
        for a in range(17):
            t=F(t0);u=F(a,32)
            def entry(i,j):
                k=i-j
                ratio=F(1,prod(t+h for h in range(k))) if k>=0 else prod(t-h for h in range(1,-k+1))
                return ratio*(1+u*(q[i]-q[j]))**(t0+k-1)
            mat=[[entry(i,j) for j in range(4)]for i in range(4)]
            det=sum((-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))*prod(mat[i][p[i]] for i in range(4)) for p in permutations(range(4)))
            # Independently evaluate the rational Schur expression, not interval algebra.
            D=(t*t*u*u-t*u*u+3*t*u+t+2)/((t+1)*(u+1))
            U=-(t*t*u*u-t*u*u+2*t*u-t+4)/(u+1)**2
            L=-(t*t*u*u-t*u*u+4*t*u-t+1)/(t+1)**2
            Q=t*(2*t*u-u+3)**2/((t+1)**2*(u+1)**2)
            assert Q==D*D-U*L
            p=(t-1)*(1+u)**(t0-2);qv=(1-u)**t0/t
            z=(t-1)*(t-2)*(t-3)*(1+2*u)**(t0-4)
            w=(1-2*u)**(t0+2)/(t*(t+1)*(t+2));A=p*qv
            val=1-2*D*A+Q*A*A-z*w+L*z*qv*qv+U*p*p*w
            assert val==t*det and val>0
            enclosure=schur(I(t0),ratio(a,32))
            assert F(enclosure.a,S)<=val<=F(enclosure.b,S)
            count+=1
    print('Exact Schur/determinant/enclosure checks:',count)

if __name__=='__main__':
    assert __debug__, 'run without -O'
    rational_checks()
    cert()
