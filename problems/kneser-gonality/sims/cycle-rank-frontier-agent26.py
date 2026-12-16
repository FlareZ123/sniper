#!/usr/bin/env python3
"""Exact standard-library certificate for two Kneser component frontiers."""
from fractions import Fraction as Q
from math import comb, lcm


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def Hrows(n, k):
    w = [C(k,j)*C(n-k,k-j) for j in range(k+1)]
    rows = []
    for i in range(k+1):
        p = [Q(C(j,i)) for j in range(k+1)]
        for v in rows:
            t = sum(a*b*c for a,b,c in zip(p,v,w))/sum(a*a*b for a,b in zip(v,w))
            p = [a-t*b for a,b in zip(p,v)]
        rows.append([x/p[-1] for x in p])
    return rows


def shadow(t,v,r,s):
    assert 0 <= t <= C(v,r) and 0 <= s <= r
    z = 0
    for j in range(r,0,-1):
        if not t: break
        while C(v,j) > t: v -= 1
        t -= C(v,j)
        z += C(v,j-r+s)
        v -= 1
    assert t == 0
    return z


def shore_cap(n,k):
    N,M,d = C(n,k),C(n-1,k),C(n-k,k)
    gap = d-C(n-k-2,k-2)
    # Every shore outside this relaxed set has cut >= M by a proved bound.
    L = max(u for u in range(1,M) if gap*u*(N-u)<M*N and d*u-2*(u*u//4)<M)
    assert d>2*(L-1)  # all additions below L strictly increase boundary
    return L


def near(n,k,L,t0,weights,z):
    h,b = n-2*k,C(n-k-1,k-1)
    H = Hrows(n-1,k)
    assert len(weights)==k and z>=0 and min(weights)>=0
    for j in range(k):
        assert C(h-1+j,k-1) <= z-sum(y*row[j] for y,row in zip(weights,H[1:]))
    ell=b-L+1
    assert ell>=1 and t0>=2
    margin=Q(ell*ell*t0,t0-1)-ell-z*(t0-1)-sum(weights)
    assert margin>0
    print('near',n,k,L,'t >=',t0+1,'margin',margin)
    return t0+1


def cover(n,k,tmin,claimed):
    N,alpha,d,b,b3=C(n,k),C(n-1,k-1),C(n-k,k),C(n-k-1,k-1),C(n-k-3,k-3)
    q=Q(k*(n-k),n*(n-1))
    KK=[shadow(g,n-1,n-1-k,k-1)-g for g in range(alpha+2)]
    for tau in range(1,claimed):
        j=alpha+1-tau
        p=Q(j,N)
        u=max(0,((d+b3)*p*p-b3*p)/(b-b3))
        ma=(Q(k*j,n)+N*N*q*u/(k*j)).__ceil__()
        lo,hi=max(0,tmin-tau),j-ma
        assert lo>hi or min(KK[lo:hi+1])>tau-1,(n,k,tau,lo,hi)
    print('cover',n,k,'tau >=',claimed)
    return claimed


def star_costs(n,k,L):
    v,h=n-k,n-2*k
    return [Q(0)]+[2*sum(Q(C(n-r-1,k-1)*shadow(a,v,h,v-r),C(v,r)) for r in range(k,v+1)) for a in range(1,L)]


def local_envelope(n,k,L,cmax,A,B):
    # N times probabilities. Each actual graph has max degree r, l nonleaves,
    # cycle rank c, z=m-2+2c. D[z,l] minimizes the sum of star costs for
    # l positive degree surpluses at most r-1. Force one degree r.
    N,M,d=C(n,k),C(n-1,k),C(n-k,k)
    S=star_costs(n,k,L)
    den=lcm(*(x.denominator for x in S),A.denominator,B.denominator)
    s=[int(den*x) for x in S]; aa,bb=int(den*A),int(den*B)
    assert s[1]>=2*aa+bb
    Z=L-2+2*cmax
    inf=10**100
    D=[[inf]*(Z+1) for _ in range(Z+1)]
    D[0][0]=0
    count=1; minimum=s[1]-2*aa-bb
    for r in range(2,L):
        p=r-1
        for z in range(p,Z+1):
            for l in range(1,Z+1):
                if D[z-p][l-1]<inf:
                    D[z][l]=min(D[z][l],D[z-p][l-1]+s[r])
        for m in range(max(3,r+1),L+1):
            for c in range(cmax+1):
                e=m-1+c;z=m-2+2*c
                if m*d-2*e>=M or 2*e>m*r or e>m*m//4:continue
                for l in range(1,min(m,z)+1):
                    if l-1+c>l*l//4:continue
                    ds=D[z-p][l-1]
                    if ds>=inf:continue
                    t=min(l,m-Q(k*m,n).__ceil__(),m//2+c)
                    val=max(s[r],ds+s[r]+(m-l-e)*s[1])
                    margin=val-aa*m-bb*t
                    assert margin>=0,(n,k,r,m,c,l,t,Q(margin,den))
                    minimum=min(minimum,margin);count+=1
    print('local',n,k,'profiles',count,'margin',Q(minimum,den),'envelope',A,B)


def global_packing(n,k,A,B,tau,lam,weights,base):
    N,alpha=C(n,k),C(n-1,k-1)
    H=Hrows(n,k)
    assert min(weights)>=0 and len(weights)==k
    for j in range(1,k):
        assert Q(int(j==1))>=lam+sum(y*row[j] for y,row in zip(weights,H[1:]))
    assert lam*base==lam+sum(weights)
    D=n*C(n-1,k-1)*C(n-k,k-1)
    val,I=min((A*(alpha+1-i)+B*tau+2*i+Q(N*i*(n-2*k),D)*max(0,lam*(i-base))-N,i) for i in range(alpha+1))
    assert val>0
    print('global',n,k,'margin',val,'at I',I)


def main():
    W7=list(map(Q,['0','0','46648/143','339675/286','416388/169','114779/26','691488/143']))
    W8=list(map(Q,['0','0','0','0','36652/23','48840/23','813780/299','3850']))
    assert shore_cap(18,7)==65 and shore_cap(20,8)==188
    near(18,7,65,1834,W7,Q(8064,1859))
    for n,k,cmax,L,t0,ws,z,tau,A,B,lam,iw,base in [
        (18,7,3,59,2245,W7,Q(8064,1859),1726,Q(2543,1000),Q(7,4),Q(3,52),['0','0','49/4','0','135/2','1617/26','110'],4368),
        (20,8,0,153,2321,W8,Q(2736,299),2232,Q(12,5),Q(34,5),Q(33,1235),['0','252/1235','588/65','0','25179/325','22176/325','192','13482/65'],20748),
    ]:
        M,d=C(n-1,k),C(n-k,k)
        assert (L+1)*(d-2)+2-2*cmax>=M
        tmin=near(n,k,L,t0,ws,z)
        cover(n,k,tmin,tau)
        local_envelope(n,k,L,cmax,A,B)
        global_packing(n,k,A,B,tau,lam,list(map(Q,iw)),base)

if __name__=='__main__':main()
