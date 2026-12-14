#!/usr/bin/env python3
"""Exact scalar and hyperplane diagnostics for the odd-prime growth-rate gap.
No external libraries. Tests are diagnostics, not the analytic proof.
"""
from itertools import combinations_with_replacement
from math import prod
import random


def vp(n, p):
    assert n != 0
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def budget_check(p, X, Y, weights):
    c = p - 1
    assert p >= 3 and X > 0 and X*c > abs(Y) and X+Y > 0
    assert X % p and Y % p
    bs = sorted(weights)
    U, V = X, Y
    C = 1 + len(bs)
    while p**(C-len(bs)) < X+abs(Y):
        C += 1
    M = C
    fast = []
    for i, b in enumerate(bs):
        s = U+V
        assert s > 0
        v = vp(s, p)
        assert v <= M and s <= p**M
        if v <= 1 or b > v-1:
            for k in bs[i:]:
                U *= 1+c*p**k
                V *= 1-p**k
            assert vp(U+V, p) == v
            break
        fast.append(5*b > 4*M)
        U1, V1 = U*(1+c*p**b), V*(1-p**b)
        v1 = vp(U1+V1, p)
        if b < v-1:
            assert v1 == b+1
        if v1 > v:
            assert b == v-1
            t, t1 = s//p**v, (U1+V1)//p**v1
            assert U == (p**b-1)*t + p**(v1-v)*t1
        if i >= 6:
            assert not all(fast[-3:]), (p,X,Y,bs,i,fast)
        M += b
        U,V = U1,V1
    else:
        v = vp(U+V,p)
    a = max(0,len(fast)-4)//3
    assert 5**a * v <= 64*C*36**a
    assert v == vp(X*prod(1+c*p**b for b in bs)+Y*prod(1-p**b for b in bs),p)
    return v


def direct_hyperplane(p, bs, h, k):
    dp=[1]+[0]*(p-1)
    for b,a,e in zip(bs,h,k):
        row=[0]*p
        for t in range(p):
            for z in range(p):
                f = int(t==0)+p**(b+1)*int(t!=0 and z==0)
                row[(a*t+e*z)%p]+=f
        dp=[sum(dp[(r-s)%p]*row[s] for s in range(p)) for r in range(p)]
    return dp[0]


def main():
    rng=random.Random(10720261214)
    scalar=0; fourier=0; aligned=0; maxv=0
    for p in (3,5,7,11):
        c=p-1
        for z in range(1,4):
            X=1+c*p**z
            for j in range(z+2):
                Y=(-1)**j*c**(z+2-j)
                for m in range(6):
                    for bs in combinations_with_replacement(range(1,7),m):
                        maxv=max(maxv,budget_check(p,X,Y,bs)); scalar+=1
        for _ in range(2500):
            z=rng.randint(1,8)
            cuts=sorted(rng.sample(range(1,z),rng.randrange(z)))
            parts=[b-a for a,b in zip([0]+cuts,cuts+[z])]
            X=prod(1+c*p**b for b in parts)
            j=rng.randrange(z+len(parts)+1)
            Y=(-1)**j*c**(1+z+len(parts)-j)
            if rng.randrange(2):
                bs=[rng.randrange(1,45) for _ in range(rng.randrange(1,30))]
            else:
                bs=[]; U,V=X,Y
                for _ in range(rng.randrange(1,30)):
                    v=vp(U+V,p)
                    b=max(1,v-1)
                    if (bs and b<bs[-1]) or b>250: break
                    bs.append(b)
                    U*=1+c*p**b;V*=1-p**b
            maxv=max(maxv,budget_check(p,X,Y,bs));scalar+=1
        for _ in range(250):
            d=rng.randrange(1,9)
            bs=[rng.randrange(5) for _ in range(d)]
            h=[rng.randrange(p) for _ in range(d)]
            k=[rng.randrange(p) for _ in range(d)]
            if not any(k): k[0]=1
            A=[1+c*p**b for b in bs]
            B=[int(e==0)+p**b*(c if a==0 else -1) for b,a,e in zip(bs,h,k)]
            expected=p**(d-1)*(prod(A)+c*prod(B))
            assert expected==direct_hyperplane(p,bs,h,k)
            fourier+=1
            P=[i for i in range(d) if k[i]]
            R=[i for i in range(d) if h[i] and not k[i]]
            if any(bs[i]==0 for i in R): continue
            z=sum(bs[i]==0 for i in P)
            if z!=sum(bs[i] for i in P): continue
            assert z>0
            X=prod(A[i] for i in P if bs[i]);Y=c*prod(c if h[i]==0 else -1 for i in P)
            S=X*prod(A[i] for i in R)+Y*prod(1-p**bs[i] for i in R)
            common=prod(A[i] for i in range(d) if i not in P and i not in R)
            assert prod(A)+c*prod(B)==p**z*common*S
            budget_check(p,X,Y,[bs[i] for i in R]); aligned+=1
    print(f'{scalar} exact scalar cases; {fourier} literal hyperplane counts; {aligned} aligned factorizations; max observed valuation {maxv}; PASS')

if __name__=='__main__': main()
