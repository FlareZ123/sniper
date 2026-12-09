"""Exact threshold-flow and rational LP bounds for the endpoint-packet law.

All geometric decisions and final certificates use integers or Fraction.
SciPy/HiGHS proposes primal/dual vectors; exact arithmetic verifies them.
"""
from fractions import Fraction as Q
import argparse
import random
from functools import lru_cache


def greedy(left, right, threshold):
    """Maximum capacitated threshold matching (capacity equals radius)."""
    L = sorted(left)
    R = sorted(right, reverse=True)
    i = j = total = 0
    l = L[0] if L else 0
    r = R[0] if R else 0
    while i < len(L) and j < len(R):
        if L[i] + R[j] < threshold or l == 0:
            i += 1
            if i < len(L): l = L[i]
        elif r == 0:
            j += 1
            if j < len(R): r = R[j]
        else:
            v = min(l, r)
            total += v
            l -= v
            r -= v
    return total


def mincut(left, right, threshold):
    """Independent exact formula, allowing repeated/zero radii."""
    vals = [sum(left)]
    for x in set(left):
        vals.append(sum(r for r in left if r > x) +
                    sum(r for r in right if r + x >= threshold))
    return min(vals)


def brute_cuts(left, right, threshold):
    """Independent enumeration of all left subsets, not just nested cuts."""
    ans = sum(left)
    for mask in range(1, 1 << len(left)):
        x = max(left[i] for i in range(len(left)) if mask >> i & 1)
        ans = min(ans, sum(left[i] for i in range(len(left)) if not(mask >> i & 1)) +
                  sum(r for r in right if r + x >= threshold))
    return ans


def price(sizes, threshold, demand, weights):
    """Minimum cost of ANY feasible packet, plus its incidence vector.

    Positive integer capacities, integer demand. At a boundary at most one
    side still has an active slot. State (d,i,v): d units remain; active
    size sizes[i] has v units left; i=-1 means both sides need new slots.
    No group ordering is required because every path is a valid packet.
    Greedy matching guarantees every feasible packet has such a path
    using at most its slots. Supports exact integer weights.
    """
    J=len(sizes)
    assert demand>0 and min(sizes)>0 and min(weights)>=0
    eligible=[[j for j in range(J) if x+sizes[j]>=threshold] for x in sizes]
    pairs=[(i,j) for i in range(J) for j in eligible[i] if j>=i]
    inf=float('inf')
    choice={}
    @lru_cache(None)
    def dp(d,i=-1,v=0):
        if d<=0: return 0
        best=inf; bestchoice=None
        if i<0:
            for k,j in pairs:
                x,y=sizes[k],sizes[j]
                h=min(x,y,d)
                ni,nv=(k,x-h) if x>y else (j,y-h)
                if nv==0: ni=-1
                val=weights[k]+weights[j]+dp(d-h,ni,nv)
                if val<best:
                    best=val;bestchoice=((k,j),(d-h,ni,nv))
        else:
            for j in eligible[i]:
                y=sizes[j];h=min(v,y,d)
                ni,nv=(i,v-h) if v>y else (j,y-h)
                if nv==0:ni=-1
                val=weights[j]+dp(d-h,ni,nv)
                if val<best:
                    best=val;bestchoice=((j,),(d-h,ni,nv))
        choice[(d,i,v)]=bestchoice
        return best
    result=dp(demand,-1,0)
    if result==inf:return result,None
    counts=[0]*J;state=(demand,-1,0)
    while state[0]>0:
        slots,state=choice[state]
        for j in slots:counts[j]+=1
    assert sum(w*c for w,c in zip(weights,counts))==result or abs(sum(w*c for w,c in zip(weights,counts))-result)<1e-8
    return result,tuple(counts)


def feasible_counts(counts, sizes, S, a):
    """Independent split enumeration, for small diagnostic instances only."""
    from itertools import product
    for split in product(*(range(v+1) for v in counts)):
        left=[r for r,n in zip(sizes,split) for _ in range(n)]
        right=[r for r,n,k in zip(sizes,counts,split) for _ in range(n-k)]
        if greedy(left,right,S)>=a:return True
    return False


def lp_certificate(sizes, threshold, demand, capacity, iterations=400):
    """Certified lower and upper for the ALL-PACKET finite-bin LP.

    SciPy proposes a restricted primal/dual. The pricing recurrence
    searches all packets, with no truncation. Exact scaling repairs primal
    and dual; early stopping still returns valid bounds.
    """
    import math
    import numpy as np
    from scipy.optimize import linprog
    den=10**9
    _,v=price(sizes,threshold,demand,[1]*len(sizes))
    if v is None:return Q(0),Q(0),0
    cols=[v]; seen={v}; bestlo=Q(0);besthi=sum(capacity)
    for _ in range(iterations):
        A=np.array(cols,dtype=np.int64).T
        b=np.array([float(c) for c in capacity])
        res=linprog(-2*np.ones(len(cols)),A_ub=A,b_ub=b,bounds=(0,None),method='highs')
        assert res.success,res.message
        p=[(i,Q(max(0,int(float(x)*den)),den)) for i,x in enumerate(res.x) if x>0]
        used=[sum((w*cols[i][j] for i,w in p),Q(0)) for j in range(len(capacity))]
        scale=min([Q(1)]+[c/u for c,u in zip(capacity,used) if u>0])
        lo=2*scale*sum((w for _,w in p),Q(0))
        assert all(scale*u<=c for c,u in zip(capacity,used))
        y=[max(1,math.ceil(-float(x)*den)) for x in res.ineqlin.marginals]
        cost,v=price(sizes,threshold,demand,y)
        assert cost>0 and v is not None
        hi=2*sum((c*w for c,w in zip(capacity,y)),Q(0))/cost
        bestlo=max(bestlo,lo);besthi=min(besthi,hi)
        assert bestlo<=besthi
        if besthi-bestlo<=Q(1,10**7) or cost>=2*den or v in seen:break
        cols.append(v);seen.add(v)
    return bestlo,besthi,len(cols)


def bounds(alpha,t,J,iterations=400):
    import math
    S=Q(1,2);a=alpha/2;b=S-t
    assert 0<alpha<=1 and Q(1,4)<t<S
    h=(t-b)/J
    ends=[b+j*h for j in range(J+1)]
    den=math.lcm(S.denominator,a.denominator,*(x.denominator for x in ends))
    lower=[int(x*den) for x in ends[:-1]]
    upper=[int(x*den) for x in ends[1:]]
    lo,_,n=lp_certificate(lower,int(S*den),int(a*den),[h]*J,iterations)
    _,hi,m=lp_certificate(upper,int(S*den),int(a*den),[h]*J,iterations)
    return lo,hi,n,m


def selftest():
    rng=random.Random(31010)
    for _ in range(30000):
        L=[rng.randrange(0,16) for _ in range(rng.randrange(1,9))]
        R=[rng.randrange(0,16) for _ in range(rng.randrange(1,9))]
        S=rng.randrange(1,31)
        assert greedy(L,R,S)==mincut(L,R,S)==brute_cuts(L,R,S),(L,R,S)
    print('30000 threshold-flow / nested-cut / exhaustive-cut checks passed')
    from itertools import product
    for _ in range(200):
        sizes=sorted(rng.sample(range(1,9),rng.randrange(2,5)))
        S=rng.randrange(1,17);a=rng.randrange(1,5)
        weights=[rng.randrange(0,9) for _ in sizes]
        cost,v=price(sizes,S,a,weights)
        K=2*((a+min(sizes)-1)//min(sizes))
        brute=float('inf')
        for counts in product(range(K+1),repeat=len(sizes)):
            if sum(counts)>K:continue
            c=sum(w*n for w,n in zip(weights,counts))
            if c>=brute:continue
            if feasible_counts(counts,sizes,S,a):brute=c
        assert cost==brute,(sizes,S,a,weights,cost,brute)
        if v is not None:assert feasible_counts(v,sizes,S,a)
    print('200 all-packet pricing / exhaustive multiplicity and split checks passed')


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--test',action='store_true')
    p.add_argument('--alpha',default='7/10')
    p.add_argument('--t',default='9/20')
    p.add_argument('--bins',type=int,default=10)
    p.add_argument('--iterations',type=int,default=400)
    a=p.parse_args()
    if a.test:selftest()
    else:
        lo,hi,n,m=bounds(Q(a.alpha),Q(a.t),a.bins,a.iterations)
        print('priced columns',n,m)
        print('F certified in',lo,hi,'=',float(lo),float(hi))
