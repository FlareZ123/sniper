#!/usr/bin/env python3
"""Finite diagnostics only for the general residual and cutoff lemmas."""
from random import Random
from long_arm_periodic_agent46 import add, sub, mul, shift, rev, S, R, arm_profiles, core_profiles, trim

MOD = 1000000007

def modrem(a, b):
    a = trim([x%MOD for x in a]); b = trim([x%MOD for x in b])
    inv = pow(b[-1], MOD-2, MOD)
    while len(a) >= len(b):
        j = len(a)-len(b)
        x = a[-1]*inv%MOD
        for i,v in enumerate(b):
            a[i+j] = (a[i+j]-x*v)%MOD
        a = trim(a)
    return a

def gcd_degree(a, b):
    while b:
        a, b = b, modrem(a,b)
    return len(a)-1

def productA(lens):
    q = [1]
    for a in lens:
        q = mul(q,S(a+1))
    return q

def diagnostics():
    rnd = Random(461207)
    for i in range(1000):
        m = rnd.randrange(4,31)
        lens = [rnd.randrange(1,21) for _ in range(rnd.randrange(0,6))]
        u = sum(lens); d = m+u; q = productA(lens)
        r = R(m); rq = mul(r,q)
        P = sub(rq,[1]); Pv = rev(P,d)
        assert gcd_degree(P,Pv) == 0, (m,lens)
        P = sub(mul([1,-1],rq),[1])[1:]
        D = sub(mul(P,rev(P,d)),shift([1],d))
        M = sum(rq); K = sum(j*x for j,x in enumerate(rq))
        assert sum(D) == 0 and sum(j*x for j,x in enumerate(D)) == 0
        assert sum(j*(j-1)*x for j,x in enumerate(D)) == -2*(M*M-M-2*K)<0
    print('1000 exact modular reciprocal gcd / double-root checks PASS')
    for i in range(1000):
        m = rnd.randrange(4,16)
        lens = [rnd.randrange(1,15) for _ in range(rnd.randrange(1,5))]
        u = sum(lens); d = m+u
        L = rnd.randrange(1,3*d)
        arms = [[rnd.choice((-1,0,1)) for _ in range(a)] for a in lens]
        q0 = productA(lens); v1 = []; W1 = []
        for j, a in enumerate(arms):
            V = arm_profiles(a)[1]
            v1 = add(v1,V)
            W1 = add(W1,mul(V,productA(lens[:j]+lens[j+1:])))
        Vl = arm_profiles([rnd.choice((-1,0,1)) for _ in range(L)])[1]
        r = R(m); P = sub(mul(r,q0),[1]); P1 = mul([1,-1],P)
        D0 = sub(mul([1,-1],v1),mul(r,W1)); D1 = mul(r,W1)
        # Exact identity with a residual for arbitrary (not kernel) data.
        residual = sub(mul(P1,Vl),add(D0,shift(D1,L+1)))
        P1v = rev(P1,d+1)
        low = sub(mul(P1v,D0),mul(P1,rev(D1,d-1)))
        high = sub(mul(P1v,D1),mul(P1,rev(D0,d-1)))
        assert add(low,shift(high,L+1)) == sub(mul(P1,rev(residual,d+L)),mul(P1v,residual))
        # General spread identity from the literal weighted profiles.
        arms.append([rnd.choice((-1,0,1)) for _ in range(L)])
        lens.append(L); k=len(lens); s=sum(lens)
        _,H,V=core_profiles(arms)
        lhs=sub(H,shift(rev(H,s-1),1))
        for _ in range(k-2): lhs=mul(lhs,[1,-1])
        rhs=[]
        for j,a in enumerate(arms):
            term=arm_profiles(a)[1]
            for i,l in enumerate(lens):
                if i!=j: term=mul(term,[1]+[0]*l+[-1])
            rhs=add(rhs,term)
        assert lhs==rhs
    print('1000 reciprocal elimination and spread identities PASS')

if __name__ == '__main__':
    diagnostics()
