#!/usr/bin/env python3
"""Exact certificates for s=h*p, h=1,2,3, prime p; no t cutoff.
Run with SymPy 1.14. For s<=50 and d=3 s<=10**6 use A17.
All polynomial calculations and prime-factor checks are exact.
"""
import itertools, math
from collections import defaultdict
from functools import lru_cache
import sympy as S
from moore_prime_sizes55 import strip, full_remainders, exceptional_certificate
T=S.symbols('T')

@lru_cache(None)
def isprime(p):
    return p>=2 and all(p%q for q in range(2,math.isqrt(p)+1))

@lru_cache(None)
def factors(g):
    f={int(p):int(e) for p,e in S.factorint(g).items()}
    assert math.prod(p**e for p,e in f.items())==g
    assert all(p>50 and isprime(p) for p in f)
    return tuple(f)

def unit(d,r):
    n=d-1; q=(16-(2*d+3)*r)/4
    return abs(int(S.together(sum((-1)**i*S.binomial(n-i,i)*q**((n-2*i)//2) for i in range(n//2+1))).p))

def cross(d,r):
    u,v=S.Integer(1),1-r; t0=((2*d-1)*r-2*(d-1))/(2*d)
    for i in range(2,d): u,v=v,-r*v-t0*u
    return abs(int(v.p))

def near(d,r):
    L=2*d-1; P=r*(2*d*T+2*(d-1))-4*L*T
    u0,v0=S.Integer(0),S.Integer(1); u1,v1=S.Integer(L),S.Integer(L)
    for i in range(2,d):
        u2=S.expand(L*(v1-r*u1)-T*L*L*u0); v2=S.expand(-P*u1-T*L*L*v0)
        u0,v0,u1,v1=u1,v1,u2,v2
    a=S.Poly(u1,T).clear_denoms()[1]; b=S.Poly(v1,T).clear_denoms()[1]
    if S.gcd(a,b).degree()>0:
        assert (d,r)==(4,3)
        return None
    u,v,g=S.gcdex(a,b); assert (u*a+v*b).as_expr()==1
    return math.lcm(*(int(x.q) for x in u.all_coeffs()+v.all_coeffs()))

def exceptional(h,d,m):
    p,t=S.symbols('p t')
    u,v=full_remainders(h*p,d,m*p-1,t)
    g=(h*p-1)**(d//2)*((2*d+1)*t-(2*d-1))**(d//2)
    u,v=S.cancel(u/g),S.cancel(v/g)
    assert S.denom(u)==S.denom(v)==1
    R=S.Poly(S.resultant(u,v,t),p); assert not R.is_zero
    c=abs(int(R.terms()[-1][1])); assert strip(c)==1
    return c

def candidates(h):
    out=defaultdict(set); bad=set()
    for d in range(4,14):
        U={}; N={}; C={}
        for m in range(1,4*h+1):
            r=S.Rational(m,h)
            if m<4*h:
                x=unit(d,r); assert x; U[m]=strip(x)
                n=near(d,r)
                if n is not None: N[m]=strip(n)
                else: assert (d,r)==(4,3)
            x=cross(d,r)
            if x: C[m]=strip(x)
            else: bad.add((h,d,m))
        q=max(1,((d+1)//2-h+2)//2)
        qunit=max(q,(d-1)//2)
        for vals,qq in [(U,qunit),(N,q)]:
            for ms in itertools.combinations(vals,qq):
                g=math.gcd(*(vals[m] for m in ms))
                if g>1: out[d].update(factors(g))
        for m,x in C.items():
            for ms in itertools.combinations(N,q-1):
                g=math.gcd(x,*(N[n] for n in ms))
                if g>1: out[d].update(factors(g))
    assert bad==({(2,4,3)} if h==2 else {(3,6,5)} if h==3 else set())
    return out

def exact(h,p,d):
    s=h*p; a=s-1; ell=T+1; k=s*ell; B=s*T
    L=a*((2*d+1)*ell-4*d); M=2*d*T*a*a+2*s*ell**2*(d+1)-4*s*ell-8*d*s*T
    LP=S.Poly(L,T); KP=S.Poly(k*L*L,T); BP=S.Poly(B*L*L,T)
    for j in sorted({m*p-e for m in range(1,4*h+1) for e in range(2) if 0<m*p-e<4*s}):
        PP=S.Poly(j*M-4*B*L,T)
        u0,v0,u1,v1=S.Poly(0,T),S.Poly(1,T),LP,a*LP
        for i in range(2,d+1):
            b=KP if i==2 else BP
            u2=LP*(v1-j*u1)-b*u0; v2=-PP*u1-b*v0
            u0,v0,u1,v1=u1,v1,u2,v2
        g=S.gcd(u1,v1); assert not g.is_zero,(h,p,d,j)
        for root in S.polys.polytools.ground_roots(g):
            assert not (root.is_Integer and root>=s),(h,p,d,j,root)

def P_d(s,d,t,y):
    a=s-1; B=s*t; k=s*(t+1); u,v=S.Integer(1),y+a
    for i in range(2,d+1): u,v=v,S.expand(y*v-(k if i==2 else B)*u)
    return v

def integral_certificates():
    p,t,y,z,d,s=S.symbols('p t y z d s')
    a=s-1; L=a*((2*d+1)*(t+1)-4*d)
    M=2*d*t*a*a+2*s*(t+1)**2*(d+1)-4*s*(t+1)-8*d*s*t
    assert S.expand(M-L*(s+t)-(t-s)*(2*d*(t-s)+s*t+s+t+1))==0
    T=S.symbols('T')
    forms={}
    for h,m in [(2,1),(3,1),(3,2)]:
        s0=h*p; a0=s0-1; j=m*p; j2=a0-j; B=s0*p*T; k=s0*(p*T+1)
        A=-(k+2*B)-j*j2; D=-2*a0*B
        F=S.expand((D-j*A)*(j2*A-D)-k*B*(j2-j)**2)
        f=S.cancel(F/p**3); assert S.denom(f)==1
        forms[h,m]=f
    assert S.Poly(forms[2,1],p).eval(0)==1
    f1=-9*p*(p*p+p-1)*T*T+3*(12*p**3-3*p*p-2*p+1)*T-4*(p+1)**2*(2*p-1)
    f2=-9*p*(p*p-4*p-1)*T*T+3*(12*p**3+3*p*p-2*p-1)*T-2*(p-1)*(2*p+1)**2
    assert S.expand(forms[3,1]-f1)==S.expand(forms[3,2]-f2)==0
    x,w=S.symbols('x w')
    for f,Tmin in [(f1,4),(f2,6)]:
        g=S.Poly(-f.subs({p:17+x,T:Tmin+w}),x,w)
        assert all(c>0 for c in g.coeffs())
    assert f1.subs({p:0,T:3})==13
    assert [f2.subs({p:0,T:i}) for i in (3,4,5)]==[-7,-10,-13]
    q0,q1=S.Integer(1),z+3; Q={1:q1}
    for n in range(2,6): q0,q1=q1,S.expand(z*q1-3*T*q0); Q[n]=q1
    assert S.diff(Q[4],z).subs(z,-1)==5
    assert Q[5].subs(z,-1)==2-15*T
    q=S.div(Q[5],z+1,z)[0]
    assert S.expand(q-q.subs(z,-1-z)+(3*T-5)*(2*z+1))==0
    P=S.Poly(S.expand(2**6*P_d(69,6,t,(w-23)/2)),w)
    E=sum(c*z**(i//2) for (i,),c in P.terms() if i%2==0)
    O=sum(c*z**((i-1)//2) for (i,),c in P.terms() if i%2)
    R=S.Poly(S.resultant(E,O,z),t); assert not R.is_zero
    assert not any(r.is_Integer and r>=69 for r in S.polys.polytools.ground_roots(R))

if __name__=='__main__':
    integral_certificates(); exceptional_certificate()
    assert exceptional(2,4,3)==108400535470080
    assert exceptional(3,6,5)==137041567976156482531723491359138119680000
    for h in (1,2,3):
        C=candidates(h); total=sum(map(len,C.values()))
        assert total=={1:0,2:13,3:112}[h]
        print('h',h,'large-prime candidates',total,flush=True)
        for d in range(4,14): C[d].update(p for p in range(2,51) if h*p>50 and isprime(p))
        for d,ps in sorted(C.items()):
            for p in sorted(ps): exact(h,p,d)
        assert sum(map(len,C.values()))=={1:0,2:73,3:202}[h]
        print('PASS h',h,'full gcd checks',sum(map(len,C.values())),flush=True)
    print('PASS: all prime, twice-prime and three-times-prime line sizes')
