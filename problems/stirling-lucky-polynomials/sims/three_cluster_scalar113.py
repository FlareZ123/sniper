#!/usr/bin/env python3
"""Exact scalar part of the pure even-two <=3-cluster theorem.
No external libraries. Non-scalar residuals are passed to three_cluster113.cpp.
"""
from math import factorial, comb
from functools import lru_cache
f=lru_cache(None)(factorial)
C=lru_cache(None)(comb)

def cf(n,k):return C(n,k) if 0<=k<=n else 0

def bal(n,K):
    a,r=divmod(n,K)
    return f(a)**(K-r)*f(a+1)**r

def capprod(L,cap,r):
    if not L:return 1
    if cap<=0:return 0
    r=max(r,(L+cap-1)//cap)
    if r>L:return 0
    if cap==1:return 1
    q,s=divmod(L-r,cap-1)
    return f(cap)**q*f(s+1)

def bounds(t,e,b,K,L):
    h=t-e//2; g=t-e; z=t-b; o=t-L; A=e+K-2; R=(A+1)//2
    if L<max(e-2,A-min(K,b,z)):return 0
    if b+L<=e:return 0 # prior all-exterior/two-mask theorem
    m=b+L-e+1; lt=b+L
    Q=min(C(b+K-1,b),C(z+K-1,z),C(t,b))
    vals=[K**b*f(z), Q*f(min(t,g+2)), Q*f(b)*f(z)//bal(b,K),
          f(t)//f(e)+2*f(t)//f(e-1)+f(t)//f(e-2),
          min(f(lt)//f(e-1),f(m)*(C(lt-1,m-1)+C(lt-2,m-2)-cf(lt-3,m-3)))*min(f(z),f(o))]
    # Sum per nonempty-cluster count, not the same worst rank bound for all suffix vectors.
    rank=0
    for q in range(max(1,A-L),min(K,b)+1):
        c=0
        for u in range(max(0,b-L),min(b,o-1)+1):
            v=b-u
            cap=min(o-u,t//2)+v
            w=cf(min(b,u+L-A+q),u)*f(o)*capprod(L,cap,e-2)//bal(u,q)
            c=max(c,w)
        rank+=C(K,q)*C(b-1,q-1)*c
    vals.append(rank)
    # Joint even/odd per-suffix bound. The last label is the only one
    # whose even endpoint can be n+1; pretend it is initially doubled.
    joint=0
    for b1 in range(b+1):
        for b2 in range(b-b1+1):
            b3=b-b1-b2
            if sum(v>0 for v in (b1,b2,b3))<A-L:continue
            joint+=min(f(min(t,g+1+(b3>0))),f(b)*f(z)//(f(b1)*f(b2)*f(b3)))
    vals.append(joint)
    return min(vals)

def main():
    # For larger t the explicit chain/projection inequalities in the proof apply.
    residual=[]; checked=0
    for e,T in ((4,29),(5,29),(6,20)):
        for t in range(1,T):
            if 2*t-e<=23 or t-e<4:continue
            for b in range(3,t):
                if e>=2*b+1:continue # external spine
                if 3**b*f(t-b)<=f(t-e//2):continue
                for L in range(t+1):
                    checked+=1
                    if bounds(t,e,b,3,L)>f(t-e//2):residual.append((t,e,b,3,L))
    print('scalar cells',checked,'residuals',residual)
    expect=[(t,4,3,3,3) for t in range(14,20)]+[(14,4,3,3,4)]
    assert sorted(residual)==sorted(expect),residual
    print('PASS')
if __name__=='__main__':main()
