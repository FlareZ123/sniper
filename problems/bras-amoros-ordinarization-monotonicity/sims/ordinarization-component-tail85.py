"""Exact all-genus component-absorption certificates. Python 3, stdlib only."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb, factorial

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def newton(values):
    out=[]
    while values:
        out.append(values[0]); values=[b-a for a,b in zip(values,values[1:])]
    return out

@lru_cache(None)
def pattern_bound(c,e):
    # Ordered global predecessor ranks, strictly increasing maxima.
    out=0
    for maxima0 in combinations(range(1,e),c-1):
        maxima=maxima0+(e,)
        def visit(i,j0,sets,used):
            nonlocal out
            if i==c:
                if used!=(1<<e)-1: return
                reach=sets[0][1]; seen=1
                while True:
                    old=seen
                    for k,(_,s) in enumerate(sets):
                        if not (seen>>k&1) and s&reach:
                            seen|=1<<k; reach|=s
                    if seen==old: break
                if seen!=(1<<c)-1: return
                out+=sum(C(1+max(j for j,s in sets if s>>t&1),2) for t in range(e))
                return
            m=maxima[i]
            for j in range(j0,m+1):
                for sub in combinations(range(m-1),j-1):
                    s=(1<<(m-1))|sum(1<<t for t in sub)
                    visit(i+1,j,sets+[(j,s)],used|s)
        visit(0,1,[],0)
    return out

@lru_cache(None)
def B(c,e):
    if c==1: return e*e*(e+1)//2
    if c+e<=11 and e<=7: return pattern_bound(c,e)
    # Root at any invalid offset; ordered rooted spanning tree, at most
    # e(e-1) choices per edge. Catalan counts ordered rooted tree shapes.
    return sum(j*j*(j+1)//2 for j in range(1,e+1))*(C(2*c-2,c-1)//c)*(e*(e-1))**(c-1)

@lru_cache(None)
def H(r,M):
    return C(M,r-1)-sum(B(c,e)*C(M+1-e,r-c-e)
        for c in range(1,r//2+1) for e in range(c,r-c+1))

def term(r,t,a,exceptional=False):
    n=r-t; out=0
    for m in range(n+1):
        w=1 if n==m==0 else C(n-1,m-1)
        w1=C(n-2,m-1)
        T=C(a-1,m)*w; M=a-m-1
        Ug=C(M+r-2,r-1); diff=C(M+r-2,r)
        R=2*C(a-2,m-1)*(w+2*w1)+2*(a-1)*C(a-3,m-2)*w1
        out+=2*T*diff if exceptional else 2*T*Ug+R*diff
    return out

@lru_cache(None)
def coeffs(r,t):
    n=r-t; a0=n+2; d=n+r-1
    cs=newton([term(r,t,a0+i) for i in range(d+1)])
    es=newton([term(r,t,a0+i,True) for i in range(d+2)])
    assert min(cs)>=0 and min(es)>=0
    return a0,(0,*cs),tuple(es)

@lru_cache(None)
def scale(d,q):
    den=q**d*factorial(d)
    return den,tuple(den//(q**i*factorial(i)) for i in range(d+1))

def eval_newton(cs,p,q):
    # Sum cs[i]*binom(p/q,i) with one exact common denominator.
    d=len(cs)-1; assert p>=q*(d-1)
    den,mults=scale(d,q); prod=1; total=cs[0]*den
    for i in range(1,d+1):
        prod*=p-q*(i-1)
        total+=cs[i]*prod*mults[i]
    return F(total,den)

def U(r,g):
    ans=F(0)
    for t in range(2,r+1):
        a0,sc,ec=coeffs(r,t)
        # S(g/t)-S(g/(t+1)-1), plus all possible exceptional points.
        ans+=eval_newton(sc,g-t*(a0-1),t)
        ans-=eval_newton(sc,g-(t+1)*a0,t+1)
        ans+=eval_newton(ec,g+1-(t+1)*a0,t+1)
    return ans

def sum_poly(f,lo,hi,d):
    n=hi-lo+1
    if n<=0: return 0
    ds=newton([f(lo+i) for i in range(min(n,d+1))])
    return sum(c*C(n,i+1) for i,c in enumerate(ds))

def L(r,g):
    f,b=divmod(r*(r+3),4); assert b in (0,2)
    return sum_poly(lambda a:C(g-a,r-1)*(H(r,a-f-(b==2))+H(r,a-f)),
                    g//2+1,g-r+1,2*r-2)

def verify(r,g0):
    m0=g0//2+1-C(r+1,2); assert m0>=r
    h=newton([H(r,m0+i) for i in range(r)])
    assert min(h)>=0, (r,g0,h)
    for t in range(2,r+1):
        a0,sc,ec=coeffs(r,t)
        assert g0>=(t+1)*(a0+len(sc)-2)
        assert g0+1>=(t+1)*(a0+len(ec)-2)
    rows=[newton([L(r,g0+i+2*j)-U(r,g0+i+2*j) for j in range(2*r)]) for i in range(2)]
    assert all(v>0 for row in rows for v in row),(r,g0)
    # Independent evaluation beyond the interpolation nodes (sanity check,
    # polynomial degree is proved in the manuscript).
    for i,row in enumerate(rows):
        j=2*r+2; assert sum(v*C(j,k) for k,v in enumerate(row))==L(r,g0+i+2*j)-U(r,g0+i+2*j)
    print(f'PASS r={r}, g0={g0}, {4*r} positive Newton coefficients',flush=True)

if __name__=='__main__':
    # Check pattern census on small cases independently of final inequality.
    assert [(c,e,pattern_bound(c,e)) for c,e in [(2,2),(2,3),(3,3),(3,4),(4,4)]]==[(2,2,6),(2,3,72),(3,3,54),(3,4,1144),(4,4,706)]
    for r in range(8,25):
        verify(r,{8:137,9:177,10:223,11:276}.get(r,3*r*r))
