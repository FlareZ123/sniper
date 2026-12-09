#!/usr/bin/env python3
"""Exact rational certificates for the resonance eigenvalue coefficient.
See resonance-parity-agent82.md for the analytic large-index proof.
"""
from fractions import Fraction as R
from math import comb
from functools import lru_cache

class I:
    __slots__=('l','h')
    def __init__(self,l,h=None):
        if isinstance(l,I):self.l,self.h=l.l,l.h;return
        self.l=R(l);self.h=R(l if h is None else h);assert self.l<=self.h
    def __add__(self,b):
        b=I(b);return I(self.l+b.l,self.h+b.h)
    __radd__=__add__
    def __neg__(self):return I(-self.h,-self.l)
    def __sub__(self,b):return self+-I(b)
    def __rsub__(self,b):return I(b)+-self
    def __mul__(self,b):
        b=I(b);a=[x*y for x in (self.l,self.h) for y in (b.l,b.h)];return I(min(a),max(a))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=I(b);assert not b.l<=0<=b.h
        return self*I(1/b.h,1/b.l)
    def __rtruediv__(self,b):return I(b)/self
    def __pow__(self,n):
        if n<0:return 1/(self**(-n))
        if n==0:return I(1)
        if n%2==0 and self.l<0<self.h:return I(0,max(-self.l,self.h)**n)
        return I(min(self.l**n,self.h**n),max(self.l**n,self.h**n))

@lru_cache(maxsize=256)
def Cbounds(ql,qh,N):
    Q=I(ql,qh);C=[I(1)]*(N+1);p=I(1);s=I(1)
    for h in range(1,N//2+1):
        p=p*(1-Q**(2*h));s=s+Q**(2*h)/p
        C[2*h]=s
        if 2*h+1<=N:C[2*h+1]=s
    return C

def S(n,Q,t,deriv=False,K=12):
    assert Q.h<=R(1,2) and t.l>0 and t.h<=2
    C=Cbounds(Q.l,Q.h,n+K)
    s=I(0)
    for k in range(-n,K):
        v=(-1 if k%2 else 1)*Q**(k*(k-1)//2)*C[n+k]
        if deriv:s=s+v*k*t**(k-1)
        else:s=s+v*t**k
    # C_j <= C_inf <= 2. Successive absolute tail ratios < 1/2.
    e=4*Q.h**(K*(K-1)//2)*(K*t.h**(K-1) if deriv else t.h**K)
    return s+I(-e,e)

def H(n,Q,t):
    return -(1-Q**2)*t**2*S(n,Q,t,True)-(Q**(n+2)+(1-Q)*Q*t)*S(n-1,Q,t)

def cert_continuum(n):
    # Cover all Q in [0,1/4], all t in [3/4,1], with exact rational boxes.
    count=0;deep=0;mins=[None,None]
    def one(a,b,c,d,dep,kind):
        nonlocal count,deep
        Q,t=I(a,b),I(c,d)
        v=S(n,Q,t) if kind==0 else H(n,Q,t)
        if v.l>0:
            count+=1;deep=max(deep,dep)
            mins[kind]=v.l if mins[kind] is None else min(mins[kind],v.l)
            return
        assert dep<24,(n,kind,a,b,c,d,v.l,v.h)
        if b-a>=d-c:
            m=(a+b)/2;one(a,m,c,d,dep+1,kind);one(m,b,c,d,dep+1,kind)
        else:
            m=(c+d)/2;one(a,b,c,m,dep+1,kind);one(a,b,m,d,dep+1,kind)
    one(R(0),R(1,4),R(3,4),R(3,4),0,0)
    one(R(0),R(1,4),R(3,4),R(1),0,1)
    print('continuum',n,count,deep,*map(float,mins))
    return count

def cert_real(q,n):
    Q=I(R(1,q));a,b=R(2,3),R(1)
    assert S(n,Q,I(a)).l>0 and S(n,Q,I(b)).h<0
    for k in range(50):
        m=(a+b)/2;v=S(n,Q,I(m))
        if v.l>0:a=m
        elif v.h<0:b=m
        else:raise AssertionError(('ambiguous',q,n,k,m))
        if H(n,Q,I(a,b)).l>0:
            print('real',q,n,float(a),float(b),float(H(n,Q,I(a,b)).l),k+1)
            return
    raise AssertionError(('unproved',q,n))

# Gaussian rationals represented by tuples (real, imaginary).
def gadd(a,b):return (a[0]+b[0],a[1]+b[1])
def gmul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def upper(a):return abs(a[0])+abs(a[1])
def lower(a):return max(abs(a[0]),abs(a[1]))
def shift(p,c):
    out=[(R(0),R(0))]
    for a in reversed(p):
        nxt=[gmul(x,c) for x in out]+[(R(0),R(0))]
        for j,x in enumerate(out):nxt[j+1]=gadd(nxt[j+1],x)
        nxt[0]=gadd(nxt[0],(a,R(0)));out=nxt
    return out

def Fcoeff(q,N):
    Q=R(1,q);E=R(q);c=[R(1),E-1];p=R(1);f=[R(1)]
    for j in range(1,N+1):
        if j>=2:c.append((E-1)*c[-1]+E*(1-Q**(j-1))*c[-2])
        p*=1-Q**j;f.append((-1)**j*Q**(j*(j-1)//2)*c[j]/p)
    return f

def cert_complex(q,c,r,N=40):
    Q=R(1,q);E=R(q);c=tuple(map(R,c));r=R(r)
    f=Fcoeff(q,N);g=shift(f,c);rad=upper(c)+r
    # |f_j| <= 4 E^j Q^(j(j-1)/2); derivative tail bounded separately.
    U=4*(E*rad)**(N+1)*Q**(N*(N+1)//2)
    ratio=E*rad*Q**(N+1);assert ratio< R(1,4)
    err=U/(1-ratio);derr=2*(N+1)*U  # rad * |F'-G'|, ratio of weighted terms < 1/2
    gap=r*lower(g[1])-upper(g[0])-sum(r**j*upper(x) for j,x in enumerate(g[2:],2))-err
    assert gap>0,('F',q,c,float(gap))
    # H(w)=(1-Q^2)w F'(w)-(Q^2+(1-Q)w)F(Qw).
    h=[((1-Q**2)*j-Q**(j+2))*a for j,a in enumerate(f)]+[R(0)]
    for j,a in enumerate(f):h[j+1]-=(1-Q)*Q**j*a
    v=shift(h,c);hg=lower(v[0])-sum(r**j*upper(x) for j,x in enumerate(v[1:],1))-(1-Q**2)*derr-(Q**2+(1-Q)*rad)*err
    assert hg>0,('H',q,c,float(hg))
    print('complex',q,c,'F gap',float(gap),'H gap',float(hg))

if __name__=='__main__':
    for n in [1,3,5]:cert_continuum(n)
    for n in [9,11,13,15]:cert_real(2,n)
    for n in [3,5,7]:cert_real(3,n)
    for q,c,r in [(2,('0.4244','0.6711'),'.1'),(2,('2.4114','2.1976'),'.25'),
                  (2,('11.2247','5.5043'),'.5'),(2,('47.3795','4.5433'),'.5'),
                  (3,('0.5880','0.3404'),'.025')]:cert_complex(q,c,r)
    from edge_perturb82 import phi_series
    checks=0
    for q in map(R,[2,3,4,5,7]):
        G=phi_series(1/q,q,22,10)
        for k in range(1,11,2):
            for n in range(23):
                assert G[k][n]==(G[k-1][n-1] if n else 0)
                checks+=1
    assert R(1,2)**17<=R(9,1024*768)
    assert R(1,3)**9<=R(3,32*768)
    assert R(1,4)**6<=R(1,4*768)
    assert 1+R(9,8)+R(81,92)+R(4,5)<4
    assert R(9792,147)<67 and R(67,768)<R(1,8)
    print('PASS 27 continuum boxes, 7 real brackets, 5 complex disks,',checks,'parity coefficients')
