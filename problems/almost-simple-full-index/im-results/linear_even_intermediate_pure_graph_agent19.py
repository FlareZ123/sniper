#!/usr/bin/env python3
"""Exact arithmetic diagnostics for Agent19's even pure-graph witness theorem.

Not a finite-group conjugacy census; checks affine actions, arithmetic case
reductions, smallest-subfield equivalence, signed partition/norm choices,
and explicit twists. No external dependencies.
"""
from math import gcd,lcm,isqrt
from itertools import product
import random


def prime_factors(n):
    out=[]
    p=2
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=1 if p==2 else 2
    if n>1:out.append(n)
    return out

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]

def v2(n):
    assert n>0
    return (n & -n).bit_length()-1

def odd(n):return n>>v2(n)

def order_mod(x,p):
    assert x%p
    t=p-1
    for z in prime_factors(t):
        while t%z==0 and pow(x,t//z,p)==1:t//=z
    return t

def signed_geom(q,n):return (q**n-1)//(q-1)

def affine_actions(Q,m,c,A,B):
    assert gcd(Q,c)==1
    a=0; z=1%c; out=[]
    for s in range(m):
        out.extend([(z,a),( -z%c,(a+z*B)%c)])
        a=(a+z*A)%c; z=z*Q%c
    assert a==0 and z==1%c
    return out

def affine_check():
    cnt=0; cover=0; minodd=0; cases=[0]*4
    for Q,m,n in product([3,5,7,9,11,13,17,25,27],range(1,11),range(4,49,2)):
        q=Q**m; d=gcd(n,q-1)
        for c in divisors(d):
            Ts=signed_geom(Q,m)
            for A,B in product(range(c),repeat=2):
                if (Ts*A)%c or ((Q-1)*B+2*A)%c:continue
                acts=affine_actions(Q,m,c,A,B)
                K=sum((a-1)%c==0 and b%c==0 for a,b in acts)
                P=[sum((a*x+b-x)%c==0 for a,b in acts) for x in range(c)]
                M=odd(K); E=any(z%2 for z in P)
                assert all(z%M==0 for z in P)
                if E:
                    assert M in P,(Q,m,n,c,A,B,K,P)
                    minodd+=1
                assert min(odd(z) for z in P)==M
                a=(signed_geom(Q,m//2)*A)%c if m%2==0 else None
                u=pow(Q,m//2,c) if m%2==0 else None
                cov=all((2*x-B)%c==0 or (m%2==0 and (((1-u)*x-a)%c==0 or ((1+u)*x-a-u*B)%c==0)) for x in range(c))
                assert cov==not_any_odd(P)
                cnt+=1;cover+=1
                R=d//c; h=v2(q-1); av=v2(n); ispow=n==(1<<av)
                if ispow:
                    D=1
                    if R%2==0 and cov:
                        D=2
                        if m%2==0 and (c==1 or (c==2 and n>=8 and B==0 and (m%4==0 or A==0))):D=4
                else:D=1
                rad=1
                for p in prime_factors(n):rad*=p
                Tn=signed_geom(q,n)
                z1=gcd(M,q-1)>1; z2=gcd(M,Tn)>1
                I=D==1 and R%rad==0 and (not E or z1 and z2)
                II=D==1 and not ispow and av==1 and c==2 and h>=2 and R%(rad//2)==0 and z2 and (not E or z1)
                III=D==2 and ispow and h>=2 and (c==1 or (c==2 and B==0 and n>=8 and h>=3)) and z1 and z2
                assert sum([I,II,III])<=1
                wS=3 if I or II or III else 2
                cases[0 if wS==2 else 1 if I else 2 if II else 3]+=1
                if c==1:
                    # exact full-diagonal predecessor, including the q even cases separately below
                    prior=(not ispow and (q-1)%rad==0) or (ispow and h>=2 and m%2 and gcd(m,q-1)>1 and gcd(m,Tn)>1)
                    assert (wS==3)==bool(prior),(Q,m,n,c,A,B,wS,prior)
    return cnt,cover,minodd,cases

def not_any_odd(a):return not any(z%2 for z in a)

def order_set(Q,M,e):
    return {order_mod(pow(Q,M*(1<<e),p),p) for p in prime_factors(M) if p!=2 and Q%p}

def direct_subfield(Q,M,v,a):
    ps=[p for p in prime_factors(M) if p!=2 and Q%p]
    Kq=order_set(Q,M,v)
    graph=all(1<<j in Kq for j in range(a+1))
    fields=True
    for j in range(1,v+1):
        mods=[(pow(Q,M*(1<<(v-j)),p),p) for p in ps]
        fields &= any(z==1 for z,p in mods) and any(z==p-1 for z,p in mods)
    return graph and fields

def signed_partition(Q,M,v,a):
    K=order_set(Q,M,v)
    if all(1<<j in K for j in range(a+1)):return False
    sign=1 if 1 not in K else -1 # q^b-sign
    b0=1 if sign==1 else 1<<(next(j for j in range(1,a+1) if 1<<j not in K)-1)
    Z=1
    for z in set(p for o in K for p in prime_factors(o) if p!=2):Z*=z
    assert Z*2<M or M==1
    h=(1<<(a-1))//b0;u=1+2*Z*((h-1)//(2*Z));t=h-u
    assert 0<=t<2*Z and b0*(u+t)==1<<(a-1)
    for p in prime_factors(M):
        assert (pow(Q,M*(1<<v)*b0*u,p)-sign)%p
        if t:assert (pow(Q,M*(1<<v)*b0,p)-sign)%p
    return True

def norm_choice(Q,M,v,a):
    count=0
    for j in range(1,v+1):
        exponent=M*(1<<(v-j));n=1<<a
        for sign in [1,-1]:
            ps=prime_factors(M)
            vals=[(sign*pow(Q,exponent,p)%p,p) for p in ps]
            if any(z==1 for z,p in vals):continue
            J=lcm(*(order_mod(z,p) for z,p in vals if z))
            assert J<=M
            b=1+J*((n-1)//J);rest=n-b
            assert 0<=rest<J and b+rest==n
            for z,p in vals:
                assert (pow(z,b,p)-1)%p and (z-1)%p
            count+=1
    return count

def order_check():
    rng=random.Random(20261204); ps=[p for p in range(3,500,2) if prime_factors(p)==[p]]
    ncases=parts=norms=0
    # Include prime products with many possible order values, independent of realizability of c.
    for _ in range(10000):
        Q=rng.choice([3,5,7,11,13,17,19,23,41,97,125,243,257]);M=1
        for p in rng.sample(ps,rng.randint(1,7)): M*=p**rng.randint(1,2)
        v=rng.randint(0,5);a=rng.randint(2,12)
        K=order_set(Q,M,0)
        direct=direct_subfield(Q,M,v,a)
        assert direct==all(1<<j in K for j in range(a+v+1))
        if signed_partition(Q,M,v,a):parts+=1
        norms+=norm_choice(Q,M,v,a)
        ncases+=1
    return ncases,parts,norms

def sample_order_primes(Q,L):
    ret=[]
    for i in range(L+1):
        z=Q-1 if i==0 else Q**(1<<(i-1))+1
        p=next(p for p in prime_factors(z) if p!=2)
        assert order_mod(Q,p)==1<<i
        ret.append(p)
    assert len(set(ret))==len(ret)
    return ret

def examples():
    Q=13
    ps=sample_order_primes(Q,4)
    M=1
    for p in ps:M*=p
    assert direct_subfield(Q,M,1,3)
    assert not direct_subfield(Q,M//ps[1],1,3)
    assert all(1<<i in order_set(Q,M//ps[1],1) for i in range(4))
    assert not direct_subfield(Q,M//ps[0],1,3)
    # Odd-m D=1, graph translation twist.
    assert direct_subfield(Q,3*7*5,0,2)
    for v,a in [(1,3),(2,4),(3,5),(4,6),(5,7)]:
        # Arithmetic twist admissibility/coverage proof, independent of constructing all huge primes.
        M=105; m=(1<<v)*M;c=1<<(v+1);n=1<<a;A=(-6)%c;B=1
        Ts=sum(pow(Q,j,c) for j in range(m))%c
        assert Ts*A%c==0 and ((Q-1)*B+2*A)%c==0
        u=pow(Q,m//2,c);aa=sum(pow(Q,j,c) for j in range(m//2))*A%c
        assert u==1 and aa==c//2
        assert all((2*x-B)%c and ((1-u)*x-aa)%c and ((1+u)*x-aa-u*B)%c for x in range(c))
        assert gcd(n,pow(Q,m,n)-1)//c%2==0
    return ps,M

if __name__=='__main__':
    print('affine actions, coverage, attained odd minima, wS cases:',affine_check())
    print('order sets, signed partitions, norm choices:',order_check())
    print('explicit example primes:',examples()[0])
    print('PASS: arithmetic diagnostics only, no group-class enumeration')
