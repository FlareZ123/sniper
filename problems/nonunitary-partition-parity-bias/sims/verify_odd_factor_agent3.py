#!/usr/bin/env python3
"""Exact rational certificate for odd Conj. 10.3 companion and BW endpoints."""
from fractions import Fraction
from math import isqrt


def marker_certificate():
    # Fifteen disjoint marker copies of every regular odd type k=2r+1>=3.
    # The slack at t=2r+1 is 2r^2-15r-3, positive for r>=8.
    exceptions=[]
    least_regular=100
    for r in range(1,9):
        t=2*r+1
        while True:
            f=(2*r+2)*t-2*r*r-2*r-1
            if f>=2*t+15*r+2:
                least_regular=min(least_regular,t)
                break
            exceptions.append((r,t,f))
            t+=1
    assert 2*8**2-15*8-3>0 and len(exceptions)==30 and least_regular==11
    assert max(t for r,t,f in exceptions)==15
    # Unused pool: at most one part >=12, or repeated maximum M=12,...,18.
    factors=[1]+list(range(1,19))
    def term(shift,denominator,coef):
        q=[0]*shift+[coef]
        missing=factors[:]
        for k in denominator:
            missing.remove(k)
        for k in missing:
            v=q+[0]*k
            for i,c in enumerate(q):v[i+k]-=c
            q=v
        return q
    terms=[term(0,range(1,12),1),term(12,[1]+list(range(1,12)),1)]
    terms += [term(2*j,range(1,j+1),1) for j in range(12,19)]
    terms += [term(f,range(1,t+1),-15) for r,t,f in exceptions]
    K=max(map(len,terms))
    num=[sum(t[i] if i<len(t) else 0 for t in terms) for i in range(K)]
    assert K==180
    # Every numerator coefficient at index >=K vanishes. At each division
    # by 1-x^j, a window of j nonnegative coefficients at K propagates
    # to the entire infinite tail by the recurrence a[n]=old[n]+a[n-j].
    M=K+max(factors)-1
    a=num+[0]*(M+1-K)
    windows=[]
    for j in factors:
        for n in range(j,M+1):a[n]+=a[n-j]
        windows.append(min(a[K:K+j]))
        assert windows[-1]>=0
    assert max((n for n in range(K) if a[n]<0),default=-1)==29
    assert min(a[30:K])==56
    print('15-copy marker: 30 exceptions, numerator degree <=179, window minima',windows)
    print('last negative pool coefficient 29; minimum coefficient at 30..179 = 56')


def restricted(N):
    p=[1]+[0]*N
    rows=[p[:]]
    for t in range(1,N+1):
        for m in range(t,N+1):p[m]+=p[m-t]
        rows.append(p[:])
    return rows


def odd_counts(N, rows):
    A=[0]*(N+1);C=[0]*(N+1)
    for k in range(1,isqrt(2*N+1)+1,2):
        for t in range(k,N+1):
            f=(k+1)*t-(k*k+1)//2;g=t+(k*k-1)//2
            if g>N:break
            for m in range(g,N+1):C[m]+=rows[t][m-g]
            for m in range(f,N+1):A[m]+=rows[t][m-f]
    return A,C


def bw_counts(N, rows):
    X=[0]*(N+1);Y=[0]*(N+1)
    for k in range(N+1): # odd count
        for l in range(isqrt(N)+1): # distinct even count
            t=k+l
            wx=k+l*(l+1);wy=(2*l+1)*k+l*(l+1)
            if wx>N:break
            for n in range(wx,N+1,2):X[n]+=rows[t][(n-wx)//2]
            for n in range(wy,N+1,2):Y[n]+=rows[t][(n-wy)//2]
    return X,Y


def main():
    marker_certificate()
    rows=restricted(40);p=rows[-1]
    R=Fraction(p[31],p[30]);delta=Fraction(2,3)+R**-4-5*(R-1)
    assert R==Fraction(3421,2802) and p[34]==12310
    assert delta>Fraction(17,12310)
    print('DeSalvo-Pak tail m>=34: exact R',R,'delta',delta,'correction <=',Fraction(17,12310))
    A,C=odd_counts(34,rows)
    assert all(C[m]<=5*A[m] for m in range(30))
    assert all(C[m]>5*A[m] for m in range(30,34))
    print('odd boundary:',[(2*m+1,A[m],C[m],C[m]-5*A[m]) for m in range(27,34)])
    X,Y=bw_counts(25,rows)
    assert [n for n in range(26) if X[n]>2*Y[n]]==[23,25]
    print('BW weights 0..25 satisfying strict factor two:',[n for n in range(26) if X[n]>2*Y[n]])

if __name__=='__main__':main()
