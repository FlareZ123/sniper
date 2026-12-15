#!/usr/bin/env python3
"""Exact rational certificate for two-dimensional symmetric-modulus normability.

Certify signs of rational functions on the open unit square by tensor
Bernstein coefficients and exact dyadic subdivision. SymPy 1.14.0.
"""
from fractions import Fraction as Q
from math import comb, gcd, lcm
import sympy as sp
import argparse

def derive(p,q):
    p=sp.Rational(p);q=sp.Rational(q);r=q/p
    u,v=sp.symbols('u v');f=sp.factor
    a,b=int(p.p),int(p.q);m,n=int(r.p),int(r.q)
    if n==1:
        ratio=u**b;rho=u**a;c=v
        L=[f(((1+z*c)+(1-z*c)*rho)/2) for z in [1,-1]]
        w=[f(x**m/sum(z**m for z in L)) for x in L]
        square_c=True
    else:
        k=n//gcd(a,n);ex=a*k//n
        ratio=u**(b*k);rho=u**(a*k)
        c=f((1-v**n)*(1+rho)/((1+v**n)*(1-rho)))
        L=[f(((1+z*c)+(1-z*c)*rho)/2) for z in [1,-1]]
        assert f(L[1]/L[0]-v**n)==0
        w=[1/(1+v**m),v**m/(1+v**m)]
        square_c=False
    s=f((1-ratio)/(1+ratio));sig=1+s;tau=1-s
    # Partial derivatives in s,c BEFORE rationalization, divided by
    # sigma^p at the evaluation point, not derivatives in u,v.
    Ls=[f(p*((1+z*c)/sig-(1-z*c)*rho/tau)/2) for z in [1,-1]]
    Lc=[f(z*(1-rho)/2) for z in [1,-1]]
    Lss=[f(p*(p-1)*((1+z*c)/sig**2+(1-z*c)*rho/tau**2)/2) for z in [1,-1]]
    Lsc=[f(z*p*(1/sig+rho/tau)/2) for z in [1,-1]]
    def avg(a):return sum(x*y for x,y in zip(w,a))
    S=f(avg([a/b for a,b in zip(Ls,L)])/p)
    C=f(avg([a/b for a,b in zip(Lc,L)])/p)
    H=f(avg([a/b+(r-1)*(z/b)**2 for a,b,z in zip(Lss,L,Ls)])/p+(1-q)*S*S)
    I=f(avg([a/b+(r-1)*z*v/b**2 for a,b,z,v in zip(Lsc,L,Ls,Lc)])/p+(1-q)*S*C)
    K=f(avg([(r-1)*(z/b)**2 for b,z in zip(L,Lc)])/p+(1-q)*C*C)
    D=1-c*c;A=f(1-s*S-c*C);B=f(C/s);P=f(S-c*B)
    T=f((1-2*s*S)/(1-s*s));U=f(1-S*S/T)
    E0=f(A+B*s/c-D*B*B/U)
    E1=f(A+D*(K-I*I/H))
    J0=f(P/s+D/s**2*(K-(I-B)**2/H))
    J1=f(P/s+B/(s*c)-D*B*B/U)
    X=f(-B/c+D/s*(K-I*(I-B)/H)+D*B*B*(s-S/T)/U)
    G=f(E0*J1+E1*J0-X*X)
    vals={'A':A,'P/s':f(P/s),'E0':E0,'E1':E1,'J0':J0,'J1':J1,'G':G}
    if not square_c:
        wvar=sp.Symbol('w')
        if ex==1:
            vals={name:z.subs(u,v*wvar) for name,z in vals.items()}
            return vals,v,wvar,False
        vals={name:f(z.subs(v,u**ex+(1-u**ex)*wvar)) for name,z in vals.items()}
        return vals,u,wvar,False
    return vals,u,v,True

def bern(poly,x,y,square_y):
    poly=sp.Poly(poly,x,y,domain=sp.QQ)
    if poly.is_zero:return [[Q(0)]]
    a={}
    for (i,j),z in poly.terms():
        if square_y:
            assert j%2==0
            j//=2
        a[i,j]=Q(int(z.p),int(z.q))
    n=max(i for i,j in a);m=max(j for i,j in a)
    # Positive common denominator scaling preserves all signs.
    scale=lcm(*(z.denominator for z in a.values()))
    a={ij:int(z*scale) for ij,z in a.items()}
    tmp=[[sum(a.get((i,j),0)*comb(n-i,k-i) for i in range(k+1))
          for j in range(m+1)] for k in range(n+1)]
    return [[Q(sum(tmp[k][j]*comb(m-j,l-j) for j in range(l+1)),
               comb(n,k)*comb(m,l)) for l in range(m+1)] for k in range(n+1)]

def split1(a):
    left=[a[0]];right=[a[-1]]
    while len(a)>1:
        a=[(x+y)/2 for x,y in zip(a,a[1:])]
        left.append(a[0]);right.append(a[-1])
    return left,right[::-1]

def split(b,axis):
    if axis==0:
        left,right=zip(*(split1(list(a)) for a in zip(*b)))
        return list(map(list,zip(*left))),list(map(list,zip(*right)))
    left,right=zip(*(split1(a) for a in b))
    return list(left),list(right)

def certify(b,strict,depth=16):
    assert all(isinstance(z,Q) for row in b for z in row)
    todo=[(b,'')];leaves=[]
    while todo:
        a,path=todo.pop()
        if all(z>=0 for row in a for z in row) and (not strict or any(z>0 for row in a for z in row)):
            leaves.append(path or 'root');continue
        assert len(path)<depth,('subdivision limit',path)
        l,r=split(a,len(path)%2)
        todo.extend([(l,path+'0'),(r,path+'1')])
    return sorted(leaves)

def verify(p,q):
    vals,x,y,square_y=derive(p,q)
    for name,z in vals.items():
        num,den=sp.fraction(z)
        at=den.subs({x:sp.Rational(1,2),y:sp.Rational(1,2)})
        assert at!=0
        if at<0:num,den=-num,-den
        Bn=bern(num,x,y,square_y);Bd=bern(den,x,y,square_y)
        lc=certify(Bn,False);dc=certify(Bd,True)
        assert dc==['root'], "strict denominator certificate must cover the entire open square"
        print(f'p={p} q={q} {name}: num degree {len(Bn)-1},{len(Bn[0])-1} leaves={lc}; den degree {len(Bd)-1},{len(Bd[0])-1} leaves={dc}',flush=True)
    print('EXACT_NORM_PASS',p,q,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('p',nargs='?',default='3/2')
    parser.add_argument('q',nargs='?',default='3')
    args=parser.parse_args();verify(args.p,args.q)
