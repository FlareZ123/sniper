"""Weighted complete-bipartite detection polynomial modulo prime powers.
Standard-library exact arithmetic; no dependence on graph size after reduction.
"""
from math import comb
from functools import lru_cache
from itertools import product

def prime_power_data(j,p,a):
    assert j>=2 and p>=2 and a>=1
    d=2*j if p==2 and a>=2 else j
    q=p**(a-1)
    u=d;e=0
    while u%p==0:
        u//=p;e+=1
    if u==1:r=1
    else:
        r=1;t=p%u
        while t!=1:
            t=t*p%u;r+=1
    M=p**r-1
    return d,q,e,r,M

def digits(n,p,k):
    out=[]
    for _ in range(k):
        n,b=divmod(n,p);out.append(b)
    assert n==0
    return out

def compress(s,j,p,a):
    assert s>0
    d,q,e,r,M=prime_power_data(j,p,a)
    u,v=divmod(s,q)
    t,b=divmod(u,p**e)
    T=0 if t==0 else 1+(t-1)%M
    ns=[q*x for x in digits(b,p,e)+digits(T,p,r)]
    ns[0]+=v
    weights=[(pow(p,k,j), 1 if p!=2 or a==1 or k==0 else 0) for k in range(e+r)]
    return tuple((w,sign,n) for (w,sign),n in zip(weights,ns) if n)

def poly_add(A,B,mod):
    out=[0]*max(len(A),len(B))
    for i,x in enumerate(A):out[i]=x
    for i,x in enumerate(B):out[i]=(out[i]+x)%mod
    while out and not out[-1]:out.pop()
    return tuple(out)

def poly_scale_shift(A,c,shift,mod):
    if not c%mod or not A:return ()
    out=(0,)*shift+tuple(c*x%mod for x in A)
    while out and not out[-1]:out=out[:-1]
    return out

def connected_coeff_factory(mod):
    """Connected signed-subgraph sum, by odd/even counts on each shore."""
    @lru_cache(None)
    def all_edges(ao,ae,bo,be):
        if ao and bo:return 0
        return pow(2,(ao+ae)*(bo+be),mod)
    @lru_cache(None)
    def C(ao,ae,bo,be):
        n=(ao,ae,bo,be);total=sum(n)
        if total==0:return 0
        if total==1:return 1
        if not (ao+ae and bo+be):return 0
        anchor=next(i for i,x in enumerate(n) if x)
        ans=all_edges(*n)
        for k in product(*(range(x+1) for x in n)):
            if not k[anchor] or k==n:continue
            rem=tuple(x-y for x,y in zip(n,k))
            c=C(*k)
            if not c:continue
            mult=comb(n[anchor]-1,k[anchor]-1)
            for i in range(4):
                if i!=anchor:mult*=comb(n[i],k[i])
            ans=(ans-mult*c*all_edges(*rem))%mod
        return ans
    return C

def polynomial(L,R,j,mod):
    """Coefficients of sum_F sign(F) z^(#components-1), no isolated vertices.
    L,R are triples (residue, parity, multiplicity) of weighted vertices.
    Uses a connected-block recurrence; returns ascending coefficients.
    """
    weights=tuple(w for w,_,_ in L+R)
    signs=tuple(b for _,b,_ in L+R)
    start=tuple(n for _,_,n in L+R);l=len(L)
    C=connected_coeff_factory(mod)
    @lru_cache(None)
    def rec(n):
        A=sum(n[:l]);B=sum(n[l:])
        if A==0 and B==0:return (1,)
        if not A or not B:return ()
        anchor=next(i for i,x in enumerate(n[:l]) if x)
        ans=()
        for k in product(*(range(x+1) for x in n)):
            if not k[anchor] or not any(k[l:]):continue
            if (sum(k[i]*weights[i] for i in range(l))-sum(k[i]*weights[i] for i in range(l,len(n))))%j:continue
            ao=sum(k[i] for i in range(l) if signs[i]);ae=sum(k[:l])-ao
            bo=sum(k[i] for i in range(l,len(n)) if signs[i]);be=sum(k[l:])-bo
            c=C(ao,ae,bo,be)
            if not c:continue
            mult=comb(n[anchor]-1,k[anchor]-1)
            for i in range(len(n)):
                if i!=anchor:mult=mult*comb(n[i],k[i])%mod
            if not mult:continue
            rem=tuple(x-y for x,y in zip(n,k))
            ans=poly_add(ans,poly_scale_shift(rec(rem),c*mult,1,mod),mod)
        return ans
    P=rec(start)
    assert not P or P[0]==0
    return P[1:]

def reduced_poly(s,t,j,p,a=1):
    return polynomial(compress(s,j,p,a),compress(t,j,p,a),j,p**a)

def literal_poly(s,t,j,mod):
    return polynomial(((1,1,s),),((1,1,t),),j,mod)

def value(poly,z,mod):
    out=0
    for a in reversed(poly):out=(out*z+a)%mod
    return out

def direct_edges(L,R,j,mod):
    """Independent literal edge enumeration, for small weighted graphs."""
    L=[(w,b) for w,b,n in L for _ in range(n)]
    R=[(w,b) for w,b,n in R for _ in range(n)]
    n=len(L);m=len(R);N=n+m
    if n*m>22:raise ValueError('literal bound')
    out=[0]*min(n,m)
    for mask in range(1<<(n*m)):
        root=list(range(N));degree=[0]*N;sign=1
        def find(a):
            while root[a]!=a:a=root[a]
            return a
        for i in range(n):
            for j0 in range(m):
                if mask>>(i*m+j0)&1:
                    root[find(i)]=find(n+j0);degree[i]+=1;degree[n+j0]+=1
                    if L[i][1] and R[j0][1]:sign=-sign
        if not all(degree):continue
        sums={}
        for i,(w,b) in enumerate(L+R):
            a=find(i);sums[a]=sums.get(a,0)+(w if i<n else -w)
        if any(s%j for s in sums.values()):continue
        out[len(sums)-1]=(out[len(sums)-1]+sign)%mod
    while out and out[-1]==0:out.pop()
    return tuple(out)

if __name__=='__main__':
    import time
    start=time.monotonic();n=0
    # Small unweighted direct graphs, independent edge-level oracle.
    for p,a in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1)]:
        for j in range(2,8):
            for s,t in [(1,1),(1,3),(2,2),(2,3),(2,4),(3,3),(3,4),(4,4)]:
                expected=direct_edges(((1,1,s),),((1,1,t),),j,p**a)
                assert literal_poly(s,t,j,p**a)==expected,(p,a,j,s,t)
                got=reduced_poly(s,t,j,p,a)
                assert got==expected,(p,a,j,s,t,got,expected)
                n+=1
    print('literal edges',n,'seconds',round(time.monotonic()-start,2),flush=True)
    n=0
    for p,a in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1)]:
        for j in range(2,10):
            for s in range(1,13):
                t=s+j
                expected=literal_poly(s,t,j,p**a)
                got=reduced_poly(s,t,j,p,a)
                assert got==expected,(p,a,j,s,t,got,expected)
                n+=1
    print('literal unweighted recurrence',n,'seconds',round(time.monotonic()-start,2),flush=True)
    n=0
    for p,a in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(5,2)]:
        for j in range(2,41):
            d,q,e,r,M=prime_power_data(j,p,a);period=q*p**e*M
            for s in [q*p**e,q*p**e+1,q*p**e+10,10**40+3]:
                assert compress(s,j,p,a)==compress(s+period,j,p,a),(p,a,j,s)
                assert sum(w*k for w,b,k in compress(s,j,p,a))%j==s%j
                n+=1
    print('normal-form arithmetic',n,'seconds',round(time.monotonic()-start,2),flush=True)
