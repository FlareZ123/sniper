#!/usr/bin/env python3
"""Exact h=4 prime-cofactor certificate. Imports earlier h<=3 replay.
Prime factorizations verified via recursive Lucas/Pocklington witnesses.
"""
import itertools,math
from functools import lru_cache
from collections import defaultdict
import sympy as S
from moore_small_cofactor55 import unit,cross,near,exact,P_d,isprime
from moore_prime_sizes55 import strip,full_remainders,exceptional_certificate
T,z=S.symbols('T z')
@lru_cache(None)
def prime_cert(n):
    if n<=100000:return isprime(n)
    f={int(p):int(e) for p,e in S.factorint(n-1).items()}
    assert math.prod(p**e for p,e in f.items())==n-1
    assert all(prime_cert(p) for p in f)
    for q in f:
        for a in range(2,n):
            if pow(a,n-1,n)==1 and math.gcd(pow(a,(n-1)//q,n)-1,n)==1:break
        else:return False
    return True
@lru_cache(None)
def factors(n):
    f={int(p):int(e) for p,e in S.factorint(n).items()}
    assert math.prod(p**e for p,e in f.items())==n
    assert all(prime_cert(p) for p in f)
    return tuple(f)

def candidates():
    C=defaultdict(set);bad=set()
    for d in range(4,14):
        U={};N={};X={}
        for m in range(1,17):
            r=S.Rational(m,4)
            if m<16:
                u=unit(d,r);assert u;U[m]=strip(u)
                n=near(d,r)
                if n is not None:N[m]=strip(n)
                else:assert (d,r)==(4,3)
            x=cross(d,r)
            if x:X[m]=strip(x)
            else:bad.add((d,m))
        q=max(1,((d+1)//2-2)//2)
        for V,k in [(U,max(q,(d-1)//2)),(N,q)]:
            for ms in itertools.combinations(V,k):C[d].update(factors(math.gcd(*(V[m] for m in ms))))
        for m,x in X.items():
            for ms in itertools.combinations(N,q-1):C[d].update(factors(math.gcd(x,*(N[m] for m in ms))))
    assert bad=={(4,6),(8,7)}
    assert sum(map(len,C.values()))==297
    p,t=S.symbols('p t')
    u,v=full_remainders(4*p,8,7*p-1,t)
    g=(4*p-1)**4*(17*t-15)**4
    u,v=S.cancel(u/g),S.cancel(v/g);assert S.denom(u)==S.denom(v)==1
    R=S.Poly(S.resultant(u,v,t),p);assert not R.is_zero
    c=abs(int(R.terms()[-1][1]));assert strip(c)==419*6829
    C[8].update(factors(strip(c)));assert sum(map(len,C.values()))==299
    return C

def modconst(fs):
    ps=[S.Poly(f,T).clear_denoms()[1] for f in fs if S.expand(f)!=0]
    g=ps[0];co=[S.Poly(1,T)]
    for b in ps[1:]:
        u,v,k=S.gcdex(g,b);co=[u*x for x in co]+[v];g=k
    assert g.degree()==0
    assert sum((a*b for a,b in zip(ps,co)),S.Poly(0,T))==g
    if g.LC()!=1:co=[x/g.LC() for x in co]
    return math.lcm(*(int(c.q) for a in co for c in a.all_coeffs()))

def Q(n):
    u,v=S.Integer(1),z+4
    for i in range(2,n+1):u,v=v,S.expand(z*v-4*T*u)
    return v

def integral():
    p,x,y=S.symbols('p x y')
    for m in (1,2,3):
        a=4*p-1;j=m*p;j2=a-j;B=4*p*p*T;k=4*p*(p*T+1)
        A=-(k+2*B)-j*j2;D=-2*a*B
        f=S.cancel(((D-j*A)*(j2*A-D)-k*B*(j2-j)**2)/p**3)
        assert S.denom(f)==1
        sign=-1 if m==2 else 1
        assert all(c>0 for c in S.Poly(sign*f.subs({p:13+x,T:4+y}),x,y).coeffs())
    cs={}
    for d in range(5,9):
        f=Q(d-1);g=(d+1)//2
        for ms in itertools.product(range(1,5),repeat=g):
            if sum(ms)!=4:continue
            if d%2:m,c,*pairs=ms;fac=(z+m)*(z+c)
            else:m,*pairs=ms;fac=z+m
            q,r=S.div(f,fac,z);fs=S.Poly(r,z).all_coeffs()
            if len(set(pairs))==1:
                fs+=S.Poly(S.expand(q-q.subs(z,-pairs[0]-z)),z).all_coeffs()
            else:
                assert len(pairs)==2
                a,b=pairs;v,w=S.symbols('v w')
                P=S.Poly((z*z+a*z+v)*(z*z+b*z+w)-q,z)
                sol=S.solve([P.coeff_monomial(z*z),P.coeff_monomial(z)],(v,w))
                fs += [S.expand(P.coeff_monomial(1).subs(sol))]
            cs[d,ms]=modconst(fs)
    expected={(5,(1,1,2)):66,(5,(1,2,1)):101,(5,(2,1,1)):101,
              (6,(1,1,2)):1264,(6,(1,2,1)):1264,(6,(2,1,1)):13,
              (7,(1,1,1,1)):98,(8,(1,1,1,1)):591}
    assert cs==expected,cs
    t,w=S.symbols('t w')
    for p,d in [(101,5),(79,6),(13,6),(197,8)]:
        P=S.Poly(S.expand(2**d*P_d(4*p,d,t,(w-p)/2)),w)
        E=sum(c*z**(i//2) for (i,),c in P.terms() if i%2==0)
        O=sum(c*z**((i-1)//2) for (i,),c in P.terms() if i%2)
        R=S.Poly(S.resultant(E,O,z),t);assert not R.is_zero
        assert not any(r.is_Integer and r>=4*p for r in S.polys.polytools.ground_roots(R))

if __name__=='__main__':
    exceptional_certificate();integral()
    C=candidates()
    for d in range(4,14):C[d].update(p for p in range(13,51) if isprime(p))
    assert sum(map(len,C.values()))==399
    for d,ps in sorted(C.items()):
        for p in sorted(ps):exact(4,p,d)
    print('PASS: h=4, 299 large-prime and 399 total quadratic cases; all integral cases')
