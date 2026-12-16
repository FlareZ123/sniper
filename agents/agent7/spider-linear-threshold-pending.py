#!/usr/bin/env python3
"""Diagnostics for Agent7's linear-cycle threshold. No finite premise in proof."""
from itertools import combinations
from math import gcd
import sympy as sp
z=sp.Symbol('z'); P=1000000007

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%P
    return c

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]=x%P
    for i,x in enumerate(b): c[i]=(c[i]+x)%P
    return c

def rev(a,n):
    assert len(a)<=n+1
    return (a+[0]*(n+1-len(a)))[::-1]

def rank_cols(columns):
    basis={}
    for v in columns:
        v=list(v)
        for i in range(len(v)):
            if not v[i]: continue
            if i in basis:
                x=v[i]; b=basis[i]
                for j in range(i,len(v)): v[j]=(v[j]-x*b[j])%P
            else:
                x=pow(v[i],-1,P); basis[i]=[(a*x)%P for a in v]; break
    return len(basis)

def spectrum(ells):
    t=sum(ells)
    q=sp.Poly(1,z)
    for a in ells:q*=sp.Poly(sum(z**j for j in range(a+1)),z)
    b=sp.div(q-sp.Poly(1,z),sp.Poly(z,z))[0]
    bv=sp.Poly.from_list(list(reversed(b.all_coeffs())),z)
    gg=sp.gcd(b,bv)
    predicted=sp.Poly(1,z)
    mixed=[]
    for d in sp.divisors(t):
        if d==1:continue
        residues=[a%d for a in ells]
        if any(a not in (0,(-2)%d) for a in residues): continue
        h=0 if d==2 else residues.count(d-2)
        order=(1 if d==2 else 2*d//gcd(d-2,2*d))
        if h%order:continue
        predicted*=sp.Poly(sp.cyclotomic_poly(d,z),z)
        if 0<h<len(ells):mixed.append(d)
    assert gg==predicted,(ells,gg,predicted)
    return mixed

def low_rank(ells,m):
    t=sum(ells); q=[1]
    for a in ells:q=mul(q,[1]*(a+1))
    b=q[1:]; bv=b[::-1]
    cols=[]
    for i,a in enumerate(ells):
        q0=[1]
        for j,c in enumerate(ells):
            if j!=i:q0=mul(q0,[1]*(c+1))
        for j in range(1,a+1):
            h=mul(q0,[1]*j); v=mul([1]*j,[1]*(a+1-j))
            w=add(mul(bv,add(mul([1,-2,1],v),[-x for x in h])),mul(mul([0,1,m-2,-m],b),rev(h,t-1)))
            cols.append(w+[0]*(2*t+2-len(w)))
    return rank_cols(cols)

def literal(ells,m):
    t=sum(ells); n=m+1+t; adj=[0]*n
    def edge(i,j):adj[i]|=1<<j;adj[j]|=1<<i
    for i in range(m):edge(i,i+1)
    edge(m,0); arms=[]; v=m+1
    for a in ells:
        arm=list(range(v,v+a)); arms.append(arm); v+=a; edge(0,arm[0])
        for i,j in zip(arm,arm[1:]):edge(i,j)
    weights=[(i*i+3*i+1)%5-2 for i in range(n)]
    f=[0]*(n+1)
    for mask in range(1,1<<n):
        seen=0;front=mask&-mask
        while front:
            a=front&-front;front^=a
            if seen&a:continue
            seen|=a;front|=adj[a.bit_length()-1]&mask&~seen
        if seen==mask:
            f[mask.bit_count()]+=sum(weights[j] for j in range(n) if mask>>j&1)
    S=lambda a:sum(z**i for i in range(a))
    Q=sp.prod(S(a+1) for a in ells)
    R=sum((i+1)*z**i for i in range(m))+z**m
    H=sum(sum(weights[v]*S(j) for j,v in enumerate(arm,1))*sp.prod(S(ells[k]+1) for k in range(len(ells)) if k!=i) for i,arm in enumerate(arms))
    V=sum(weights[v]*S(j)*S(ells[i]+1-j) for i,arm in enumerate(arms) for j,v in enumerate(arm,1))
    U=sum(weights[j]*S(j)*S(m+1-j) for j in range(1,m+1))
    expr=z*(Q*R*sum(weights)+(1-Q)*U+V-R*H)
    assert sp.Poly(expr,z)==sp.Poly(sum(c*z**i for i,c in enumerate(f)),z)
    B=sp.cancel((Q-1)/z); L=-z*B*U+V-R*H
    rv=lambda w,d:sp.expand(z**d*w.subs(z,1/z))
    Bv=rv(B,t-1); Hv=rv(H,t-1)
    K=Bv*L-z*B*rv(sp.expand(L),m+t-1)
    W=Bv*((1-z)**2*V-H)+z*(1+(m-2)*z-m*z*z)*B*Hv
    assert sp.expand((1-z)**2*K-W+rv(sp.expand(W),m+2*t+1))==0

if __name__=='__main__':
    for arms,m in [((1,),4),((1,2),4),((2,3),5),((1,2,3),4),((2,4),5)]:literal(arms,m)
    print('5 literal connected-subset first-moment and reciprocal splitting identities PASS')
    counts=[0,0]; mixed_samples=[]
    for k in range(1,6):
        for arms in combinations(range(1,9),k):
            mixed=spectrum(arms);counts[0]+=1
            if mixed:counts[1]+=1
    candidates=[(4,6,10,16),(2,4,6,10,14),(8,10,18,28,38,48),(1,4,7,10,13,16,19), (4,10,12,16,18,22,28)]
    for arms in candidates:
        mixed=spectrum(arms); counts[0]+=1;counts[1]+=bool(mixed)
        if mixed:
            coprime=all(gcd(a+1,b+1)<=2 for a,b in combinations(arms,2))
            rr=low_rank(arms,2*sum(arms)+2)
            if coprime:assert rr==sum(arms),(arms,mixed,rr)
            mixed_samples.append((arms,mixed,rr,sum(arms),coprime))
    print('exact cyclotomic gcd characterization:',counts[0],'profiles;',counts[1],'mixed')
    print('mixed examples, W ranks at m=2t+2:',mixed_samples)
