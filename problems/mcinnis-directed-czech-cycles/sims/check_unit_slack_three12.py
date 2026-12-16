"""Exact small-profile diagnostic for the unit-slack surplus-three theorem.

Uses independent bit-mask multiplicity recursion, not any linear-programming
solver. The proof in unit-slack-three-agent12.md is all-parameter; this census
is a finite corroboration only. Duplicate columns may be merged.
"""
from functools import lru_cache
from math import gcd


def partitions(total, count, bound, lo=1):
    if count == 0:
        if total == 0:
            yield ()
        return
    for w in range(lo, min(bound, total // count)+1):
        if total-w <= (count-1)*bound:
            for tail in partitions(total-w, count-1, bound, w):
                yield (w,)+tail


def feasible(b,k,f,w):
    s=len(w)
    ordinary=[]
    exceptional=[]
    for mask in range(1,1<<s):
        z=sum(w[j] for j in range(s) if (mask>>j)&1)
        if z==f: ordinary.append(mask)
        elif z==f+1: exceptional.append(mask)
    if not exceptional or not ordinary:
        return False
    containing=[[m for m in ordinary if (m>>j)&1] for j in range(s)]
    @lru_cache(None)
    def dfs(n,c):
        if n==0:
            return not any(c)
        if not any(c) or max(c)>n or sum(x*y for x,y in zip(c,w))!=n*f:
            return False
        # Any row of a valid multiset containing a selected positive column
        # may be removed first. Columns of residual count n are forced.
        j=max(range(s),key=lambda j:c[j])
        forced=sum(1<<i for i in range(s) if c[i]==n)
        forbidden=sum(1<<i for i in range(s) if c[i]==0)
        for m in containing[j]:
            if m&forced!=forced or m&forbidden: continue
            z=tuple(c[i]-((m>>i)&1) for i in range(s))
            if dfs(n-1,z): return True
        return False
    return any(dfs(b-1,tuple(k-((m>>j)&1) for j in range(s))) for m in exceptional)


def prediction(k,r,q,f):
    if f==1: return 1
    if k==2 or f==2: return 2
    if k==3 or f==3: return 3
    if q>=2 and ((k==4 and r==1) or (f==4 and k==4*r+1)): return 3
    return None


def main():
    cases=checked=0
    successes={1:0,2:0,3:0,None:0}
    for k in range(2,13):
        for q in (1,2,3) if k<=6 else (1,2):
            for r in range(1,k):
                if gcd(k,r)!=1: continue
                b=q*k+r
                f0=next(f for f in range(1,k) if (r*f+1)%k==0)
                for f in (f0,f0+k,f0+2*k):
                    # No skipping of negative predictions; bound the finite
                    # weight-partition search by 24 only for the census.
                    if f>24: continue
                    h=(b*f+1)//k
                    actual=None
                    for s in range(q+1,q+4):
                        for w in partitions(h,s,f):
                            checked+=1
                            if feasible(b,k,f,w):
                                actual=s-q; break
                        if actual is not None: break
                    expect=prediction(k,r,q,f)
                    assert actual==expect, (b,k,f,actual,expect)
                    cases+=1; successes[actual]+=1
    print(f'PASS {cases} unit-slack profiles, {checked} weight partitions; counts {successes}')


if __name__=='__main__': main()
