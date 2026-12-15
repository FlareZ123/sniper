"""Exact regression checks for cross-label refinement theorems (Agent73)."""
from functools import lru_cache
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, factorial, isqrt

def mul(a,b,limit=None):
    n=len(a)+len(b)-1
    if limit is not None: n=min(n,limit+1)
    c=[0]*n
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:max(0,n-i)]):
                c[i+j]+=x*y
    return tuple(c)

@lru_cache(None)
def rising(s):
    out=(1,)
    for i in range(1,s+1): out=mul(out,(i,1))
    return out

@lru_cache(None)
def vertical(k,B,r):
    out=(1,)
    for p in range(1,k):
        out=mul(out,(p,-1) if B is None else (p*B,-(B+p)),r)
    return out

def aggregate(a,B,r):
    """Integer N!*B^q scaled truncated polynomial; B=None denotes infinity."""
    prefix=[0]
    for v in a: prefix.append(prefix[-1]+v)
    dp=[[(1,)]+[(0,)]*r]
    for j in range(1,len(a)+1):
        n=prefix[j]+j
        out=[[0]*(prefix[j]+1) for _ in range(r+1)]
        for i in range(j):
            k=j-i; s=prefix[j]-prefix[i]
            w=comb(n,s+k)
            z=vertical(k,B,r)
            h=rising(s)
            if i:
                shift=1
                if B is not None: w*=B
            else: shift=0
            for d,prev in enumerate(dp[i]):
                for e,v in enumerate(z):
                    if d+e+shift>r: break
                    if v:
                        row=out[d+e+shift]
                        for p,c in enumerate(mul(prev,h)):
                            row[p]+=w*v*c
        dp.append([tuple(x) for x in out])
    return dp[-1]

def es(x,d):
    a=[F(1)]+[F(0)]*d
    for w in x:
        for i in range(d,0,-1): a[i]+=w*a[i-1]
    return a[d]

def direct(a,B,r):
    """Independent literal cut-set enumeration, no prefix DP."""
    m=len(a); q=m-1; n=sum(a)+m
    out=[[F(0)]*(sum(a)+1) for _ in range(r+1)]
    for c in range(r+1):
        for C in combinations(range(1,m),c):
            bounds=(0,)+C+(m,)
            x=(1,); mass=F(factorial(n)); weights=[]
            for l,j in zip(bounds,bounds[1:]):
                s=sum(a[l:j]); k=j-l
                x=mul(x,rising(s)); mass*=F(factorial(k-1),factorial(s+k))
                weights.extend(F(1,p)+(F(0) if B is None else F(1,B)) for p in range(1,k))
            for d in range(r-c+1):
                scale=mass*es(weights,d)*(-1)**d
                if B is not None: scale*=B**q
                for i,v in enumerate(x): out[c+d][i]+=scale*v
    return [tuple(x) for x in out]

def harmonic(n):
    return sum((F(1,i) for i in range(1,n+1)),F(0))

def harmonic_conductor(m):
    h=harmonic((m+2)//3-1)
    numerator=9*(m-3)*h.denominator
    return (numerator+h.numerator-1)//h.numerator

def check_low():
    count=0; replay=0
    for m in range(2,8):
        q=m-1; r=min(q,2)
        for a in product(range(3),repeat=m):
            for B in (None,max(q,2*(q-1))):
                out=aggregate(a,B,r)
                assert all(x>=0 for row in out for x in row),(a,B,out)
                if m<=5:
                    assert out==direct(a,B,r),(a,B)
                    replay+=1
                if B is None:
                    for j in range(1,r+1):
                        lower=F(factorial(q),1)*es([F(1,p) for p in range(1,m)],j)
                        assert all(x>=lower*y for x,y in zip(out[j],rising(sum(a)))),(a,j)
                count+=1
    print("first two layers:",count,"profiles/caps; direct replays:",replay)
    count=0
    for m in range(4,11):
        q=m-1
        for a in product((1,2),repeat=m):
            caps=(None,harmonic_conductor(m)) if m>=7 else ((None,27) if m==6 else (None,))
            for B in caps:
                assert all(x>=0 for row in aggregate(a,B,3) for x in row),(a,B)
                count+=1
        for a in product((2,3),repeat=m):
            assert all(x>=0 for row in aggregate(a,9*q,3) for x in row),a
            count+=1
    print("third layer with harmonic finite conductors:",count,"profiles/caps")
    # Exploratory finite m=5 diagnostics only; the m>=7 long-block proof does not cover
    # the (2,2,1) three-block partition. q=4 and B=12 is tested, not proved.
    count=0
    for a in product(range(1,5), repeat=5):
        for B in (None, 12):
            assert all(x>=0 for row in aggregate(a,B,3) for x in row), (a,B)
            count+=1
    print("all-positive m=5 exploratory third layer:",count,"profiles/caps")
    # The m=6 theorem has the exceptional (2,2,2) partition and uses B>=27.
    count=0
    for a in product(range(1,5), repeat=6):
        assert all(x>=0 for row in aggregate(a,27,3) for x in row), (a,27)
        count+=1
    print("all-positive m=6 third layer:",count,"profiles/caps")

def M(s,t,u,v):
    return F(comb(s+t+u+v,s+u),comb(s+t,s)*comb(u+v,u))

def check_local():
    n=0
    for s,t in product(range(9),repeat=2):
        for u,v in product(range(1,9),repeat=2):
            x=M(s,t,u,v)
            assert x>=1+F(t*u,(s+1)*(v+1))+F(s*v,(t+1)*(u+1))
            if s+t:
                assert x>=1+min(F(u,v+1),F(v,u+1))
            if s*t:
                L=min(s,t)
                assert x>=1+F(L,L+1)
                assert 9*x*x>=min(s,t,u,v)
            if s>=u and t>=v:
                assert x>=1+F(2*u*v,(u+1)*(v+1))
            n+=1
    for k in range(2,150):
        assert sum((F(1,u)+F(1,k-u))*min(F(u,k-u+1),F(k-u,u+1))/2
                   for u in range(1,k))==F(k//2,k//2+1)
    for k in (64,96,128,256):
        a=tuple(1+(i%5==0) for i in range(k))
        for u in range(k//4,3*k//4+1):
            s=sum(a[:u]); t=sum(a[u:]); v=k-u
            x=M(s,t,u,v)
            assert 9*x*x>=min(s,t,u,v)
            for j in range(1,isqrt(min(s,t,u,v))//3+1):
                r=F(comb(s+t,s+j)*comb(k,u-j),comb(s+t,s)*comb(k,u))
                l=F(comb(s+t,s-j)*comb(k,u+j),comb(s+t,s)*comb(k,u))
                assert r*l>=F(5,9)
    for k in range(2,17):
        X=[F(1,i)+F(1,17) for i in range(1,k+1)]
        for i,w in enumerate(X):
            for j in range(k+1):
                b=i+1
                assert es(X[:i]+X[i+1:],j)>=(1-F(j,b))*es(X,j)
    print("local Vandermonde cases:",n,"plus telescoping, central pairs and deletion")
    # Explicit nonvacuous regime using H_q<=1+ceil(log_2(q)).
    m=2**32; R=8; h=m; H=33
    assert h>=16*R*R and h**3>=(27*m*R*(R*H+1))**2
    print("density theorem nonvacuous: m=2^32, h=m, R=8 (symbolic bound only)")

if __name__=="__main__":
    check_local()
    check_low()
    print("PASS refinement-layer exact regressions")
