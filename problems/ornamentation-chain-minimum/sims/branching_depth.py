"""Exact polynomial-time (for fixed branching depth B) ornamentation chain count.

Polynomial dictionaries use exponent tuples and Fraction coefficients. The
terminal-leg routine enumerates nested ideals at the B boundary thresholds;
no enumeration of all ideals in the large shifted staircase is needed.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb, factorial, prod


def clean(p):
    return {e:c for e,c in p.items() if c}


def mul(p,q):
    out=defaultdict(Fraction)
    for e,c in p.items():
        for f,d in q.items():
            out[tuple(a+b for a,b in zip(e,f))]+=c*d
    return clean(out)


def power_interval(B,a,s):
    """(t_a-t_{a-1})^s, t_0=0, t_{B+1}=1; a is 1-based."""
    out=defaultdict(Fraction)
    for i in range(s+1):
        if a==1 and i!=s:continue
        e=[0]*B
        if a<=B:e[a-1]=i
        if a>1:e[a-2]=s-i
        out[tuple(e)]+=(-1)**(s-i)*comb(s,i)
    return clean(out)


@lru_cache(None)
def normalized_skew(r,lo,hi):
    """e of the difference of two top-row ideals / (# cells)!, by row-prefix DP."""
    q=len(lo)
    @lru_cache(None)
    def dp(state):
        if state==hi:return 1
        v=0
        for i in range(q):
            if state[i]<hi[i] and all(state[j]>=min(state[i]+1,hi[j]) for j in range(i)):
                x=list(state);x[i]+=1
                v+=dp(tuple(x))
        return v
    return Fraction(dp(lo),factorial(sum(b-a for a,b in zip(lo,hi))))


@lru_cache(None)
def normalized_tail(B,r,ell):
    parts={B-i+ell[i] for i in range(B)}
    rem=sorted(set(range(1,B+r+1))-parts,reverse=True)
    num=1;den=1
    for i,a in enumerate(rem):
        den*=factorial(a)
        for b in rem[i+1:]:num*=a-b;den*=a+b
    return Fraction(num,den)


@lru_cache(None)
def leg_poly(B,r):
    """Conditional order-polytope volume for r path vertices below depth B."""
    assert B>=0 and r>=1
    N=B*r+r*(r+1)//2
    if B==0:return {():normalized_tail(B,r,())}
    zero=(0,)*B
    out=defaultdict(Fraction)
    def ideals(a,lo):
        def go(i,prev,cur):
            if i==a-1:
                yield tuple(cur)+((0,)*(B-i));return
            for x in range(lo[i],prev+1):
                yield from go(i+1,x,cur+[x])
        yield from go(0,r,[])
    def rec(a,lo,p):
        if a==B+1:
            v=normalized_tail(B,r,lo)
            q=mul(p,power_interval(B,a,N-sum(lo)))
            for e,c in q.items():out[e]+=v*c
            return
        for hi in ideals(a,lo):
            v=normalized_skew(B,lo,hi)
            s=sum(hi)-sum(lo)
            q={e:v*c for e,c in mul(p,power_interval(B,a,s)).items()}
            rec(a+1,hi,q)
    rec(1,zero,{zero:Fraction(1)})
    return clean(out)


def integrate_column(p,j):
    """Integrate y_1<=...<=y_j<=1 with y_i>=t_i for i<j."""
    q={e+(0,)*(j-1):c for e,c in p.items()}
    for i in range(j):
        out=defaultdict(Fraction)
        for e,c in q.items():
            k=e[i]+1;c/=k
            a=list(e);a[i]=0
            if i<j-1:a[i+1]+=k
            out[tuple(a)]+=c
            if j>1:
                a=list(e);a[i]=0;a[j+min(i,j-2)]+=k
                out[tuple(a)]-=c
        q=clean(out)
    return {e[j:]:c for e,c in q.items()}


def branching_depth(T):
    def rec(t,d):
        return max([d if len(t)>1 else 0]+[rec(c,d+1) for c in t])
    return rec(T,0)


def count(T):
    B=branching_depth(T)
    def n_cells(t,d):return d+sum(n_cells(c,d+1) for c in t)
    @lru_cache(None)
    def volume(t,j):
        if j==B+1:
            r=1;u=t
            while u:
                assert len(u)==1
                u=u[0];r+=1
            return leg_poly(B,r)
        p={(0,)*j:Fraction(1)}
        for c in t:p=mul(p,volume(c,j+1))
        return integrate_column(p,j)
    v=prod(volume(c,1)[()] for c in T)
    ans=v*factorial(n_cells(T,0))
    assert ans.denominator==1
    return int(ans)

if __name__=='__main__':
    from minimum_count import trees,count as direct
    import sys,time
    nmax=int(sys.argv[1]) if len(sys.argv)>1 else 9
    for n in range(1,nmax+1):
        t=time.monotonic()
        for T in trees(n):
            a=count(T);b=direct(T)
            assert a==b,(T,a,b)
        print(n,len(trees(n)),round(time.monotonic()-t,3),flush=True)
