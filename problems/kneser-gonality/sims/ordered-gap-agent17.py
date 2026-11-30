#!/usr/bin/env python3
"""Exact follow-up to coordinate-caps-agent17.py.

The component bounds L and coefficient caps A,B are the conclusions of that
separate exact replay. Run it first from the same directory. This script
uses no floating point or numerical optimizer. It checks a separate radial
PSD dual, then an ordered-gap Dirichlet dual for each of the three pairs.
"""
from fractions import Fraction as Q
from math import comb

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def zonal(n,k,i):
    d=k*(n-k);theta=d-i*(n-i+1);h=[Q(1)]
    for j in range(k):
        b=(k-j)*(n-k-j);c=j*j;a=d-b-c
        h.append(((theta-a)*h[j]-(c*h[j-1] if j else 0))/b)
    return h

def edge_upper(n,k,u,weights):
    # a_j = average number of members at distance j from a member of U.
    # a_0=1, sum_{j>=1} a_j<=u-1, and sum_j h_i(j)a_j>=0.
    # Given y_i>=0, z>=0 with z-sum_i y_i h_i(j)>=1_{j=k},
    # get a_k <= z(u-1)+sum_i y_i.
    ys={i:Q(v,10**6) for i,v in weights.items()}
    assert all(v>=0 for v in ys.values())
    hs={i:zonal(n,k,i) for i in ys}
    z=max([Q(0)]+[int(j==k)+sum(ys[i]*hs[i][j] for i in ys) for j in range(1,k+1)])
    return (z*(u-1)+sum(ys.values()))/C(n-k,k)

def subset_caps(n,k,p,q,F,A,B):
    U=[Q(0)]
    N=C(n,k)
    for m in range(1,n):
        remain=F;total=0
        for j in range(min(m,k),-1,-1):
            v=min(remain,C(m,j)*C(n-m,k-j))
            remain-=v;total+=j*v
        assert remain==0
        U.append(min((Q(total,N)-p*Q(m*k,n))/q,m*B,(n-m)*A))
    U.append(Q(0))
    return U

def certify(n,k,L,A,B,y,t,lam):
    N=C(n,k);F=C(n-1,k-1)+1;d=C(n-k,k);p=Q(F,N);q=Q(k*(n-k),n*(n-1));r=Q(k,n-k)
    E=edge_upper(n,k,L-1,y);edge=p*E;base=p*p-r*p*(1-p)
    h=[Q(C(n-k-i,k-i),d) for i in range(k+1)]
    delta=(edge-base)/(r-h[3]);gamma=[Q(i*(n-i+1),k*(n-k)) for i in range(k+1)]
    W=(edge-base)*max(gamma[i]/(r+(-1)**i*h[i]) for i in range(2,k+1))*k*(n-k)/q
    Jmin=n*(p*(1-p)-delta)/q
    U=subset_caps(n,k,p,q,F,A,B)
    # For descending coefficients a_i and gaps g_m>=0,
    # J=sum_{i<j}(a_i-a_j)^2=n*sum_m g_m S_m <= n*sum_m g_m U_m.
    # G=sum_{i<j}(a_i-a_j)=sum_m m(n-m)g_m, G-J<=W.
    # Also S_l=sum_m (min(l,m)-lm/n)g_m<=U_l.
    # The dual proves J<=sum_l t_l U_l + lam W.
    assert lam>=0 and all(v>=0 for v in t.values())
    for m in range(1,n):
        assert sum(v*(min(l,m)-Q(l*m,n)) for l,v in t.items())+lam*m*(n-m)>=(1+lam)*n*U[m], (n,k,m)
    Jmax=sum(v*U[l] for l,v in t.items())+lam*W
    assert Jmax<Jmin,(n,k,Jmax,Jmin)
    return E,Jmax,Jmin

cases=[
    (16,6,26,Q(297,1000),Q(3,10),{1:750000},{},Q(711,1000)),
    (23,9,265,Q(183,1000),Q(3,10),{1:48818,3:1690012,7:42269336,9:43677134},{},Q(587,1000)),
    (25,10,697,Q(198,1000),Q(2,5),{1:242785,5:1843604,7:27119692,9:47970218,10:41607661},{3:Q(615,100)},Q(383,1000)),
]
if __name__=='__main__':
    for case in cases:
        E,hi,lo=certify(*case)
        n,k=case[:2]
        print(f'PASS (n,k)=({n},{k}) E={float(E):.9f} Jmax={float(hi):.9f} Jmin={float(lo):.9f}')
