#!/usr/bin/env python3
'''Exact finite population reduction for the half-support theorem.
No external numerical libraries. Run Python 3.10+.
'''
from math import isqrt


def multiplicities(s, m):
    # Counts of height 1,...,m, with positive count of height m.
    if m == 1:
        if s >= 1:
            yield (s,)
        return
    for c in range(s):
        for tail in multiplicities(s-c, m-1):
            yield (c,) + tail


def thresholds(c):
    m = len(c)
    n = [0]*(m+1)
    for i in range(m,0,-1):
        n[i] = c[i-1]+(n[i+1] if i<m else 0)
    b = [0]*(2*m)
    for i in range(1,m+1):
        for j in range(i,m+1):
            # Restricted sum bound: unequal sizes -2, equal sizes -3.
            b[i+j-1] = max(b[i+j-1], n[i]+n[j]-2-(n[i]==n[j]))
            # Full sum bound: the intersection has height >= j.
            k = min(i+j-1,2*j-3)
            if k>0:
                b[k] = max(b[k],n[i]+n[j]-1)
    for k in range(2*m-2,0,-1):
        b[k] = max(b[k],b[k+1])
    return b[1:], n[1:]


def unique_permutations(counts):
    counts=list(counts)
    def go(a):
        if not any(counts):
            yield tuple(a)
        for j,v in enumerate(counts):
            if v:
                counts[j]-=1
                yield from go(a+[j+1])
                counts[j]+=1
    yield from go([])


def ap_capacity(a):
    s=len(a)
    b=[0]*(2*s-1)
    for i in range(s):
        for j in range(i,s):
            b[i+j]=max(b[i+j],a[i]+a[j]-(3 if i==j else 1))
    return sum(b)


def min_gap_lower(s,m):
    # 2(m-1)*(C-3t+5), lower bound from star and summed layers.
    return max(2*(s+1),s*(m-3)+3)*(m-2)-2*(m-1)*(6*m-8)


def main():
    # For s>=5 the weighted t bound and star give M<=9.
    cutoffs={m:next(s for s in range(3,100) if min_gap_lower(s,m)>0) for m in range(3,10)}
    assert cutoffs=={3:20,4:24,5:28,6:23,7:20,8:19,9:18}
    print('LARGE-S CUTOFFS',cutoffs)
    examined=0; relevant=0; bad=[]
    for s in range(3,max(cutoffs.values())):
        tmax=4*s+2+4//(s-2)
        mmax=(2*tmax+s-3)//s
        for m in range(3,mmax+1):
            if m in cutoffs and s>=cutoffs[m]:continue
            for c in multiplicities(s,m):
                examined+=1
                t=sum((i+1)*v for i,v in enumerate(c))
                if t<max(17,2*s+1):continue
                if (s-2)*(t-4*s-2)>4:continue
                if s*m>2*t+s-3:continue
                relevant+=1
                b,n=thresholds(c)
                slack=3*t-5-sum(b)
                if slack>=0:
                    bad.append((s,t,c,slack,b,n))
    print('POPULATIONS',examined,'RELEVANT',relevant,'EXCEPTIONS',len(bad))
    ap_total=0
    for s,t,c,slack,b,n in bad:
        # Every survivor forces an AP via inverse Erdős-Heilbronn (EH)
        # or Vosper (V). No surviving s<5, where EH inverse could fail.
        assert s>=5
        # If S non-AP, all thresholds up to 2*min(a)-1 contain
        # at least 2s-2 restricted sums of S by inverse EH.
        effective=b[:]
        amin=next(i+1 for i,v in enumerate(c) if v)
        for h in range(1,2*amin):
            effective[h-1]=max(effective[h-1],2*s-2)
        if sum(effective)>3*t-5:
            method='EH'
        else:
            # Non-AP forces the full sum A_j+S with 2<=n_j and
            # n_j+s-1<=p-2 to exceed its lower bound by at least 1.
            # For all p>=2s-1, require n_j<=s-2; when 2s-1 is not
            # prime, p>=2s+1, so n_j<=s is enough.
            p0=next(p for p in range(2*s-1,2*s+20) if all(p%d for d in range(2,isqrt(p)+1)))
            for j in range(2,len(n)+1):
                if n[j-1]>=2 and n[j-1]+s-1<=p0-2:
                    k=min(j,2*j-3)
                    for h in range(1,k+1):
                        effective[h-1]=max(effective[h-1],n[j-1]+s)
            assert sum(effective)>3*t-5,(s,t,c,b,n,effective)
            method='V/EH'
        perms=0; min_gap=10000
        for a in unique_permutations(c):
            perms+=1
            gap=ap_capacity(a)-(3*t-5)
            min_gap=min(gap,min_gap)
            assert gap>0,(s,t,c,a,gap)
        ap_total+=perms
        print('EXCLUDED',s,t,c,'slack',slack,method,'AP permutations',perms,'min gap',min_gap)
    print('AP TOTAL',ap_total,'PASS')

if __name__=='__main__':main()
