#!/usr/bin/env python3
"""Exact c=1 positive-depth slice of the nonsquare reciprocal screen."""
from math import isqrt

def candidate(m,t):
    T=min((m-2)//2,(m+t-1)//3)
    if T<t+1:return None
    k=T-t; B=isqrt(2 << (2*k)); v=(B & -B).bit_length()-1
    r,b=T-v,B>>v
    if r<t+1:return None
    return T,k,v,r,b

def stable_parameters(m,t):
    data=candidate(m,t)
    if data is None:return None
    T,k,v,r,b=data; s=m+t-3*T; L=s+2*v
    assert 1<=s<=3 and L>=1
    z,H=1<<(r-t),1<<r; q,i=m-r,r-t
    assert q>=r+2 and b*b<2*z*z
    return T,k,v,r,b,s,L,z,H,q,i

def tail_below_cutoff(k,B,L):
    return ((B<<L)+1)**2 > (1 << (2*(k+L)+1))

def stable_odd_count(H,z,b):
    dp,dm=2*z+b,2*z-b
    assert dp>0 and dm>0 and dp%2==dm%2==1
    return (H+dp)//(2*dp)+(H+dm)//(2*dm)

def reduced_count(m,t):
    x=stable_parameters(m,t)
    if x is None:return 0
    T,k,v,r,b,s,L,z,H,q,i=x; B=b<<v
    return stable_odd_count(H,z,b) if tail_below_cutoff(k,B,L) else 0

def direct_count(m,t):
    x=stable_parameters(m,t)
    if x is None:return 0
    T,k,v,r,b,s,L,z,H,q,i=x; S=1<<(q-i)
    lo=(-H)//(2*z-b)+1; hi=(H-1)//(2*z+b)
    lo+=(1-lo)%2
    return sum(2*z*z*(S-A)**2 <= (H+b*(S-A))**2 for A in range(lo,hi+1,2))

def order_two(M):
    assert M>0 and M%2==1
    x=2%M
    for p in range(1,M+1):
        if x==1:return p
        x=2*x%M
    raise AssertionError("order search exceeded modulus")

def floor_pair(k,v,t):
    B=isqrt(2 << (2*k)); b,z=B>>v,1<<(k-v); H=1<<(k+t-v)
    dp,dm=2*z+b,2*z-b
    return (H+dp)//(2*dp)+(H+dm)//(2*dm)


def c35_family_counts(t):
    """Pell-derived c=35, k=2, L=0 family; return stable/inactive A."""
    assert t >= 14
    m, c = 2*t + 6, 35
    T = min((m - 2)//2, (m + t + c.bit_length() - 2)//3)
    assert T == t + 2
    k = T - t
    B = isqrt(2*c*c*(1 << (2*k)))
    assert (k, B, B & 1) == (2, 197, 1)
    z, H, b = 140, 1 << (t+2), 197
    S = H
    residue = (8*H) % 35
    if residue % 2 == 0:
        residue += 35
    lo = (-H)//83 + 1
    hi = (H-1)//477
    lo += (residue-lo) % 70
    stable = list(range(lo, hi+1, 70))
    inactive = [A for A in stable if 2*z*z*(S-A)**2 <= (H+b*(S-A))**2]
    return stable, inactive

def verify():
    direct=0
    for m in range(8,61):
        for t in range(1,min((m-3)//2+1,13)):
            if candidate(m,t) is None:continue
            a,b=direct_count(m,t),reduced_count(m,t)
            assert a==b,(m,t,candidate(m,t),a,b)
            direct+=1
    periods=0
    for k in range(1,8):
        B=isqrt(2 << (2*k)); v=(B & -B).bit_length()-1
        b,z=B>>v,1<<(k-v); dp,dm=2*z+b,2*z-b
        for s in (1,2,3):
            if not tail_below_cutoff(k,B,s+2*v):continue
            P=order_two(dp*dm)
            for t in range(1,2*P+4):
                assert (floor_pair(k,v,t)&1)==(floor_pair(k,v,t+P)&1),(k,s,v,P,t)
                periods+=1
    print(f"PASS: {direct} independent signed-norm comparisons")
    print(f"PASS: {periods} rational-floor parity period comparisons")
    family_cases = 0
    for t in range(14, 31):
        stable, inactive = c35_family_counts(t)
        assert 0 < len(inactive) < len(stable), (t, stable, inactive)
        family_cases += 1
    assert 236*(1 << 16) > 70*83*1979
    assert (1 << 16) > 70*477
    print(f"PASS: {family_cases} members of the c=35 infinite partial-activation family")
    print("PASS: exact integer arithmetic only")

if __name__=="__main__":verify()
