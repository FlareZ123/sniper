"""Independent exact reference and deterministic regressions."""
from itertools import combinations
from math import gcd,inf
from functools import reduce
from random import Random
from leamer_omega import Columns,omega,asymptotic,horizontal_offsets


def reference(C,x,n):
    """Exhaustive horizontal multiset search, independent of bounded-excess DP.

    For L>n+1 every deletion has positive residual height. Each horizontal
    residual after deletion is <=F; summing the L inequalities bounds the
    residual start u. All heights can independently be clipped at n+H+1.
    For a fixed horizontal multiset and vertical sum, use the contiguous
    allowed-height intervals. No near-optimum or asymptotic reduction.
    """
    m,F,H=C.m,C.F,C.H
    T=n+H+1
    for L in range(1+(x+F)//m,n+1,-1):
        ulim=(L*F+x)//(L-1)
        starts=[p for p in range(m,x+ulim-m*(L-1)+1) if C.h(p)>=1]
        if not starts: continue
        for u in range(1,ulim+1):
            hu=C.h(u)
            if hu<L-n: continue
            ps=[p for p in starts if C.h(u-p)!=inf and p<=x+u-m*(L-1)]
            if not ps: continue
            def rec(i,k,s,word):
                if k==0:
                    if s: return False
                    heights=[C.h(p) for p in word]
                    gaps=[C.h(u-p) for p in word]
                    for v in range(L-n,min(hu,L*T-n)+1):
                        caps=[min(T,h,v-g-1) for h,g in zip(heights,gaps)]
                        if min(caps)>=1 and sum(caps)>=n+v: return True
                    return False
                for j in range(i,len(ps)):
                    p=ps[j]
                    if p*k>s: break
                    if p+(k-1)*ps[-1]<s: continue
                    if rec(j,k-1,s-p,word+[p]): return True
                return False
            if rec(0,L,x+u,[]): return L
    return n+1


def run():
    rng=Random(9020261211)
    allsets=set()
    for k in (2,3,4):
        for g in combinations(range(2,10),k):
            if reduce(gcd,g)==1: allsets.add(g)
    cases=[]
    for g in sorted(allsets):
        for s in range(1,12):
            try: C=Columns.from_gens(g,s)
            except AssertionError: continue
            if C.F<=22 and C.H<=5: cases.append((g,s,C))
    # Deduplicate semigroup/step column profiles; they completely determine omega.
    profiles={C:(g,s) for g,s,C in cases}
    items=list(profiles.items())
    rng.shuffle(items)
    tests=0; raytests=0; translation=0
    for C,(g,s) in items:
        targets=[(x,n) for x in range(C.m,min(C.m+13,26))
                 for n in range(1,8) if C.contains(x,n)]
        rng.shuffle(targets)
        for x,n in targets[:15]:
            a=omega(C,x,n); b=reference(C,x,n)
            assert a==b,(g,s,C,x,n,a,b)
            tests+=1
        A=horizontal_offsets(C)
        # All regimes, including the complete transition strip, at two starts.
        for r in range(C.m):
            for d in range(-C.jmax-1,C.H+3):
                k=C.threshold
                x=k*C.m+r; n=k-d
                a=omega(C,x,n); b=asymptotic(C,x,n,A)
                assert a==b,(g,s,C,r,d,a,b)
                k+=rng.randint(1,15)
                x=k*C.m+r; n=k-d
                c=omega(C,x,n); e=asymptotic(C,x,n,A)
                assert c==e and c-k==a-C.threshold,(g,s,C,r,d,c,e,a)
                translation+=1
            for k in (C.threshold,C.threshold+10,10000):
                for n in (1,max(1,k-C.H-1),k+C.jmax+10):
                    x=k*C.m+r
                    a=omega(C,x,n); b=asymptotic(C,x,n,A)
                    assert a==b,(g,s,C,x,n,a,b)
                    raytests+=1
    print('profiles',len(items),'independent_reference_tests',tests,
          'transition_translation_tests',translation,'ray_tests',raytests)


def arithmetic_regression():
    # Chapman--Tripp, displayed (1) and Theorems 2.1, 2.6,
    # using the printed restriction 2 <= k <= d, with k<a.
    count=0
    for a in range(3,10):
        for d in range(1,10):
            if gcd(a,d)!=1: continue
            for k in range(2,min(a,d+1)):
                C=Columns.from_gens([a+i*d for i in range(k+1)],d)
                for x in range(a,min(70,3*a+d*a)):
                    i=x*pow(d,-1,a)%a; q=(x-i*d)//a
                    for n in range(1,12):
                        if not C.contains(x,n): continue
                        z=n+1 if i==0 and n==q*k else max(n+1,q+(a-2)//k+1+((a+i-1)//a)*d)
                        assert omega(C,x,n)==z,(a,d,k,x,n,z)
                        count+=1
    print('arithmetic_formula_matches',count)


if __name__=='__main__':
    run()
    arithmetic_regression()
