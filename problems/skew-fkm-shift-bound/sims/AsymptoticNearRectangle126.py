#!/usr/bin/env python3
"""Exact certificates for the dense four-row asymptotic cap theorem.
Standard library only. Proves the universal order-six formal determinant
identity, positive-axis Sturm decisions d=2..7, and rational bases of
the uniform obstruction. Analytic bridges are in the manuscript.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import permutations
from math import comb, prod

PERMS = list(permutations(range(4)))


def sign(p):
    return (-1)**sum(p[i] > p[j] for i in range(4) for j in range(i+1,4))


class Poly:
    """Sparse polynomial over Q in two independent variables d,w."""
    def __init__(self, value=0):
        if isinstance(value, Poly):
            self.p = value.p
        elif isinstance(value, dict):
            self.p = {ij: F(v) for ij,v in value.items() if v}
        else:
            self.p = {(0,0): F(value)} if value else {}

    def __add__(self, other):
        a = dict(self.p)
        for ij,v in Poly(other).p.items():
            a[ij] = a.get(ij,0)+v
        return Poly(a)

    __radd__=__add__

    def __neg__(self):
        return Poly({ij:-v for ij,v in self.p.items()})

    def __sub__(self,other):
        return self + (-Poly(other))

    def __rsub__(self,other):
        return Poly(other) + (-self)

    def __mul__(self,other):
        a=defaultdict(F)
        for (i,j),v in self.p.items():
            for (k,l),w in Poly(other).p.items():
                a[i+k,j+l]+=v*w
        return Poly(a)

    __rmul__=__mul__

    def __truediv__(self,scalar):
        return self*F(1,scalar)

    def __pow__(self,n):
        assert n>=0
        a=Poly(1);b=self
        while n:
            if n&1:a=a*b
            n//=2
            if n:b=b*b
        return a

    def __eq__(self,other):
        return self.p==Poly(other).p


def power_sums(k,nmax):
    """S_n(k)=sum_{h=0}^{k-1} h^n as a polynomial (signed if k<0).
    Derived from telescoping (h+1)^(n+1)-h^(n+1), not interpolation.
    """
    k=Poly(k);a=[k]
    for n in range(1,nmax+1):
        a.append((k**(n+1)-sum(comb(n+1,j)*a[j] for j in range(n)))/(n+1))
    return a


def bulk_identity():
    """Universal formal determinant in z=1/(m*w), truncated at z^6."""
    d=Poly({(1,0):1});w=Poly({(0,1):1});s=w-1
    q=[2*d,d,d,Poly(0)]
    log={}
    for i in range(4):
        for j in range(4):
            D=q[i]-q[j];ell=i-j;c=D-ell
            sd=power_sums(D,6);sl=power_sums(ell,6);sc=power_sums(c,6)
            log[i,j]=[Poly(0)]+[F((-1)**(n+1),n)*(s**n*sd[n]-(s*w)**n*sl[n]-w**n*(sc[n]+c**n)) for n in range(1,7)]
    a=[Poly(0) for _ in range(7)]
    for p in PERMS:
        L=[Poly(0)]+[sum(log[i,p[i]][n] for i in range(4)) for n in range(1,7)]
        b=[Poly(1)]
        for k in range(1,7):
            b.append(sum(n*L[n]*b[k-n] for n in range(1,k+1))/k)
        for k in range(7):
            a[k]=a[k]+sign(p)*b[k]
    J=2*d**3*(d*d-1)+(15*d**4+6*d**3+3*d*d)*w+(40*d**3+8*d)*w**2+(60*d*d-12*d)*w**3+48*d*w**4+12*w**5
    assert all(v==0 for v in a[:6])
    assert a[6]==w*w*J*J/12
    print('BULK: orders 0..5 vanish; order 6 = w^2 J_d(w)^2/12,',len(a[6].p),'nonzero rational monomials',flush=True)


def trim(a):
    while a and not a[-1]:a.pop()
    return a


def add(*ps):
    a=[0]*max(map(len,ps),default=0)
    for p in ps:
        for i,v in enumerate(p):a[i]+=v
    return trim(a)


def scale(p,c):return trim([v*c for v in p])


def mul(p,q):
    if not p or not q:return []
    a=[0]*(len(p)+len(q)-1)
    for i,v in enumerate(p):
        for j,w in enumerate(q):a[i+j]+=v*w
    return trim(a)


def product(*ps):
    a=[1]
    for p in ps:a=mul(a,p)
    return a


def rising(k,l):return product(*([j,1] for j in range(k,l+1)))


def falling(k):return product(*([-j,1] for j in range(k)))


def boundary_Q(d):
    """Q=V*T, exactly; all apparent poles at u=0 cancel termwise."""
    P=rising(1,d);R=rising(d+1,2*d);X=falling(d);Z=falling(2*d)
    X2=mul(X,X)
    assert X[0]==Z[0]==X2[0]==0
    return add(product(P,P,R),scale(product(X,P,R),-2),scale(mul(Z,P),-1),mul(Z,R),mul(X2,P),
               scale(add(scale(product(X[1:],P,R),-2),scale(mul(X2[1:],R),4),scale(mul(Z[1:],R),-1),scale(mul(X2[1:],P),-1)),d*d))


def remainder(p,q):
    p=list(map(F,p));q=list(map(F,q));assert q
    while len(p)>=len(q):
        c=p[-1]/q[-1];delta=len(p)-len(q)
        for i,v in enumerate(q):p[i+delta]-=c*v
        trim(p)
    return p


def evalpoly(p,x):
    y=0
    for a in reversed(p):y=y*x+a
    return y


def signs(vs):return [1 if v>0 else -1 for v in vs if v]


def variation(s):return sum(a!=b for a,b in zip(s,s[1:]))


def sturm(p):
    a=[list(map(F,p)),[F(i)*v for i,v in enumerate(p) if i]]
    while a[-1]:
        r=scale(remainder(a[-2],a[-1]),-1)
        if not r:break
        # Positive rescaling preserves a Sturm chain's signs.
        r=scale(r,1/abs(r[-1]))
        a.append(r)
    return a


def roots_above(p,x):
    chain=sturm(p)
    lo=signs(evalpoly(a,x) for a in chain if a)
    hi=signs(a[-1] for a in chain if a)
    return variation(lo)-variation(hi),lo,hi


def small_boundaries():
    for d in range(2,8):
        p=boundary_Q(d)
        assert len(p)-1==3*d-5
        assert 12*p[-1]==(2*d**3*(d*d-1))**2
        assert p[0]>0
        n,a,b=roots_above(p,0)
        assert n==0
        print('STURM:',d,'degree',len(p)-1,'variations',variation(a),variation(b),flush=True)


def obstruction_constants():
    u=F(6,5);d=8
    X=prod(u-j for j in range(d));Y=1/prod(u+j for j in range(1,d+1));Z=prod(u-j for j in range(2*d))
    lam=d*d/u
    assert abs(X*Y)<F(1,5000)
    assert (lam-1)*Z*Y*Y>2
    assert (1+F(3,512))**2<F(21,20)
    assert 1+F(3,512)<F(101,100)
    assert F(101,100)*(1+F(21,20)*lam)/5000<F(1,50)
    assert 1-F(2,8)-F(7,64)==F(41,64)
    assert 1-F(9,128)-u/512>F(37,40)
    assert 2*F(41,64)*F(37,40)**2>F(51,50)**2
    assert lam/8>1
    assert 13**13>8**16  # g(1/7)>0
    print('UNIFORM OBSTRUCTION: all exact rational base inequalities PASS',flush=True)


def rising_rational(x,k):
    if k>=0:return prod((x+i for i in range(k)), start=F(1))
    return F(1)/prod(x-i for i in range(1,-k+1))


def finite_schur(m,d,u):
    """Independent exact product expression for the finite Schur sign."""
    q=[2*d,d,d,0]
    M=[]
    for i in range(4):
        row=[]
        for j in range(4):
            D=q[i]-q[j];s=j-i
            row.append(rising_rational(u-D+1,D)*rising_rational(m+u+1,s)/rising_rational(F(m+1),D+s))
        M.append(row)
    det=sum(sign(p)*prod(M[i][p[i]] for i in range(4)) for p in PERMS)
    a=M[1][2];b=M[2][1];p=M[0][1];q=M[1][0];z=M[0][3];w=M[3][0]
    c=M[0][2]/p;e=M[2][0]/q
    delta=1-a*b
    D=1+(c-a)*(e-b)/delta
    U=2*c-a-b*(c-a)**2/delta
    L=2*e-b-a*(e-b)**2/delta
    T=(1-p*q*D)**2-(z-p*p*U)*(w-q*q*L)
    assert delta==u/((m+1)*(m+u))>0
    assert det==delta*T
    return T


def literal_diagnostics():
    for d in (8,9,16,30):
        assert finite_schur(8*d*d,d,F(6,5))<0
    # Compare exact bivariate boundary limit with independently derived Q.
    from NearRectangle126 import symbolic
    for d in range(2,9):
        a,D=symbolic(d)
        K=max(i-j for i,j in a)
        assert K==3*d+10
        p=[0]*(max(j for i,j in a if i-j==K)+1)
        for (i,j),v in a.items():
            if i-j==K:p[j]+=v
        assert trim(p)==boundary_Q(d)
    print('BOUNDARY: direct 24-term symbolic numerator agrees for d=2..8',flush=True)


def main():
    bulk_identity()
    small_boundaries()
    obstruction_constants()
    literal_diagnostics()
    print('PASS: all exact asymptotic-cap certificates',flush=True)

if __name__=='__main__':main()
