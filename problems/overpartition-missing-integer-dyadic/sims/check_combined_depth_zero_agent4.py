#!/usr/bin/env python3
"""Exact aggregate depth-zero chart, reciprocal-pair reduction, and nesting checks.
No external packages. Integer arithmetic only.
"""
from math import isqrt, gcd


def digit(r):
    return isqrt(2 << (2*r)) & 1


def deficit(m, r):
    assert 1 <= r and 2*r < m
    h = m-2*r
    H, D = 1 << r, (1 << h)+1
    # number of odd integers in (sqrt(2)*H-H/D,sqrt(2)*H)
    return (isqrt(2*H*H)+1)//2 - (isqrt(2*(H*D)**2)+D-H)//(2*D)


def bands(m):
    R = (m-1)//2
    r = 1
    while r <= R:
        h = m-2*r
        j, v = divmod(r, h)
        hi = min(R, ((j+1)*m-1)//(2*j+3))
        assert hi >= r
        yield j, r, hi, v == 0
        r = hi+1


def boundary(m,r):
    return deficit(m,r)&1


def correction(m,j,r):
    h = m-2*r
    J,v = divmod(r,h)
    assert J == j and v > 0
    D,H = (1<<h)+1,1<<r
    n = isqrt(2*H*H)
    if j%2 == 0:
        return (n&1) and 2*(H*D)**2 < (n*D+(1<<v))**2
    return not(n&1) and 2*(H*D)**2 > ((n+1)*D-(1<<v))**2


def last_trigger(prefix,R,lo,hi,j):
    if lo > hi:
        return None
    mask=(1<<(hi-lo+1))-1
    segment=(prefix>>(R-hi))&mask
    if j&1:
        segment ^= mask
    return None if segment==0 else hi-((segment&-segment).bit_length()-1)


def aggregate_deficit(m):
    R=(m-1)//2
    prefix=isqrt(2<<(2*R))
    det=bd=err=0
    count=0
    for j,lo,hi,hasboundary in bands(m):
        count+=1
        if hasboundary:
            bd ^= boundary(m,lo)
            lo+=1
        if lo > hi:
            continue
        d,r1=divmod(j*m+1,2*j+1)
        if j>0 and r1==0 and lo<=d<=hi:
            det ^= 1
        r=last_trigger(prefix,R,lo,hi,j)
        if r is not None:
            err ^= int(correction(m,j,r))
    assert count <= 2*isqrt(m)+2
    return det^bd^err


def v1_count(m):
    n=m-2
    if n==1:
        return 0
    M=n//(n&-n)
    return int(isqrt(M)**2==M) ^ (n%2==0)


def depthzero_point(m):
    R=(m-1)//2
    return digit(m-1)^digit(m)^digit(R)^aggregate_deficit(m)


def depthzero_window(m):
    R=(m-1)//2
    ans=digit(m-1)^digit(m+7)
    if m%2==0:
        ans ^= digit(R)^digit(R+4)
    for k in range(8):
        ans ^= aggregate_deficit(m+k)
    return ans


def first_band(m):
    R=(m-1)//2
    hi=(m-1)//3
    r=last_trigger(isqrt(2<<(2*R)),R,1,hi,0)
    return 0 if r is None else int(correction(m,0,r))


def first_band_zero_run(m):
    R=(m-1)//3
    r=last_trigger(isqrt(2<<(2*R)),R,1,R,0)
    if r is None:return 0
    s=m-3*r
    return int(isqrt(2<<(2*(r+s))) % (1<<s)==0)


def literal_depthzero(m):
    count=0
    for r in range(1,(m-1)//2+1):
        H=1<<r
        h=m-2*r
        D=(1<<h)+1
        for b in range(H+1,isqrt(2*H*H)+1,2):
            count += (b*D+H)**2 < 2*(H*D)**2
    return digit(m-1)^digit(m)^(count&1)


def inactive_signed(m,r,t,c,b):
    """Count signed odd A in the exact inactive stable interval (q>=r+2)."""
    i=r-t
    q=m-r
    assert i>=1 and q>=r+2
    H,z,S=1<<r,c<<i,c<<(q-i)
    if not (b>0 and b%2==1 and gcd(b,c)==1 and b*b<2*z*z and c<1<<(t+1)):
        return 0
    lo=(-H)//(2*z-b)+1
    hi=(H-1)//(2*z+b)
    # The odd A satisfying b*A=H mod c lie in one progression mod 2*c.
    a0= (H*pow(b,-1,c))%c if c>1 else 0
    if a0%2==0: a0+=c
    lo+=(a0-lo)%(2*c)
    if lo>hi:
        return 0
    def inactive(a):
        assert S>a
        return 2*z*z*(S-a)**2 <= (H+b*(S-a))**2
    # inactivity increases with A, find the first inactive progression member.
    n=(hi-lo)//(2*c)+1
    l,u=0,n
    while l<u:
        mid=(l+u)//2
        if inactive(lo+2*c*mid):u=mid
        else:l=mid+1
    return n-l


def nested_cutoff(m,t,c):
    return min((m-2)//2,(m+t+c.bit_length()-2)//3)


def nested_candidate(m,t,c,T=None):
    if T is None:T=nested_cutoff(m,t,c)
    assert T<=nested_cutoff(m,t,c)
    if T<t+1:return None
    B=isqrt(2*(c<<(T-t))**2)
    v=(B&-B).bit_length()-1
    r=T-v
    b=B>>v
    if r<t+1:return None
    n=inactive_signed(m,r,t,c,b)
    return (r,b,n) if n else None


def brute_nested(m,t,c,T):
    # Independently enumerate signed allocations and apply A66's literal
    # norm test (not the transformed signed interval inequality).
    out=[]
    for r in range(t+1,T+1):
        i,q=r-t,m-r
        z,H=c<<i,1<<r
        Q=H<<i
        for b in range(1,isqrt(2*z*z)+1,2):
            B=2*z*z-b*b
            n=0
            # Stability implies |A|<2^(t+1)/c <= 2^(t+1).
            for A in range(-(1<<(t+1))+1,1<<(t+1),2):
                x0=H-b*A
                if x0%c:continue
                x=x0//c
                y=abs(A)<<i
                if x<=2*y or x%2==0:continue
                p=(1 if A>0 else -1)*x*b+2*y*z
                test=(B<<(q-i))-abs(p)
                n+=test<=0 or test*test<2*Q*Q
            if n:out.append((r,b,n))
    return out


def main():
    for m in range(3,1201):
        R=(m-1)//2
        all_f=sum(deficit(m,r) for r in range(1,R+1))&1
        assert aggregate_deficit(m)==all_f,(m,aggregate_deficit(m),all_f)
        det=0
        for j,lo,hi,bd in bands(m):
            if bd:lo+=1
            errors=[]
            for r in range(lo,hi+1):
                h=m-2*r
                J,v=divmod(r,h)
                assert J==j and v>0
                b=int(j>0 and v==1)
                det^=b
                e=int(correction(m,j,r))
                assert (deficit(m,r)&1)==b^e,(m,r,j,v)
                if e:errors.append(r)
            assert len(errors)<=1,(m,j,errors)
        assert det==v1_count(m),(m,det,v1_count(m))
        assert depthzero_window(m)==(sum(depthzero_point(m+k) for k in range(8))&1),m
        assert first_band(m)==(sum(deficit(m,r) for r in range(1,(m-1)//3+1))&1),m
        assert first_band(m)==first_band_zero_run(m),m
    for m in range(3,40):
        assert depthzero_point(m)==literal_depthzero(m),m
    print('PASS aggregate 1198 exponents, all bands, windows, direct depth-zero enumeration')
    total=0
    for m in range(4,27):
        for t in range(5):
            for c in range(1,1<<(t+1),2):
                T=nested_cutoff(m,t,c)
                if T<t+1:continue
                got=brute_nested(m,t,c,T)
                target=nested_candidate(m,t,c,T)
                assert got==([] if target is None else [target]),(m,t,c,T,got,target)
                total+=1
    print('PASS nested lattice',total,'cases, literal norm-threshold enumeration')

if __name__=='__main__':main()
