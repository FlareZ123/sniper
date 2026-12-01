#!/usr/bin/env python3
"""Exact symbolic proof certificate for OEIS A181199 (Agent 24).
Run: python3 a181199_recurrence.py   (requires SymPy)
No sequence fitting. Reconstructs all integral reductions, then proves a rational identity.
"""
import sympy as sp
from functools import lru_cache

n=sp.symbols('n', positive=True, integer=True)
s,t,w=sp.symbols('s t w')
U,V=sp.symbols('U V')
def simp(x): return sp.factor(x)
def poly(cs): return sp.Poly.from_list(cs,n).as_expr()

# Source: https://oeis.org/A181199, Christoph Koutschan, 2023-02-27.
q=poly([137855872,860969696,2047036856,2032587274,-24192441,-1894061166,-1671661480,-524330624,36004789,62751860,13865604,927360])
p3=3*(n+2)**2*(2*n+3)*(2*n+5)**2*(3*n+7)*(3*n+8)*(4*n+9)*(4*n+11)*q*(n+3)**4
p2=-(n+2)**2*(2*n+3)*poly([717088749346816,14962008250398720,139665528127686656,760770273998231808,2616700630350746208,5556799141672247640,5462710847171622988,-6080171043591548610,-31771892184486994333,-54791308745183340309,-46634308960957698567,-1215620047630796049,48833460779191449763,65692918122110754573,47097079083848116511,19628106098287909191,3499276436019940446,-850259283025327524,-685802053101717288,-180089041888657440,-22603977271411200,-1104708217536000])
p1=-15*(2*n+1)*(5*n+6)*(5*n+7)*(5*n+8)*(5*n+9)*poly([9113927409664,166164038596608,1357324488921088,6541981632511232,20586994844739808,44061606220301336,64302800289940820,61042725728660150,30740208891967721,-3351043407516635,-17410620603191989,-12634296322883951,-4487751704725767,-793918042456325,-54713722756179,42448206362469,50327965592874,21777752002716,4014999151560,257403484800])
p0=25*(2*n-1)**2*(2*n+1)*(4*n-1)*(4*n+1)*(5*n+1)*(5*n+2)*(5*n+3)*(5*n+4)*(5*n+6)*(5*n+7)*(5*n+8)*(5*n+9)*poly([137855872,2377384288,18238806776,81945774178,238738633847,471293180347,638861237719,588363536007,354332674386,128320688700,23068181160,1077753600])
P=[p0,p1,p2,p3]

# Equations (7)-(9) in the manuscript.
@lru_cache(None)
def beta(k,a=0):
    return sp.factorial(k)/sp.rf(2*n+a,k+1)

@lru_cache(None)
def u(k):
    if k==0: return U
    return simp(((k-1+2*n)*u(k-1)-beta(k-1))/(k-1+3*n))

@lru_cache(None)
def u2(k):
    return simp(2*u(k)/(k+4*n-1))

@lru_cache(None)
def ell(k):
    if k==0: return sp.Integer(1),sp.Integer(0)
    A,B=ell(k-1)
    return (sp.expand((k-1+n)*t*A/(k-1+2*n)),
            sp.expand((1+(k-1+n)*t*B)/(k-1+2*n)))

def integ_poly(p,func,var=t):
    return sum(c*func(int(k[0])) for k,c in sp.Poly(p,var).terms())

def inner(a,p):
    pol=sp.Poly((1-w)**a*(w-t)**p,w)
    A=B=0
    for (k,),c in pol.terms():
        ak,bk=ell(k)
        A+=c*ak; B+=c*bk
    return sp.expand(A),sp.expand(B)

@lru_cache(None)
def K(a,b,p=0):
    A,B=inner(a,p)
    return simp(integ_poly(t**b*A,u2)+integ_poly(t**b*B,lambda k:u(k)-u(k+1)))

@lru_cache(None)
def L(a,b,p=0):
    A,B=inner(a,p)
    return simp(integ_poly(t**b*A,u)+integ_poly(t**b*B,lambda k:beta(k)))

@lru_cache(None)
def I(a,b):
    if a==b==0: return V
    if a<b: return I(b,a)
    a0=a-1
    A=a0+3*n; B=a0+2*n; C=b+2*n; D=b+3*n
    parent=I(a0,b)
    r1=B*parent-K(a0,b,1)
    r2=C*parent-K(b,a0,1)
    return simp((D*r1-B*r2)/(A*D-B*C))

def weighted(pol,func):
    return simp(sum(c*func(int(k[0]),int(k[1])) for k,c in sp.Poly(pol,s,t).terms()))

def recurrence():
    un=simp((2*beta(0,1)-beta(1,1)-n*(u(2)-u(3)))/(4*n+2))
    p=1-s-t
    vn=simp((n*n*weighted(s*s*t*t*p,I)
             -2*n*weighted(t*t*(2-s)*(1-s)*p,K)
             +weighted((2-s)*(1-s)*(2-t)*(1-t)*p,L))/(4*n+2)**2)
    return un,vn

def normalized_five():
    t1=sp.Integer(1); t2=2*n/(2*n-1)
    t3=4*n*n*U; t4=t3*4*n/(4*n-1); t5=16*n**4*V
    return simp((t1**5-10*t1**3*t2+15*t1*t2*t2+20*t1*t1*t3
                 -20*t2*t3-30*t1*t4+24*t5)/120)

def row(x):
    return sp.Matrix([[simp(sp.diff(x,U)),simp(sp.diff(x,V)),simp(x.subs({U:0,V:0}))]])

def main():
    un,vn=recurrence()
    M=sp.Matrix.vstack(row(un),row(vn),sp.Matrix([[0,0,1]]))
    b=row(normalized_five())
    Q=sp.prod(5*n+j for j in range(1,5))
    P5=3152*n**5+6528*n**4+5193*n**3+1969*n**2+354*n+24
    R6=176576*n**6+405628*n**5+375873*n**4+179491*n**3+46568*n**2+6228*n+336
    common=(3*n+1)*(3*n+2)*(4*n+1)*(4*n+3)*Q
    M_exp=sp.Matrix([
        [-n**2/(3*(3*n+1)*(3*n+2)),0,2*(7*n+2)/(3*(2*n+1)*(3*n+1)*(3*n+2))],
        [-2*n**2*P5/(3*(2*n+1)*common), n**4/(5*Q),2*R6/(15*(2*n+1)**2*common)],
        [0,0,1]])
    b_exp=sp.Matrix([[-2*n**2*(12*n**2-2*n-1)/(3*(2*n-1)*(4*n-1)),
                       16*n**4/sp.Integer(5),(24*n**2+16*n+1)/(120*(2*n-1)**2)]])
    assert (M-M_exp).applyfunc(simp)==sp.zeros(3,3)
    assert (b-b_exp).applyfunc(simp)==sp.zeros(1,3)
    print("Integral reductions reproduce the stated M(n), b(n).")
    rows=[b]; prodM=sp.eye(3)
    for i in range(1,4):
        prodM=(M.subs(n,n+i-1)*prodM).applyfunc(simp)
        ratio=sp.rf(5*n+1,5*i)/sp.rf(n+1,i)**5
        rows.append((ratio*b.subs(n,n+i)*prodM).applyfunc(simp))
    result=sum((P[i]*rows[i] for i in range(4)),sp.zeros(1,3)).applyfunc(simp)
    print("Exact rational identity:",result)
    assert result==sp.zeros(1,3)
    assert simp(sum(P))==0
    assert sum(p.subs(n,1)*v for p,v in zip(P,[1,1,16,985]))==0
    print("All-n source recurrence certified; n=1 also holds.")

if __name__=='__main__': main()
