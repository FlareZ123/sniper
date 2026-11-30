#!/usr/bin/env python3
"""Verify maximum-alphabet-five good-tail obstruction, using integer arithmetic only.

Mathematical lemmas: ../im-results/quinary-good-tail-agent30.md
No random search, graph enumeration or external dependencies.
"""
import itertools
from functools import lru_cache
from math import isqrt

@lru_cache(None)
def power(p, x):
    r = p
    while r < x:
        r *= p
    return r

@lru_cache(None)
def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))

def alph(x):
    return [i+2 for i,n in enumerate(x) for _ in range(n)]

def quotient(a, D):
    m, A = len(a), a[-1]
    return any(prime(ell) and all(
        (ell-m+i+1)*ell*v <= 1+2**(ell-m+i-1)*D
        for i,v in enumerate(a,1))
        for ell in range(max(A,m), D//2+1))

def systematic(a, D):
    A, Q = a[-1], D+1
    for q,p in [(2,2),(3,3),(4,2),(5,5)]:
        if not a[-2] <= q <= A:
            continue
        b = a[:-1].count(2)
        for z in range(b//2+1 if q >= 4 else 1):
            groups = sorted([2]*(b-2*z)+[4]*z+[v for v in a[:-1] if v != 2])
            g = len(groups)
            B = power(p,max(q,g))
            while B <= Q:
                if all(B*v <= 1+2**(B-g+i-1)*D
                       for i,v in enumerate(groups,1)):
                    return True
                B *= p
    return False

def syndrome(a,D):
    m,A,Q = len(a),a[-1],D+1
    P = power(2,A)
    for p in (2,3,5):
        M = power(p,max(A,2*P))
        while M <= 2*D:
            L = (M-1)//(p-1)
            E = power(p,max(m,M))
            if (sum(v%p==0 for v in a) >= L and E <= 2*D
                and (E <= Q or sum(v>M//p for v in a) <= E//M)):
                return True
            M *= p
    return False

CERT = {
(0,3,1,3):(13,[8,6,4,2,0,1,7]),
(0,3,2,2):(11,[10,9,4,3,2,0,7]),
(1,2,0,4):(17,[3,9,11,14,15,16,1]),
(1,3,0,3):(13,[4,1,10,2,0,9,11]),
(1,2,1,3):(13,[9,8,2,7,5,10,0]),
(1,3,1,2):(11,[0,1,3,2,8,7,4]),
(1,1,2,3):(17,[10,9,8,4,12,0,7]),
(1,2,2,2):(11,[6,2,3,5,7,0,8]),
(1,3,2,2):(13,[8,4,2,1,0,10,9,5]),
(2,3,0,3):(13,[1,6,10,7,5,11,0,9]),
(2,2,1,3):(13,[2,4,7,1,5,0,11,9]),
(2,3,1,2):(11,[4,6,9,3,10,1,0,7]),
(3,1,0,4):(17,[6,3,0,11,15,16,1,14]),
(3,2,0,3):(13,[1,4,10,3,11,2,8,0]),
(3,3,0,2):(11,[3,2,9,10,1,4,7,0]),
(3,3,0,3):(13,[9,3,5,11,6,12,8,4,0]),
(3,1,1,3):(13,[1,6,10,7,5,11,0,9]),
(3,2,1,2):(11,[6,3,9,5,2,7,8,0]),
(3,3,1,2):(11,[10,4,3,7,2,5,9,8,0]),
(4,2,0,3):(13,[12,1,6,9,3,11,2,8,0]),
(4,3,0,2):(11,[7,2,1,9,8,5,3,10,0]),
(4,3,0,3):(13,[9,3,12,2,10,4,1,5,0,7]),
(5,0,0,4):(17,[1,11,8,13,16,2,5,12,7]),
(5,1,0,3):(13,[7,1,0,3,12,6,11,4,2]),
(5,1,0,4):(17,[14,12,10,0,1,13,16,8,9,7]),
(5,2,0,2):(11,[2,7,6,10,3,1,5,9,0]),
(5,2,0,3):(13,[5,10,4,2,12,3,6,7,1,0]),
(5,3,0,2):(11,[4,2,3,10,5,7,1,6,9,0]),
(5,3,0,3):(13,[5,8,3,11,1,10,9,7,6,12,0]),
(6,0,0,3):(13,[4,10,12,3,5,0,6,1,7]),
(6,0,0,4):(17,[9,0,14,16,4,15,6,11,1,12]),
(6,1,0,3):(13,[7,2,8,4,11,6,3,1,0,10]),
(6,2,0,2):(11,[6,1,5,8,9,7,4,2,0,3]),
(6,2,0,3):(13,[12,10,9,8,3,6,1,4,7,2,0]),
(6,3,0,2):(13,[6,4,2,12,10,1,11,3,9,8,0]),
}

def moment_certificate(a,D,ell,u):
    m,A = len(a),a[-1]
    assert prime(ell) and max(A+1,m) <= ell <= D
    assert len(u)==m and len(set(u))==m and all(0<=v<ell for v in u)
    assert all((ell-m+i+1)*ell*v <= 1+2**(ell-m+i)*D
               for i,v in enumerate(a,1))
    count=0
    for k,target in [(2,A),(3,2*A)]:
        for idx in itertools.combinations(range(m),k):
            for ds in itertools.product(*(range(1,a[i]) for i in idx)):
                if sum(ds)==target:
                    assert sum(u[i]*d for i,d in zip(idx,ds))%ell != 0
                    count+=1
    return count

def main():
    residual=[]
    for b in range(15):
        for d in range(15-b):
            for c in range(13):
                for e in range(1,18):
                    x=(b,c,d,e)
                    m=sum(x)
                    if m<5: continue
                    a=alph(x)
                    if len(set(a))==1: continue
                    D=sum(v-1 for v in a)
                    if D>=4*max(5,m+4): continue
                    if syndrome(a,D) or systematic(a,D) or quotient(a,D): continue
                    residual.append(x)
    assert len(residual)==168
    next_res=[]
    for x in residual:
        b,c,d,e=x; m=sum(x); D=sum(i*v for i,v in enumerate(x,1)); Q=D+1
        if b+3*min(d,5)>=15 and power(2,max(16,m))<=Q:
            continue
        next_res.append(x)
    assert len(next_res)==150
    assert max(map(sum,next_res))==16
    assert max(sum(i*v for i,v in enumerate(x,1)) for x in next_res)==23
    final=[]
    for x in next_res:
        b,c,d,e=x; m=sum(x); D=sum(i*v for i,v in enumerate(x,1)); Q=D+1
        cover=d>=3 or (d>=2 and b>=2) or (d>=1 and b>=4) or b>=7
        if Q>=16 and cover:
            assert power(2,max(8,m))<=Q and 25<=2*D
            assert 8*min(Q,25)>125
            continue
        if c>=4 and (m<=9 or d+e<=3) and Q>=14:
            E=power(3,max(m,9))
            assert E<=2*D and (E<=Q or d+e<=E//9)
            assert 25<=2*D and 9*min(Q,25)>125
            continue
        final.append(x)
    assert set(final)==set(CERT) and len(final)==len(CERT)==35
    checks=sum(moment_certificate(alph(x),sum(i*v for i,v in enumerate(x,1)),*CERT[x])
               for x in final)
    assert checks==1718
    print("A=5 finite region: 168 -> 150 -> 35; all certified.")
    print("Verified",checks,"nonzero congruences, plus exact palette inequalities.")

if __name__=="__main__":
    main()
