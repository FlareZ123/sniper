#!/usr/bin/env python3
"""Exact recurrence and algebraic critical identities, no floating point checks."""
from collections import Counter
from itertools import product
import sympy as S

def avoid(w):
    return not any(w[k]<w[i]<w[j] for i in range(len(w)) for j in range(i+1,len(w)) for k in range(j+1,len(w)))

def asc(w):
    return sum(a<b for a,b in zip(w,w[1:]))

def tables(N):
    F=[[Counter() for n in range(N+1)] for m in range(N+2)]
    for m in range(N+2): F[m][0][0]=1
    for n in range(1,N+1):
        for m in range(1,N+2):
            v=F[m][n]=F[m-1][n]+F[m][n-1]
            for j in range(1,m):
                for r in range(1,n):
                    for i,c in (F[j][r]-F[j-1][r]).items():
                        for k,d in F[m-j+1][n-1-r].items():
                            v[i+k+1]+=c*d
    return F

def record_counts(N):
    F=tables(N)
    g=[Counter({0:1}) for n in range(N+1)]
    for n in range(1,N+1):
        for h,c in list(g[n].items()):
            for k in range(h+1):
                for l in range(1,N-n+1):
                    for j,d in F[k+2][l-1].items():
                        g[n+l][h+j-k]+=c*d
    return [sum(c.values()) for c in g]

def brute(N):
    w=[(0,)];out=[1,1]
    for n in range(2,N+1):
        w=[a+(x,) for a in w for x in range(asc(a)+2) if not any(x<a[i]<a[j] for j in range(len(a)) for i in range(j))]
        out.append(len(w))
    return out

def algebra():
    t,x,s,z,v=S.symbols('t x s z v');a=1-t
    A=t/a**2+t*t*z/a**3;B=s/a+t*t*z/a**2+t*z*s/a**2;C=t*z*s/a
    U=s*t/a+s*s*v;F=(1+U)/(1-s)
    assert S.cancel(U-t*(F-1)-t*z*U*(F-1-s/a)/s - s*s*a/(1-s)*(v-A-B*v-C*v*v))==0
    assert S.cancel(t*(F-1-s/a)/s**2-t*(1/a+v)/(1-s))==0
    D=S.factor(((1-B)**2-4*A*C).subs({s:1/x,z:x}))
    q=t**4*x**3+(-t**4+2*t**3-2*t**2)*x**2+(-2*t**3+7*t**2-6*t+1)*x-a*a
    assert S.cancel(D-(x-1)*q/(x*x*a**4))==0
    p=t**3+5*t**2-8*t+1
    xi=(39-26*t-5*t*t)/7
    assert S.rem(q.subs(x,xi),p,t)==0
    assert S.rem(S.diff(q,x).subs(x,xi),p,t)==0
    def mod(e):
        n,d=S.fraction(S.cancel(e));return S.rem(n*S.invert(d,p,t),p,t)
    A0,B0,C0=[e.subs({s:1/xi,z:xi}) for e in [A,B,C]]
    V=(1-B0)/(2*C0);W=t*(1/a+V)/(1-1/xi)
    assert mod(V-(t*t+8*t+9)/7)==0
    assert mod(W-(t*t+8*t+2)/7)==0
    assert p.subs(t,S.Rational(137,1000))>0 and p.subs(t,S.Rational(138,1000))<0
    print('Exact grammar and critical identities PASS')

if __name__=='__main__':
    algebra()
    F=tables(5)
    for m in range(1,5):
        for n in range(6):
            assert F[m][n]==Counter(asc(w) for w in product(range(m),repeat=n) if avoid(w)),(m,n,F[m][n])
    b=brute(9);r=record_counts(28)
    assert b==r[:len(b)],(b,r)
    oeis=[1,1,2,5,14,42,133,442,1535,5546,20754,80113,317875,1292648,5374073,22794182,98462847,432498659,1929221610,8728815103,40017844229,185727603829,871897549029,4137132922197,19828476952117,95934298966615,468291607852143,2305162065138433]
    assert r[:len(oeis)]==oeis,(r,oeis)
    print('Literal words through alphabet 4 length 5, literal ascent sequences through n=9, OEIS A202061 n=0..27 PASS')
    print(r)
