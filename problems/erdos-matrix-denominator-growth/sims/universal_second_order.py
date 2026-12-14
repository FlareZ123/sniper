#!/usr/bin/env python3
"""Finite exact modular certificate for the mixed-forest theorem; SymPy >=1.12.
Only bounded polynomial arithmetic, CRT, and small prime-field tests prove the table.
The optional finite integer regression is not used to infer the unbounded theorem.
"""
from math import gcd,lcm
from functools import lru_cache
import sympy as S

x=S.symbols('a')
P=[S.Integer(0),S.Integer(1)]
for j in range(12): P.append(S.expand(x*P[-1]-P[-2]))
Phi=[S.expand(P[i]+P[i+1]) for i in range(len(P)-1)]
TABLE={(1,2):((3,1),(5,2)),(1,3):((3,0),(5,4),(7,2)),
       (2,3):((3,0),(5,3),(7,6)),(3,4):((3,0),(7,0)),
       (2,5):((5,4),(6,5),(11,8)),(4,5):((3,1),(5,4),(11,9))}

def dw(states):
    p=[u[0] for u in states]; h=[u[0]+u[1] for u in states]
    F=sum(u[2] for u in states); b=[u[2]+u[3]-F for u in states]
    d=h[0]*h[1]*h[2]-sum(p[i]*h[(i+1)%3]*h[(i+2)%3] for i in range(3))
    w=[]
    for i in range(3):
        j,k=(i+1)%3,(i+2)%3
        w.append(b[i]*(h[j]*h[k]-p[j]*h[k]-p[k]*h[j])+b[j]*p[j]*h[k]+b[k]*p[k]*h[j])
    return [d]+w

def special(a,j):
    if a==2: return (j,j+1,(j-1)*j//2,j*(j+1)//2)
    assert a==-2
    p=lambda k:k if k%2 else -k
    f=lambda k:(k+1)//2 if k%2 else -k//2
    return (p(j),p(j+1),f(j-1),f(j))

@lru_cache(None)
def cycle(f_expr):
    f=S.Poly(f_expr,x); z=S.Poly(0,x); o=S.Poly(1,x); X=S.Poly(x,x)
    state=(z,o,z,z); out=[]
    for _ in range(32):
        out.append(tuple(v.as_expr() for v in state)); p,q,g,h=state
        state=(q,(X*q-p).rem(f),h,(h+q).rem(f))
        if state==(z,o,z,z): return out
    raise AssertionError('period not certified')

def modcycle(a,p):
    state=(0,1,0,0); out=[]
    for _ in range(64):
        out.append(state); u,v,g,h=state
        state=(v,(a*v-u)%p,h,(h+v)%p)
        if state==(0,1,0,0): return out
    raise AssertionError('modular period not certified')

def covered(m,b,bad):
    # Every integer in n=b mod m must lie in the declared union.
    M=lcm(m,*(k for k,_ in bad))
    return all(any(n%k==r for k,r in bad) for n in range(b,M,m))

checks=0
for (r,s),bad in TABLE.items():
    c=4
    # 2 divides the constant in Q, so test all 2-adic residues at the prime 2.
    for n0 in (0,1):
        cyc=modcycle(n0,2); T=len(cyc); M=lcm(2,T)
        for n in range(n0,M,2):
            v=dw([cyc[j%T] for j in (r,s,2*n-c-r-s)])
            if all(y%2==0 for y in v): assert covered(M,n,bad)
            checks+=1
    D=P[r+s+1]; Y=P[r]*P[s+1]+2*P[r]*P[s]+P[r+1]*P[s]
    H=D+Y-Phi[r]-Phi[s]
    Q=S.Poly(D*D-x*D*Y+Y*Y-H*H,x)
    k,factors=S.factor_list(Q); assert abs(k)==2
    product=S.Poly(k,x)
    for f,e in factors: product*=f**e
    assert product==Q and all(f.LC()==1 for f,_ in factors)
    for f,e in factors:
        if f.degree()==1 and abs(int(f.nth(0)))==2:
            a=-int(f.nth(0)); n0=a+2
            v=dw([special(a,j) for j in (r,s,2*n0-c-r-s)])
            g=abs(gcd(*v)); assert g
            for p in S.factorint(g):
                if p>2: assert covered(int(p),n0%int(p),bad)
            checks+=1; continue
        cyc=cycle(f.as_expr()); T=len(cyc)
        for n in range(T):
            v=[S.Poly(y,x).rem(f) for y in dw([cyc[j%T] for j in (r,s,2*n-c-r-s)])]
            if all(y.is_zero for y in v):
                assert covered(T,n,bad); checks+=1; continue
            # A common evaluation root mod p forces each resultant divisible by p.
            # Nonzero polynomials have nonzero resultant since f is irreducible.
            R=abs(gcd(*(int(S.resultant(f,y)) for y in v if not y.is_zero)))
            assert R
            primes=S.factorint(R)
            assert all(p in (2,3) for p in primes)
            for p in primes:
                if p==2: continue # already covered globally
                for a in range(p):
                    if int(f.eval(a))%p==0 and all(int(y.eval(a))%p==0 for y in v):
                        M=lcm(T,p)
                        for n1 in range(n,M,T):
                            if (n1-2)%p==a: assert covered(M,n1,bad)
            checks+=1
M=lcm(*(k for bad in TABLE.values() for k,_ in bad))
assert M==2310
for n in range(M):
    assert any(all(n%k!=r for k,r in bad) for bad in TABLE.values())
print('PASS:',checks,'exact polynomial/special/prime-field classes;',M,'cover residues')
# Independent of the universal proof: replay integer branch states at n=8..256.
for n in range(8,257):
    a=n-2; state=(0,1,0,0); states=[]
    for j in range(2*n+1):
        states.append(state);p,q,g,h=state;state=(q,a*q-p,h,h+q)
    for (r,s),bad in TABLE.items():
        if any(n%k==b for k,b in bad):continue
        L=2*n-4-r-s;assert L>=1
        v=dw([states[j] for j in (r,s,L)])
        assert gcd(*v)==1 and gcd(v[0],a)==1
print('PASS: all permitted witnesses in orders 8..256')
