"""Exact second-order jets and finite witness checks for the convex companion.
Run alongside finite_polynomial_plateau1.py: python3 convex_finite_plateau1.py
"""
from fractions import Fraction as F
from itertools import product
import random
from finite_polynomial_plateau1 import mul, mv, dot, hs2, obs, sym, compress

class Jet:
    """Coefficients of a+bt+ct^2, modulo t^3."""
    def __init__(self,a,b=0,c=0): self.a,self.b,self.c=F(a),F(b),F(c)
    @staticmethod
    def cast(v): return v if isinstance(v,Jet) else Jet(v)
    def __add__(self,v):
        v=self.cast(v); return Jet(self.a+v.a,self.b+v.b,self.c+v.c)
    __radd__=__add__
    def __neg__(self): return Jet(-self.a,-self.b,-self.c)
    def __sub__(self,v): return self+-self.cast(v)
    def __rsub__(self,v): return self.cast(v)+-self
    def __mul__(self,v):
        v=self.cast(v)
        return Jet(self.a*v.a,self.a*v.b+self.b*v.a,
                   self.a*v.c+self.b*v.b+self.c*v.a)
    __rmul__=__mul__
    def __truediv__(self,v): return self*(1/F(v))
    def __pow__(self,n):
        assert n>=0
        r=Jet(1)
        for _ in range(n): r=r*self
        return r
    def __eq__(self,v):
        v=self.cast(v); return (self.a,self.b,self.c)==(v.a,v.b,v.c)
    def __repr__(self): return f'Jet({self.a},{self.b},{self.c})'


def params(A,p):
    # A represents V=W/4, also allowed to be signed in the radius-2 ball.
    r,D,h,c=F(1,16),F(1,8),F(1,4),F(1,1024)
    d=mv(A,p)
    w=[x*(a-r)**2 for x,a in zip(p,d)]
    E,S,R,Q=obs(A,w)
    q=hs2(mul(A,A,p),p)
    m1=dot(d,[1]*len(p),p)
    m2=dot(d,d,p)
    chi=h*h*E**2-2*h*R+Q
    g=c*h*E-S-c**3*h*h/6
    psi=sum((x*(a-r)**2*(a-D)**2 for x,a in zip(p,d)),F(0))+(m1-F(5,64))**2+chi**2+g**2
    B=m2+(S+Q)/16384
    score=B+psi*q/2147483648
    return (E,S,R,Q),q,chi,g,psi,B,score


def hessian_test(A,H,p):
    n=len(p)
    J=[[Jet(A[i][j],H[i][j]) for j in range(n)] for i in range(n)]
    O,q,chi,g,psi,B,score=params(J,p)
    d=mv(A,p); e=mv(H,p)
    w=[a*(b-F(1,16))**2 for a,b in zip(p,d)]
    x2=dot(e,e,p)
    hv=mv(H,w); u2=dot(hv,hv,w)
    v2=hs2(mul(H,A,w),w)
    k=u2+v2
    b2=2*B.c; q2=2*q.c; p2=2*psi.c
    assert b2>=x2+k/16384
    a=192*x2+48*k; c=120*x2+44*k
    for z in O:
        assert z.b**2<=a and abs(2*z.c)<=c
    assert a<=786432*b2 and c<=720896*b2
    L=5*x2+29*a; C=4*x2+4*a+18*c
    assert psi.a>=0 and psi.b**2<=4*psi.a*L and p2>=-C
    assert L<=22806533*b2 and C<=16121860*b2
    assert q2>=0 and q.b**2<=4*q.a*q2
    assert 2*score.c>=b2/2+psi.a*q2/4294967296
    if A==[[F(0)]*n for _ in range(n)]:
        assert q2==0


def witness(n):
    p=[F(1,4*n)]*n+[F(3,8)]*2
    N=n+2
    A=[[F(0)]*N for _ in range(N)]
    for i in range(n):
        x=F(2*i+1,2*n)
        for j in range(n):
            A[i][j]=F(0) if i+j<n-1 else F(1,8) if i+j==n-1 else F(1,4)
        for j in range(n,N): A[i][j]=A[j][i]=(2-x)/12
    for i,j in product(range(n,N),repeat=2):
        A[i][j]=F(1,24)+(F(1,48) if i==j else -F(1,48))
    U=compress(A,p,list(range(n))+[n,n])
    O,q,chi,g,psi,B,V=params(A,p)
    O0,q0,chi0,g0,psi0,B0,V0=params(U,p)
    c,h=F(1,1024),F(1,4)
    assert O==O0 and B==B0 and q-q0==F(1,16777216)
    assert chi==chi0==c**4*h**4/(16*n**3)
    assert g==g0==c**3*h*h/(12*n*n)
    assert psi==psi0==chi**2+g**2
    assert V-V0==psi/F(2147483648*16777216)
    H=[[a-b for a,b in zip(row,row0)] for row,row0 in zip(A,U)]
    hessian_test(U,H,p)
    hessian_test(A,H,p)


def main():
    count=0
    for aa in product([F(-1,2),F(0),F(1,2)],repeat=3):
        A=sym(2,aa)
        for hh in product([F(-1),F(0),F(1)],repeat=3):
            H=sym(2,hh); hessian_test(A,H,[F(1,2)]*2); count+=1
    rng=random.Random(9212026)
    for _ in range(250):
        n=rng.randrange(2,7); m=[rng.randrange(1,8) for i in range(n)]
        p=[F(a,sum(m)) for a in m]
        A=sym(n,[F(rng.randrange(-4,5),8) for i in range(n*(n+1)//2)])
        H=sym(n,[F(rng.randrange(-8,9),8) for i in range(n*(n+1)//2)])
        hessian_test(A,H,p); count+=1
    print('Exact signed-kernel Hessian tests:',count)
    for n in range(1,21): witness(n)
    print('Exact convex finite-step witnesses and 40 Hessians: n=1,...,20')
    print('PASS')

if __name__=='__main__': main()
