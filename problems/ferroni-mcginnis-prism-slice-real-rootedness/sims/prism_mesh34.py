#!/usr/bin/env python3
"""Exact small boundary and finite-difference diagnostics for Agent 34.
Only Python standard library. Run: python3 prism_mesh34.py
The infinite theorems use the analytic proof, not sampling.
"""
from fractions import Fraction as Q
from math import comb, factorial
from random import Random


def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return p


def deriv(p):
    return trim(i*p[i] for i in range(1, len(p)))


def rem(a, b):
    a, b = trim(map(Q, a)), trim(map(Q, b))
    assert b
    while len(a) >= len(b):
        q = a[-1]/b[-1]
        j = len(a)-len(b)
        for i, t in enumerate(b):
            a[i+j] -= q*t
        a = trim(a)
    return a


def divexact(a, b):
    a, b = trim(map(Q, a)), trim(map(Q, b))
    ans = [Q(0)]*max(0, (len(a)-len(b)+1))
    while len(a) >= len(b):
        q = a[-1]/b[-1]
        j = len(a)-len(b)
        ans[j] = q
        for i,t in enumerate(b):
            a[i+j] -= q*t
        a = trim(a)
    assert not a
    return trim(ans)


def gcd(a,b):
    a,b=trim(map(Q,a)),trim(map(Q,b))
    while b:
        a,b=b,rem(a,b)
    return [t/a[-1] for t in a] if a else []


def sign(x):
    return (x>0)-(x<0)


def variations(seq):
    seq=[x for x in seq if x]
    return sum(a!=b for a,b in zip(seq,seq[1:]))


def all_negative(p):
    p=trim(p)
    assert p and p[0]>0
    if len(p)==1:
        return True
    p=divexact(p,gcd(p,deriv(p)))
    st=[p,deriv(p)]
    while st[-1]:
        nxt=rem(st[-2],st[-1])
        if not nxt:
            break
        st.append([-x for x in nxt])
    # Exact Sturm count on (-infinity,0). p(0) is nonzero.
    v_inf=variations([sign(s[-1])*(-1)**(len(s)-1) for s in st])
    v_0=variations([sign(s[0]) for s in st])
    return v_inf-v_0==len(p)-1


def partitions(n,lo=1):
    if n==0:
        yield ()
    else:
        for p in range(lo,n+1):
            for tail in partitions(n-p,p):
                yield (p,)+tail


def ehrhart_count(m,k,active,f):
    # Clip each inactive capacity to k, which never changes the slice.
    N=m*k
    coeff=[1]+[0]*N
    for c in active+(k,)*f:
        pref=0
        nxt=[]
        for i in range(N+1):
            pref+=coeff[i]
            if i>m*c:
                pref-=coeff[i-m*c-1]
            nxt.append(pref)
        coeff=nxt
    return coeff[N]


def hstar(k,active,f):
    n=len(active)+f
    L=[ehrhart_count(m,k,active,f) for m in range(n)]
    return trim(sum((-1)**j*comb(n,j)*L[i-j] for j in range(i+1)) for i in range(n))


def mul(a,b):
    if not a or not b:
        return []
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return trim(c)


def rising(d):
    p=[Q(1)]
    for j in range(1,d+1):
        p=mul(p,[Q(j),Q(1)])
    return p


def difference(p,h):
    # D_h p(y)=(p(y)-p(y-h))/h; h=0 is derivative.
    q=[Q(0)]*max(0,len(p)-1)
    for m in range(1,len(p)):
        for j in range(m):
            q[j]+=p[m]*comb(m,j)*(-1)**(m-j+1)*h**(m-j-1)
    return trim(q)


def evalp(p,x):
    ans=Q(0)
    for a in reversed(p):
        ans=ans*x+a
    return ans


def signed_endpoint(k,active,f):
    # Exact endpoint sufficient test of Theorem 1 (not necessary).
    if not active:
        return k>=f-1
    tau=min(Q(1),Q(2,max(active)))
    p=rising(len(active)+f-1)
    for c in active:
        p=difference(p,1-tau*c)
    q=len(p)-1
    x=-tau*k
    return all((-1)**(q-j)*evalp(pj,x)>=0 for j,pj in enumerate(derivatives(p)))


def derivatives(p):
    while p:
        yield p
        p=deriv(p)


def direct_formula(m,k,active,f):
    d=len(active)+f-1
    p=rising(d)
    scale=Q(1,factorial(d))
    for c in active:
        h=1+c*m
        scale*=h
        p=difference(p,h)
    return scale*evalp(p,k*m)


def run():
    boundary=[]
    # For q=f-1=2 or 3 the analytic proof covers C>=8 or K>=4.
    for C in range(8):
        for active in partitions(C):
            for k in range(max(C,1),8):
                if 2*k-C>=8 or any(c>=k for c in active):
                    continue
                for f in (3,4):
                    H=hstar(k,active,f)
                    assert all_negative(H),(C,active,k,f,H)
                    assert len(gcd(H,deriv(H)))==1,(C,active,k,f,H)
                    boundary.append((C,active,k,f,len(H)-1))
    print('small q<=3 boundary:',len(boundary),'profiles;',sum(x[-1] for x in boundary),'total h-star degrees; all roots simple strictly negative or constant')
    print('by (C,f):',sorted({(C,f):sum(x[0]==C and x[3]==f for x in boundary) for C,_,_,f,_ in boundary}.items()))
    rng=Random(341213)
    identity_checks=endpoint_checks=0
    for _ in range(600):
        r=rng.randrange(1,8)
        f=rng.randrange(1,9)
        active=tuple(sorted(rng.randrange(1,8) for _ in range(r)))
        C=sum(active)
        k=max(C,max(active)+1)+rng.randrange(0,35)
        m=rng.randrange(0,5)
        assert direct_formula(m,k,active,f)==ehrhart_count(m,k,active,f)
        identity_checks+=1
        tau=min(Q(1),Q(2,max(active)))
        coarse=k*tau>=f-1+min(C*tau,r)
        if coarse:
            assert signed_endpoint(k,active,f)
        if signed_endpoint(k,active,f):
            # Keep the exact h-star replay bounded, while exercising large caps.
            if len(active)+f<=10 and k<=50:
                assert all_negative(hstar(k,active,f)),(active,f,k)
                endpoint_checks+=1
    print('moving-difference identities:',identity_checks,'exact; endpoint-to-h-star diagnostics:',endpoint_checks,'exact PASS')

if __name__=='__main__':
    run()
