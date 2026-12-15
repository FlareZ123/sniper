"""Exact cleared determinant and root-count diagnostics for the coupled four-row family.
All polynomial/sign assertions use rational arithmetic. The infinite phase theorem is analytic.
Requires sympy==1.14.0.
"""
import sympy as sp
from fractions import Fraction as Q
from itertools import permutations
from math import prod, factorial, comb

u=sp.Symbol('u')

def rising(x,n): return prod(x+j for j in range(n))
def falling(x,n): return prod(x-j for j in range(n))
def det4(M):
    return sum((-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))*prod(M[i][p[i]] for i in range(4)) for p in permutations(range(4)))

def cleared(d,m):
    """P=det(normalized matrix)*positive row multipliers; positive roots identical."""
    assert m>=2*d+3
    x=sp.Poly(u+m,u,domain=sp.QQ)
    U=x-m
    X=falling(U,d); Z=falling(U,2*d)
    Yd=rising(U+1,d); WoverY=rising(U+d+1,d); Wd=Yd*WoverY
    mid=rising(m+1,d+1); bot=rising(m-d,d+1)
    hi=rising(m+1,2*d+3); lo=rising(m-2*d-2,2*d+3)
    p=X*(x+1).mul_ground(sp.Rational(1,mid))
    pc=p*(x+2).mul_ground(sp.Rational(1,m+d+2))
    z=Z*rising(x+1,3).mul_ground(sp.Rational(1,hi))
    r1=x*Yd; r2=(x-1)*r1; r3=rising(x-2,3)*Wd
    a=(x+1).mul_ground(sp.Rational(1,m+1))
    M=[[sp.Poly(1,u,domain=sp.QQ),p,pc,z],
       [sp.Poly(bot,u,domain=sp.QQ),r1,r1*a,r1*pc],
       [sp.Poly(bot*(m-d-1),u,domain=sp.QQ),m*(x-1)*Yd,r2,r2*p],
       [sp.Poly(lo,u,domain=sp.QQ),bot*(m-d-1)*(x-2)*WoverY,bot*(x-2)*(x-1)*WoverY,r3]]
    P=det4(M)
    assert P.degree()<=4*d+6
    return P, r1*r2*r3

def original_det(d,m,v):
    v=Q(v); t=-m-v; shifts=(2*d,d,d,0)
    M=[[Q(prod(t+k for k in range(i-j,m+shifts[i]-shifts[j])),factorial(m+shifts[i]-shifts[j]-i+j)) for j in range(4)] for i in range(4)]
    return det4(M),M[0][0]

def expansion_checks():
    a,k,e=sp.symbols('a k e', positive=True); w=k+a
    S=(1+e/w)*(1+a*e/w)**2/(1-e/w)**2 + a*e*(k/w-2*(k-1-e)/(w-e))
    F=(1+e/w)*(1+2*e/w)*(1+3*e/w)
    assert S.subs(e,0)==1 and F.subs(e,0)==1
    assert sp.simplify(sp.diff(S,e).subs(e,0)-(3+4*a-a*k)/w)==0
    assert sp.simplify(sp.diff(F,e).subs(e,0)-6/w)==0
    # B2(b)/2 = (b*b-b+1/6)/2 in the first log-Gamma correction.
    B=lambda b:(sp.Rational(b)**2-b+sp.Rational(1,6))/2
    c=3*B(1)/a+B(0)/(2-a)-2*B(1)/(1+a)+3*B(1)/k-2*B(0)/(k-1)-B(4)/(k+2)
    expected=1/(4*a)+1/(12*(2-a))-1/(6*(1+a))+1/(4*k)-1/(6*(k-1))-sp.Rational(73,12)/(k+2)
    assert sp.simplify(c-expected)==0
    print('Exact symbolic first-order envelope coefficient: PASS')

def positive_root_profile(P):
    # Strip u=0 (known non-extra root). Multiplicity is preserved elsewhere.
    U=sp.Poly(u,u,domain=sp.QQ)
    while P.eval(0)==0: P=P.exquo(U)
    # Exact rational real-root isolation; float is only for printed endpoints.
    intervals=P.intervals(eps=sp.Rational(1,100000))
    return [(iv,n) for iv,n in intervals if iv[0]>0 or iv[1]>0]

def derivative_gate(P,R,d,m,v):
    """Exact N/(m+u) log-derivative lower bound, multiplied by positive factors.
    Omega=central^4 P/R and central'/central=sum_{h=1}^m 1/(u+h).
    """
    v=sp.Rational(v); P0=P.eval(v); R0=R.eval(v)
    return P.diff().eval(v)+P0*(4*sum(sp.Rational(1,v+h) for h in range(1,m+1))-R.diff().eval(v)/R0-sp.Rational(4*m,m+v))

def finite_checks():
    n=0
    for d,m in [(d,k*d+3) for d in range(1,6) for k in (2,3,7)]:
        P,R=cleared(d,m)
        for v in (Q(1,3),Q(1),Q(7,4),Q(d,2),Q(2*d+3)):
            literal,center=original_det(d,m,v)
            assert Q(P.eval(sp.Rational(v)))*center**4==literal*Q(R.eval(sp.Rational(v)))
            n+=1
    print('Independent literal determinant comparisons:',n)
    for d,m in [(8,80),(12,120),(16,160),(20,200),(24,240),(16,320),(20,400),(24,480)]:
        P,R=cleared(d,m)
        roots=positive_root_profile(P)
        print('d,m',d,m,'positive roots',[(float(a),float(b),n) for (a,b),n in roots],flush=True)

def exact_gap_certificate():
    d,m,v=9,145,Q(21,20)
    P,R=cleared(d,m)
    assert P.eval(0)==0
    F=P.exquo(sp.Poly(u,u,domain=sp.QQ)); n=F.degree()
    assert n==41
    # On a <= u <= b, substitute u=a+(b-a)*z/(1+z), z>=0.
    # Positive transformed coefficients give strict positivity, including endpoints.
    nchecked=0
    for j in range(8):
        a,b=sp.Rational(j,4),sp.Rational(j+1,4)
        c=list(reversed(F.shift(a).all_coeffs()))
        h=b-a
        coeffs=[sum(c[i]*h**i*comb(n-i,l-i) for i in range(l+1)) for l in range(n+1)]
        assert all(x>0 for x in coeffs)
        nchecked+=len(coeffs)
    tail=F.shift(2).all_coeffs()
    assert all(x>0 for x in tail)
    nchecked+=len(tail)
    assert P.eval(sp.Rational(v))>0
    gate=derivative_gate(P,R,d,m,v)/P.eval(sp.Rational(v))
    assert -sp.Rational(211,1000)<gate<-sp.Rational(21,100)
    print(f'Exact root-free/derivative-gap certificate: {nchecked} positive coefficients; -211/1000 < log-derivative defect < -21/100')

if __name__=='__main__':
    expansion_checks();finite_checks();exact_gap_certificate()
