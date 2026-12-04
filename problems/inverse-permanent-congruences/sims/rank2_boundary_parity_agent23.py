#!/usr/bin/env python3
"""Exact diagnostics for leading-layer identity and tied-boundary criterion."""
from rank2_digit_profile_agent23 import D, J, s, envelope, witness, valuation_balanced
from rank2_near_power_agent23 import per3, v2
from math import factorial
from random import Random

def lucas(n,k):
    return int(0 <= k <= n and k & ~n == 0)

def leading_layer_literal(x,B,E):
    # Reduced two-odd-part case: b=2B+1, residual e=2E.
    b=2*B+1; e=2*E; n=2*x
    return sum(lucas(e,i-b)*lucas(e,n-i-b)
               for i in range(x+1) if s(i)+s(n-i)-(i != x)==D(x))%2

def leading_layer_closed(x,B,E):
    j=J(x); w=(1<<(j+1))-1-x; R=(1<<j)-1-B
    if w==0:
        return lucas(E,R)
    p=J(w)
    low=p-1 if w==1<<p and p>=1 else p
    ans=0
    for ell in range(low,j):
        d=1<<ell; q=2*d-w
        ans^=lucas(E,q)*lucas(E-q,R-d)
    return ans

def effective(h,eps):
    M,xs=envelope(h)
    return M,[x for x in xs if not eps or x%2]

def test():
    # Exact parity of every reduced residual layer with nonnegative B,C,E.
    layerchecks=0
    for x in range(1,111):
        for B in range(x):
            for E in range(x-B):
                assert leading_layer_closed(x,B,E)==leading_layer_literal(x,B,E),(x,B,E)
                layerchecks+=1
    # Borrow invariance for all useful boundaries at small h, plus huge sparse/multiple ties.
    borrowchecks=0
    rng=Random(23017)
    hs=list(range(1,513))
    # Build multiple exact zero-gain boundaries recursively.
    h=0
    for _ in range(3):
        u=h+1;t=2*u+int(v2(u));h+=1<<t
        hs.append(h)
    # The third set-bit position is 2058, still manageable.
    for _ in range(300):
        j=rng.randrange(10,501);u=rng.randrange(1,j//2+1)
        hs.append((1<<j)+u-1)
    for h in hs:
        for t in range(h.bit_length()):
            if h>>t&1==0:continue
            u=(h&((1<<t)-1))+1
            if t<2*u+v2(u):continue
            x=h-u
            for _ in range(30):
                B=rng.randrange(h);E=rng.randrange(h-B)
                lhs=leading_layer_closed(h,B,E)
                rhs=lucas(E,u)*leading_layer_closed(x,B,E-u)
                assert lhs==rhs,(h,x,B,E,lhs,rhs)
                borrowchecks+=1
    # Exhaustive exact profile and leading bit attainment or universal cancellation.
    f=[factorial(i) for i in range(244)];orders=0;profiles=0;witnesses=0
    for h in range(1,121):
        for eps in (0,1):
            n=2*h+eps; M,xs=effective(h,eps); bound=n-M
            best=float('inf')
            for a in range(n//3+1):
                for b in range(a,(n-a)//2+1):
                    c=n-a-b
                    best=min(best,v2(per3(a,b,c,f)))
                    profiles+=1
            assert (best==bound)==(len(xs)%2==1),(h,eps,xs,best,bound)
            if len(xs)%2:
                x=xs[0]; a,b,c=witness(h,x,eps)
                assert valuation_balanced(a,b)==bound
                witnesses+=1
            orders+=1
    print(f'PASS {layerchecks} literal layer parities; {borrowchecks} useful-boundary identities; {orders} orders / {profiles} tripartite profiles; {witnesses} explicit exact witnesses')

if __name__=='__main__':test()
