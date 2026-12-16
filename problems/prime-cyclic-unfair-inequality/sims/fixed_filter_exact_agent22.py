#!/usr/bin/env python3
"""Exact rational certificate for the all-d two-entry filter theorem.
Run: python fixed_filter_exact_agent22.py (requires SymPy, no SMT solver).
Each polynomial sign check uses only exact rational Bernstein coefficients;
all boxes are continuous domains, not samples. See the accompanying proof.
"""
from fractions import Fraction as F
from math import comb, lcm
from itertools import product
import sympy as s

Q = s.Rational


def affine(P, i, a, b):
    out = {}
    for e, c in P.terms():
        d = e[i]
        for k in range(d + 1):
            ee = e[:i] + (k,) + e[i+1:]
            out[ee] = out.get(ee, 0) + c*comb(d,k)*a**(d-k)*(b-a)**k
    return s.Poly.from_dict(out, P.gens, domain=s.QQ)


def strip(P):
    # Removing a common nonnegative monomial preserves the implication.
    if P.is_zero:
        return P
    k = [min(e[i] for e,c in P.terms()) for i in range(len(P.gens))]
    return s.Poly.from_dict({tuple(i-j for i,j in zip(e,k)):c
                             for e,c in P.terms()}, P.gens, domain=s.QQ)


def cone(P, i):
    # Largest coordinate i; replace every other coordinate by it times ratio.
    return s.Poly.from_dict({e[:i]+(sum(e),)+e[i+1:]:c for e,c in P.terms()},
                            P.gens, domain=s.QQ)


def bern(P):
    # Monomial x^j = sum_{k=j}^n C(k,j)/C(n,j) B_{k,n}(x).
    if P.is_zero:
        n = (0,)*len(P.gens)
        return n, {n:0}
    n = tuple(map(int,P.degree_list()))
    x = {tuple(k):F(c) for k,c in P.terms()}
    for i,ni in enumerate(n):
        others = [range(nj+1) if j!=i else [0] for j,nj in enumerate(n)]
        y = {}
        for k in product(*others):
            cc = [x.get(k[:i]+(j,)+k[i+1:],F(0)) for j in range(ni+1)]
            for b in range(ni+1):
                y[k[:i]+(b,)+k[i+1:]] = sum(
                    (cc[j]*F(comb(b,j),comb(ni,j)) for j in range(b+1)),F(0))
        x=y
    mul=lcm(*(c.denominator for c in x.values()))
    return n,{k:int(c*mul) for k,c in x.items()}


def split(n,x,i):
    # de Casteljau at 1/2, common positive factor 2^n_i in each child.
    ni=n[i]; others=[range(nj+1) if j!=i else [0] for j,nj in enumerate(n)]
    a={}; b={}
    for k in product(*others):
        cc=[x[k[:i]+(j,)+k[i+1:]] for j in range(ni+1)]
        for j in range(ni+1):
            a[k[:i]+(j,)+k[i+1:]]=cc[0]<<(ni-j)
            b[k[:i]+(ni-j,)+k[i+1:]]=cc[-1]<<(ni-j)
            cc=[x+y for x,y in zip(cc,cc[1:])]
    return a,b


def certify(name, polys, limits):
    # Each box must certify >=0 for at least one polynomial (disjunction).
    ar=[]
    for P in polys:
        for i,(a,b) in enumerate(limits):
            P=affine(P,i,Q(a),Q(b))
        ar.append(bern(strip(P)))
    stack=[(ar,0)]; count=deep=0
    while stack:
        ar,d=stack.pop(); count+=1; deep=max(deep,d)
        if any(min(a.values())>=0 for n,a in ar):
            continue
        assert d<36 and count<300000, (name,'unclosed box')
        i=d%len(ar[0][0]); aa=[];bb=[]
        for n,a in ar:
            ca,cb=split(n,a,i);aa.append((n,ca));bb.append((n,cb))
        stack.append((bb,d+1));stack.append((aa,d+1))
    print(name, 'PASS', count, 'nodes, depth', deep)
    return count


def parameters(t):
    p=3*t*t
    A=t*(1-t)**2; B=3*t**5+t**4-5*t*t+2*t+1; C=8*t**3-12*t**5
    return p,B*C,B*B+A*C # M=N/D


def cubic(kind):
    gens=s.symbols('t z'); P=lambda x:s.Poly(x,*gens,domain=s.QQ)
    t,z=map(P,gens);p,N,D=parameters(t)
    if kind=='C1':
        f=P(1); U=Q(3,4)+z/2
    elif kind=='C2':
        f=P(1); U=Q(5,4)+z/4
    elif kind=='C2high':
        f=2+p; U=Q(5,4)*f+z*(4-Q(5,4)*f)
    else:
        assert kind=='D'; f=2+p; U=Q(3,2)*f+z*(4-Q(3,2)*f)
    # cubic in w: (1+M)w^3 + ((2+p)u-4-2M)w^2
    # + ((u-2)^2-pu^2+M)w + d; u=U/f.
    # Multiply all coefficients by D*f^3 (add 4(1-p) for D).
    a=(D+N)*f**3; b=((2+p)*U-4*f)*D*f**2-2*N*f**3
    c=(D*((U-2*f)**2-p*U**2)+N*f*f)*f
    if kind=='D':
        a*=4*(1-p); b*=4*(1-p); c*=4*(1-p)
        d=4*(1-p)*U*(D*(U-2*f)**2+N*(U-f)**2)-U*(4*f-(2+p)*U)**2*D
    elif kind=='C1':
        # f=1 here; central quartic phi.
        d=D*2*p*U*(2-U)*(U-Q(3,4))**2
    else:
        d=D*2*p*U*(2*f-U)*(U-f)
    disc=-(b*b*c*c-4*a*c**3-4*b**3*d-27*a*a*d*d+18*a*b*c*d)
    return disc,d


def run():
    nodes=0; hi=Q(7,12); h=Q(1,64); lim2=[(0,hi),(0,1)]
    for kind,lo,top in [('C1',0,hi),('C2',0,Q(1,2)),('C2high',Q(1,2),hi)]:
        disc,d=cubic(kind)
        nodes+=certify(kind+' disc',[disc],[(lo,top),(0,1)])
    # D has a singular corner at t=0,z=1. Reflect z then use two cones.
    P,d=cubic('D'); P=affine(strip(P),1,1,0)
    nodes+=certify('D far t',[P],[(h,Q(12,25)),(0,1)])
    nodes+=certify('D far x',[P],[(0,h),(h,1)])
    for i in [0,1]:
        R=cone(P,i); lim=[(0,1),(0,1)];lim[i]=(0,h)
        nodes+=certify('D corner '+str(i),[R],lim)
    nodes+=certify('D const',[d],[(0,Q(12,25)),(0,1)])
    gens=s.symbols('t x y'); P=lambda a:s.Poly(a,*gens,domain=s.QQ)
    t,x,y=map(P,gens);p,N,D=parameters(t); r=Q(3,4);j=Q(5,4);f=2+p
    lim3=[(0,hi),(0,1),(0,1)]
    # Work in common scale D*f^4; U,V are amplitude numerators.
    H=lambda U:U*(U-f)**2*f
    G=lambda U:D*U*(U-2*f)**2*f+N*H(U)
    I=lambda V,U:D*V*U*((2+p)*U+(1-p)*V-4*f)*f
    phi=lambda U,i:[P(0),D*2*p*U*(2*f-U)*(U-r*f)**2,
                    D*2*p*U*(2*f-U)*(U-f)*f,G(U)][i]
    reg=lambda i,z:[r*z*f,(r+(j-r)*z)*f,j*f+z*(4-j*f),4+z*(4*f-4)][i]
    for i in [1,2]:
        U=reg(i,x);nodes+=certify('B'+str(i),[G(U)-phi(U,i)],lim3)
    def cases(i,k):
        U=reg(k,x);V=reg(i,y);R=r*f
        X=phi(V,i)+G(U)-phi(U,k)+I(V,U)
        Y=G(U)-phi(U,k)+I(V,U)-G(R)-I(V,R)
        alpha=H(U)+(H(V) if i==3 else P(0)); beta=H(U)-H(R)
        return X,Y,beta,alpha*Y-beta*X
    for i,k in [(0,1),(2,2),(3,2)]:
        X,*_=cases(i,k);nodes+=certify(f'E{i}{k}',[X],lim3)
    for i in [2,3]:
        X,Y,beta,cross=cases(i,1)
        nodes+=certify(f'E{i}1a',[X,Y],lim3)
        nodes+=certify(f'E{i}1b',[X,beta,cross],lim3)
    # E02 quadratic in low source v. First its unconstrained discriminant,
    # then clipped endpoint v=r and u in [5/4,(5+3p)/(4+2p)].
    nodes+=certify('E02 determinant bound',[N*(2-p)**2-4*p*p*(1-p)*D],lim3)
    f2=4*f; U=j*f2+x*(2*(5+3*p)-j*f2); V=r*f2
    G2=lambda U:D*U*(U-2*f2)**2*f2+N*U*(U-f2)**2*f2
    I2=lambda V,U:D*V*U*((2+p)*U+(1-p)*V-4*f2)*f2
    phi2=lambda U:D*2*p*U*(2*f2-U)*(U-f2)*f2
    nodes+=certify('E02 clipped endpoint',[G2(U)-phi2(U)+I2(V,U)],lim3)
    # E12 has a single singular origin; cover outside cube, then three cones.
    X=cases(1,2)[0]; h0=Q(1,32)
    for i in range(3):
        lim=list(lim3);lim[i]=(h0,lim[i][1])
        nodes+=certify('E12 outside '+str(i),[X],lim)
    for i in range(3):
        lim=[(0,1)]*3;lim[i]=(0,h0)
        nodes+=certify('E12 cone '+str(i),[cone(X,i)],lim)
    # E11: central square, small t determinant and high t eight signed cones.
    U=x/2-Q(1,4);V=y/2-Q(1,4)
    alpha=lambda U,V:1+U+p*(-6*U*U+4*U*V+U-2*V*V-V+Q(7,8))
    nodes+=certify('E11 small det',[4*N*(1+U)*alpha(U,V)-D*p*p*(8*U*U-Q(7,4))**2],[(0,Q(12,25)),(0,1),(0,1)])
    for sx,sy,i in product([-1,1],[-1,1],[1,2]):
        U=sx*x/4*(y if i==2 else 1);V=sy*y/4*(x if i==1 else 1);Z=U+V
        R=D*(alpha(U,V)*Z*Z+p*Z*U*(8*U*U-Q(7,4)))+N*(1+U)*U*U
        nodes+=certify(f'E11 high {sx} {sy} {i}',[R],[(Q(12,25),hi),(0,1),(0,1)])
    print('ALL EXACT CERTIFICATES PASS:',nodes,'Bernstein tree nodes')


if __name__=='__main__':
    run()
