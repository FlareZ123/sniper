#!/usr/bin/env python3
"""Exact all-scale classification on any fixed positive unequal gap ray.
Pure integer polynomial arithmetic for certificates and candidate checks;
SymPy only for deriving the universal polynomial and exceptional ground roots.
"""
from fractions import Fraction as F
from math import gcd,lcm,comb,ceil,isqrt
from functools import reduce
import argparse, time
import sympy as sp

m,d,e,t=sp.symbols('m d e t')
x,y,z=m,m+d,m+d+e
S=x+y+z;p=x*y+x*z+y*z
A=(x+y-1)*(x+z-1)*(y+z-1)
P=sp.Poly(sp.expand(18*x*y*z*A-2*(S-2)*x*y*z*((x+z-1)*(y+z-1)+(x+y-1)*(y+z-1)+(x+y-1)*(x+z-1))+(S-2)*(S*S-S-4*p)*A),m,d,e)
TERMS=[(i,j,k,int(c)) for (i,j,k),c in P.terms()]

# Polynomials represented in ascending powers with arbitrary precision ints.
def trim(a):
    while len(a)>1 and a[-1]==0:a.pop()
    return a

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)

def powpoly(a,n):
    out=[1]
    for _ in range(n):out=mul(out,a)
    return out

def scale(a,k):return [k*x for x in a]

def shift(a,T):
    return [sum(c*comb(i,j)*T**(i-j) for i,c in enumerate(a) if i>=j) for j in range(len(a))]

def evalp(a,z):
    v=0
    for c in reversed(a):v=v*z+c
    return v

def evalP(m,d,e):
    x,y,z=m,m+d,m+d+e
    S=x+y+z;p=x*y+x*z+y*z
    a,b,c=x+y-1,x+z-1,y+z-1
    q=x*y*z;A=a*b*c
    return 18*q*A-2*(S-2)*q*(a*b+a*c+b*c)+(S-2)*(S*S-S-4*p)*A

# P(m,t) coefficients in m (ascending); each coefficient is a polynomial in t.
def ray_polys(u,v):
    arr=[[0] for _ in range(6)]
    for i,j,k,c in TERMS:
        val=c*u**j*v**k
        arr[i]=add(arr[i],[0]*(j+k)+[val])
    return arr

def mshift(arr,offset):
    return [reduce(add,(scale(arr[i],comb(i,j)*offset**(i-j)) for i in range(j,6)),[0]) for j in range(6)]

# Given m=N(t)/D(t), returns D(t)^5 P(m,t), a polynomial in t.
def substitution(arr,N,D):
    np=[powpoly(N,i) for i in range(6)]
    dp=[powpoly(D,i) for i in range(6)]
    return reduce(add,(mul(arr[i],mul(np[i],dp[5-i])) for i in range(6)),[0])

def positive_cutoff(polys,minimum):
    # Each input must have positive leading coefficient. A successful shift
    # has all strictly positive coefficients, and certifies every later t.
    for p in polys:assert p[-1]>0,p
    def good(T):return all(all(c>0 for c in shift(p,T)) for p in polys)
    lo=minimum-1;hi=minimum
    while not good(hi):lo=hi;hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if good(mid):hi=mid
        else:lo=mid
    assert good(hi)
    return hi

PRIMES=[2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]

def finite_roots(arr,t0):
    coeffs=[evalp(a,t0) for a in arr]
    # If some prime has no residue root, then no integer root.
    for p in PRIMES:
        c=[x%p for x in coeffs]
        if not any(evalp(c,j)%p==0 for j in range(p)):
            return [],False
    poly=sp.Poly.from_list(list(reversed(coeffs)),gens=m,domain=sp.ZZ)
    roots=sorted(int(r) for r in poly.ground_roots() if r.is_Integer and r>=2)
    assert all(evalp(coeffs,r)==0 for r in roots)
    return roots,True

def classify(u,v):
    assert u>0 and v>0 and u!=v
    D=u*u+u*v+v*v; H=(u-v)*(u+2*v)*(2*u+v)
    alpha=F(-(2*u+v)*(11*u*u+11*u*v-10*v*v),12*D)
    beta=F(-6)+F(441*u*u*v*v*(u+v)**2,16*D**3)
    K=292*u**6+876*u**5*v+723*u**4*v**2-14*u**3*v**3+723*u**2*v**4+876*u*v**5+292*v**6
    rho=F(-H*K,72*D)/F(4*D**4,27)
    direction=1 if rho>0 else -1
    W=ceil(abs(rho))+1; s=direction*W
    M=lcm(F(D,3).denominator,alpha.denominator,beta.denominator)
    N=[int(q*M) for q in [beta,alpha,F(D,3)]]
    arr=ray_polys(u,v)
    q0=substitution(arr,N,[M])
    q1=substitution(arr,[s*M]+N,[0,M])
    # Leading coefficient identities, including the strict sign switch.
    assert len(q0)==8 and F(q0[-1],M**5)==F(-H*K,72*D)
    assert len(q1)==13 and F(q1[-1],M**5)==F(-H*K,72*D)-s*F(4*D**4,27)
    w=mshift(arr,2)
    assert w[5]==[-12]
    signs=w[:5]+[scale(q0,direction),scale(q1,-direction),add(N,[-2*M]),add([s*M]+N,[0,-2*M])]
    cutoff=positive_cutoff(signs,W+1)
    G=gcd(gcd(N[2],N[1]),M)
    rmin=(-direction*N[0])%G or G
    # strict inequality t*r < W*M; r positive and r == -direction*N mod G
    top=(W*M-1)//rmin
    roots=[]; factors=0; candidates=0
    for t0 in range(1,cutoff):
        rr,used=finite_roots(arr,t0);factors+=used
        roots.extend((t0,r) for r in rr)
    # Since 3*N[2] is divisible by M, N(j+3k) mod M is linear in k.
    # Split between direct small-scale checking and enumerating the small
    # admissible distances in each of the three residue classes.
    assert (3*N[2])%M==0
    g=gcd(3*N[1],M); mod=M//g
    inv=pow((3*N[1]//g)%mod,-1,mod) if mod>1 else 0
    split=max(cutoff,isqrt(W*M//g)+1)
    residue_checks=0
    def check(t0,dist):
        nonlocal candidates
        q,r=divmod(evalp(N,t0),M)
        assert r and dist==(M-r if direction>0 else r) and t0*dist<W*M
        cand=q+1 if direction>0 else q
        if cand>=2:
            candidates+=1
            if evalP(cand,u*t0,v*t0)==0:roots.append((t0,cand))
    for t0 in range(cutoff,min(top+1,split)):
        r=evalp(N,t0)%M
        residue_checks+=1
        if not r:continue
        dist=M-r if direction>0 else r
        if t0*dist<W*M:check(t0,dist)
    if split<=top:
        for j in range(3):
            nj=evalp(N,j)
            r0=(-direction*nj)%g or g
            for dist in range(r0,min(M-1,(W*M-1)//split)+1,g):
                residue_checks+=1
                rhs=-direction*dist-nj
                assert rhs%g==0
                k=(rhs//g*inv)%mod if mod>1 else 0
                rem=j+3*k; period=3*mod
                first=rem+((split-rem+period-1)//period)*period
                for t0 in range(first,min(top,(W*M-1)//dist)+1,period):
                    check(t0,dist)

    return dict(u=u,v=v,cutoff=cutoff,top=top,candidates=candidates,residue_checks=residue_checks,exceptional_factorizations=factors,roots=roots)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-ratio',type=int,default=5);ap.add_argument('--min-ratio',type=int,default=1);ap.add_argument('--ray',nargs=2,type=int);ap.add_argument('--json');args=ap.parse_args()
    start=time.monotonic();rs=[]
    rays=[tuple(args.ray)] if args.ray else [(u,v) for u in range(1,args.max_ratio+1) for v in range(1,args.max_ratio+1) if u!=v and gcd(u,v)==1 and max(u,v)>=args.min_ratio]
    for u,v in rays:
        r=classify(u,v);rs.append(r)
        if r['roots']:print('ROOT',r,flush=True)
    if args.json:
        import json
        with open(args.json,'w') as f:json.dump(rs,f,indent=2)
    print('PASS',len(rs),'rays;',sum(r['cutoff']-1 for r in rs),'exceptional strips;',sum(r['exceptional_factorizations'] for r in rs),'exact polynomial factorizations;',sum(max(0,r['top']-r['cutoff']+1) for r in rs),'lattice scales covered;',sum(r['residue_checks'] for r in rs),'residue checks;',sum(r['candidates'] for r in rs),'localized integer candidates; max cutoff',max(r['cutoff'] for r in rs),'max top',max(r['top'] for r in rs),'seconds',round(time.monotonic()-start,2),flush=True)
