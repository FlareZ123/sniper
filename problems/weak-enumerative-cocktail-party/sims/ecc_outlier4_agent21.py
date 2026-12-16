#!/usr/bin/env python3
"""Exact scalar bridge for one-exception deficit-four ECC theorem.
No external dependencies. Small m use a complete sorted-profile bridge.
"""
from fractions import Fraction
from math import comb, factorial, prod
from itertools import combinations


def fall(n, r):
    return prod(range(n-r+1,n+1)) if n >= r >= 0 else 0


def ordinary(m, k):
    return sum(comb(m,j)*fall(k,m+j) for j in range(min(m,k-m)+1))


def bound(m, a, lo, b):
    k=m+a
    D=k-b
    ans=0
    for j in range(1,min(m,a+lo+1)+1):
        mono=fall(k-4,m-j)
        if j<=a:
            greedy=prod((a+j-2*s)*(a+j-2*s-1)+lo for s in range(j-1))
            u=a-j+2
            residual=u*(u-1)+D
        else:
            greedy=prod((a+j-2*s)*(a+j-2*s-1)+lo for s in range(a))
            r=j-a
            assert D>=r
            residual=factorial(r-1)*D
        ans+=comb(m-1,j-1)*mono*greedy*residual
    return ans


def ratio(m,a,r,b):
    k=m+a
    return Fraction(fall(m-a,r)*fall(2*a+r,4)*(k-b),r*m*prod(range(a+1,a+r))*fall(k,4))


def mul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):out[i+j]+=x*y
    return out


def polys(factors):
    ans=[1]
    for f in factors:ans=mul(ans,f)
    return ans


def shifted_large_gap_poly(c,d,r,b,A):
    # m=c*a+d; a=A+t. Coefficients in t, ascending.
    a=[A,1];m=[c*A+d,c];k=[(c+1)*A+d,c+1]
    def plus(P,z):return [P[0]+z,P[1]]
    ma=[m[0]-a[0],m[1]-a[1]]
    aa=[2*A+r,2]
    L=polys([plus(ma,-i) for i in range(r)]+[plus(aa,-i) for i in range(4)]+[plus(k,-b)])
    R=polys([[3*r],m]+[plus(a,i) for i in range(1,r)]+[plus(k,-i) for i in range(4)])
    R+= [0]*(len(L)-len(R))
    return [x-y for x,y in zip(L,R)]


def profile_bound(d,k):
    m=len(d);a=k-m;ans=Fraction(0)
    for j in range(m+1):
        p=min(j,a);r=j-p;tot=0
        for split in combinations(range(m),j):
            J=set(split)
            mono=prod(max(0,k-d[i]-z) for z,i in enumerate(reversed([i for i in range(m) if i not in J])))
            if not mono:continue
            pref=prod((a+j-2*z)*(a+j-2*z-1)+d[i] for z,i in enumerate(split[:p]))
            if r==0:tot+=mono*pref;continue
            if any(d[i]<z+1 for z,i in enumerate(split[p:])):continue
            tot+=mono*pref*prod(max(r,d[i]) for i in split[p:])
        ans+=Fraction(tot*factorial(r),r**r) if r else tot
    return ans


def small_profiles():
    count=0;worst=Fraction(10**9);at=None
    for m in range(2,12):
        for a in range(1,(m+1)//2+1):
            k=m+a;T=ordinary(m,k)
            profiles=[(3,)*m] if k>=3 else []
            profiles.extend((3,)*c+(4,)*(m-c-1)+(D,) for c in range(m) for D in range(4,k+1))
            for lo,H,c,d,r,b,A in CASES:
                if m<H or m<c*a+d:continue
                for profile in profiles:
                    if min(profile)!=lo or sum(profile[-H:])<k+1:continue
                    L=profile_bound(profile,k)
                    assert L>=T,(lo,H,m,a,profile,L,T)
                    count+=1
                    if L/T<worst:worst=L/T;at=(m,a,H,profile)
    assert count==907,count
    print(f'PASS: {count} small sorted profiles; min bound/ordinary={float(worst):.8f} at {at}')


CASES=[(3,2,2,1,4,3,44),(4,2,2,-1,5,3,65),(4,3,3,1,5,7,11)]

def main():
    # (minimum low deficit, missing-color case, m_min=c*a+d, residual count r, D>=k-b, a cutoff)
    cases=CASES
    grand=0
    for lo,H,c,d,r,b,A in cases:
        coefs=shifted_large_gap_poly(c,d,r,b,A)
        assert all(x>0 for x in coefs),coefs
        assert c*A+d>=max(12,A+r) and (c+1)*A+d>b
        count=0;mmax=0;worst=Fraction(10**9);at=None
        for a in range(1,A):
            mn=max(12,c*a+d)
            m0=max(mn,a+r)
            while ratio(m0,a,r,b)<3:
                m0+=1
                assert m0<=200
            mmax=max(mmax,m0)
            for m in range(mn,m0):
                k=m+a
                L=bound(m,a,lo,b);T=ordinary(m,k)
                assert L>=T,(lo,H,m,a,L,T)
                count+=1
                if Fraction(L,T)<worst:worst=Fraction(L,T);at=(m,a)
        grand+=count
        print(f'case min={lo}, H={H}: cutoff a={A}; max m0={mmax}; bridge {count}; min bound/ordinary={float(worst):.8f} at {at}')
    assert grand==900,grand
    print('PASS: 900 exact bridge inequalities and 3 nonnegative shifted-polynomial certificates.')
    small_profiles()

if __name__=='__main__':main()
