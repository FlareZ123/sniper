#!/usr/bin/env python3
"""Exact bounded-excess moment realization, including interior and boundary.

No numerical optimization or unbounded enumeration in the boundary algorithm.
The reserve and off-facet bound depend only on K, not on s,N,M,H.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import comb
from collections import Counter


def moments(x):
    return (1, x, comb(x,2), 5*comb(x,3)+2*comb(x,4))


def stats(counts):
    return tuple(sum(c*moments(x)[j] for x,c in enumerate(counts)) for j in range(4))


def add(v,w): return tuple(a+b for a,b in zip(v,w))
def sub(v,w): return tuple(a-b for a,b in zip(v,w))
def mul(c,v): return tuple(c*a for a in v)


def reserve(K):
    assert K>=4
    # Ceilings of the uniform residual bounds. Only four low columns reserved.
    return (( (K-3)*(K-2)*(K-1)*(K+10)+19)//20,
            20, (3*K*(K-3)*(K-1)*(K+8)+19)//20, 17) + (0,)*(K-3)


def p12(triple,v):
    """Twelve times quadratic interpolation at the three vertices."""
    a,b,c=triple
    A=a+b+c; B=a*b+a*c+b*c; C=a*b*c
    e=A*(A+4)-B-19; f=14-B*(A+4)+C; g=C*(A+4)
    s,n,m,h=v
    return 2*e*m+(e+f)*n+g*s


def gap(facet,v):
    triple,sign=facet
    return sign*(12*v[3]-p12(triple,v))


def facets(K):
    return [((0,i,i+1),1) for i in range(1,K)] + [((i,i+1,K),-1) for i in range(K-1)]


def solve4(xs,v):
    A=[[F(moments(x)[j]) for x in xs]+[F(v[j])] for j in range(4)]
    for i in range(4):
        p=next(k for k in range(i,4) if A[k][i])
        A[i],A[p]=A[p],A[i]
        q=A[i][i]; A[i]=[a/q for a in A[i]]
        for k in range(4):
            if k!=i:
                q=A[k][i]; A[k]=[a-q*b for a,b in zip(A[k],A[i])]
    return [a[-1] for a in A]


def interior(K,v,rc):
    """Real cone membership of v-reserve is a checked precondition."""
    w=sub(v,stats(rc)); counts=list(rc)
    if w==(0,0,0,0): return counts
    assert w[0]>0
    for xs in combinations(range(K+1),4):
        coeff=solve4(xs,w)
        if min(coeff)>=0: break
    else: raise AssertionError('facet membership but no containing tetrahedron')
    residual=w
    for x,c in zip(xs,coeff):
        q=c.numerator//c.denominator
        counts[x]+=q; residual=sub(residual,mul(q,moments(x)))
    t,n,m,h=residual
    assert 0<=t<=3
    v4=(3*h)%5; u=(h-22*v4)//5
    corr=(t-n+m-u-3*v4,n-2*m+3*u+8*v4,m-3*u-6*v4,u,v4)
    for x,c in enumerate(corr): counts[x]+=c
    assert min(counts)>=0 and stats(counts)==v
    return counts


def on_facet(triple,v):
    """Unique integer triple counts from the first three moments, if valid."""
    s,n,m,h=v; q=2*m+n; out=[]
    for a in triple:
        b,c=[x for x in triple if x!=a]
        d=(a-b)*(a-c); num=q-(b+c)*n+b*c*s
        if num%d or num//d<0: return None
        out.append(num//d)
    if sum(c*moments(x)[3] for x,c in zip(triple,out))!=h: return None
    return out


def boundary(K,v,facet):
    """Off-facet counts bounded by the gap, then a unique on-facet solve."""
    triple,_=facet; G=gap(facet,v)
    off=sorted(((gap(facet,moments(x)),x) for x in range(K+1) if x not in triple),reverse=True)
    assert all(g>0 for g,x in off)
    counts=[0]*(K+1)
    def dfs(i,w,g):
        if i==len(off):
            if g: return None
            c=on_facet(triple,w)
            if c is None:return None
            for x,n in zip(triple,c):counts[x]=n
            assert min(counts)>=0 and stats(counts)==v
            return counts.copy()
        cost,x=off[i]
        for n in range(min(g//cost,w[0])+1):
            counts[x]=n
            ww=sub(w,mul(n,moments(x)))
            if min(ww)<0: break
            ans=dfs(i+1,ww,g-cost*n)
            if ans is not None:return ans
        counts[x]=0
        return None
    return dfs(0,v,G)


def realize(K,v):
    """Return exact nonnegative counts, or None iff impossible (K>=4)."""
    assert K>=4 and len(v)==4 and all(isinstance(z,int) for z in v)
    if min(v)<0:return None
    if not v[0]:return [0]*(K+1) if not any(v) else None
    ff=facets(K); gaps=[gap(f,v) for f in ff]
    if min(gaps)<0:return None
    rc=reserve(K); r=stats(rc); w=sub(v,r)
    if w[0]>=0 and (w==(0,0,0,0) or (w[0]>0 and all(gap(f,w)>=0 for f in ff))):
        return interior(K,v,rc)
    # For s >= sum reserve, a violated shifted facet provides the finite budget.
    # For s < sum reserve, every off-facet count is bounded by that fixed s.
    choices=[i for i,f in enumerate(ff) if gap(f,w)<0] or list(range(len(ff)))
    # Prefer few off-facet parts; this heuristic does not affect correctness.
    i=min(choices,key=lambda i:gaps[i]//min(gap(ff[i],moments(x)) for x in range(K+1) if x not in ff[i][0]))
    return boundary(K,v,ff[i])


def eq(s,n,m,h):
    L=(s+3)*(2*s+3)*(2*s+5)
    return 45*(s-1)*n*(n-1)*(n-2)*(n-3)-60*(s+1)*(2*s+3)*(n-2)*(n-3)*m+20*L*m*(m-1)-24*L*h


def third(K,s,n):
    """Exact existence and witness for third threshold, prescribed cap K+1."""
    if s<2 or n<4 or n>K*s:return None
    q,r=divmod(n,s); a,b=divmod(n,K)
    lo=s*comb(q,2)+r*q; hi=a*comb(K,2)+comb(b,2)
    L=(s+3)*(2*s+3)*(2*s+5)
    for m in range(lo,hi+1):
        h,rem=divmod(eq(s,n,m,0),24*L)
        if not rem:
            w=realize(K,(s,n,m,h))
            if w is not None:return w
    return None


def selftest():
    # Every actual moment vector from these complete bounded tuple enumerations.
    total=0
    for K in range(4,8):
        for s in range(1,7):
            actual=set()
            for xs in combinations_with_replacement(range(K+1),s):
                c=Counter(xs);v=stats([c[x] for x in range(K+1)]);actual.add(v)
                w=realize(K,v);assert w is not None and stats(w)==v
                total+=1
            # Compare exact third-threshold existence for every N.
            ns={n for t,n,m,h in actual if n>=4 and s>=2 and not eq(t,n,m,h)}
            for n in range(4,K*s+1):assert (third(K,s,n) is not None)==(n in ns),(K,s,n)
    # Explicitly exercise interior branch with a shifted rational tetrahedron.
    for K in range(4,11):
        rc=reserve(K)
        xs=(0,1,2,K)
        for num in (1,2,3,7):
            w=add(stats(rc),stats([num if x in xs else 0 for x in range(K+1)]))
            c=realize(K,w);assert c is not None and stats(c)==w
    print('PASS exact bounded tuples',total,'and all small third thresholds; interior cases PASS')


if __name__=='__main__':selftest()
