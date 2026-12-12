#!/usr/bin/env python3
"""Exact scalar certificate for idle inherited singleton extensions, Agent 68.
Dependencies are proved inequalities in idle-exception-agent68.md and cited
A68/A79/A108/A112 manuscripts, not a census of parking histories.
"""
from math import comb, factorial as f, prod

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def layout(E,m):
    if m==0: return 1
    if m==1: return 2
    if m==2: return 2*E+4 if E else 2
    L=E+m
    return min(f(L)//f(E), f(m)*(C(L-1,m-1)+C(L-2,m-2)-C(L-3,m-3)))

def catalogue(t,B,K):
    o=t-K
    S=min(t-1,K+B)
    if S==0: return int(B==0)*f(o)*f(K)
    forest=S*C(S+2*B,B)//(S+2*B)
    A=f(B)*min(forest,prod(min(t-i,S+2*i) for i in range(B)))
    best=0
    # l is the actual largest large-odd multiplicity.
    for l in range(1,min(K,min(t//2,o)+B)+1):
        quota=max(0,l-min(t//2,o))
        orient=sum(C(B,i) for i in range(quota,B+1))
        # Decreasing prefix-majorization: each ordinary group is bounded by
        # min(l,o,floor(t/s)); spend the B exceptional increments only once,
        # as early as possible, and fill K entries up to those capacities.
        left=K; rem=B; weight=1
        for s in range(2,t+3):
            base=min(l,o,t//s)
            extra=min(rem,l-base)
            rem-=extra
            x=min(left,base+extra)
            weight*=f(x); left-=x
            if left==0: break
        if left==0: best=max(best,orient*weight)
    return A*f(o)*best

def check(B,a):
    bad=[]; checks=0
    for e in range(a+2,2*B-a+1,2):
        E=e-1
        for t in range((23+e-a)//2+1,12*(B+a+1)**2):
            h=t+(a-e)//2
            for K in range(max(0,e+1-B),t+1):
                z=t-B+a; o=t-K; m=B+K-E
                checks+=1
                if min(layout(E,m)*f(min(z,o)),catalogue(t,B,K))>f(h):
                    bad.append((e,t,K))
    print("B,a,checks,residual",B,a,checks,bad)
    return checks,bad

if __name__=="__main__":
    assert check(2,1)==(18079,[])
    assert check(3,2)==(92599,[(4,13,8),(4,13,9),(4,14,9),(4,14,10)])
