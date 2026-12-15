"""Exact small-system tests of the systematic moment kernel and duality."""
from itertools import product
from math import comb
from functools import lru_cache

ZERO=(0,0);ONE=(1,0);I=(0,1)
IP=[ONE,I,(-1,0),(0,-1)]
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,s):return (a[0]*s,a[1]*s)
def conj(a):return (a[0],-a[1])
def pw(a,n):
    z=ONE
    while n:
        if n&1:z=mul(z,a)
        a=mul(a,a);n//=2
    return z

def gs(w,eps,ts):
    q=sum(e*((w>>j)&1) for j,e in enumerate(eps))
    z=IP[q%4]
    for j,t in enumerate(ts):z=scale(z,1+(-t if (w>>j)&1 else t))
    return z

@lru_cache(None)
def subs(l):
    levels=[{frozenset({0})}]
    for d in range(l):
        nex=set()
        for U in levels[-1]:
            for v in range(1,1<<l):
                if v not in U:nex.add(U|frozenset(w^v for w in U))
        levels.append(nex)
    return [U for level in levels for U in level]

def kernel(k,m,eps,ts,nonzero):
    ell=len(eps);sums={};span={};ans=ZERO
    for U in subs(ell):
        gu=ZERO;support=0
        for w in U:
            gu=add(gu,gs(w,eps,ts));support|=w
        sums[U]=gu
        z=pw(gu,k)
        for V,v in span.items():
            if V<U:z=sub(z,v)
        span[U]=z
        if nonzero and support!=(1<<ell)-1:continue
        if z==ZERO:continue
        assert len(U)<=1<<k
        term=mul(z,pw(gu,m))
        ans=add(ans,scale(term,(1<<(k*m))//len(U)**m))
    return ans

def f_eval(k,m,cols,eps,t,nonzero):
    z=ZERO
    for u in range(int(nonzero),1<<k):
        w=u.bit_count()+sum((u&v).bit_count()&1 for v in cols)
        v=IP[(eps*w)%4]
        v=scale(v,(1+t)**(k+m-w)*(1-t)**w)
        z=add(z,v)
    return z

def brute(k,m,eps,ts,nonzero):
    z=ZERO
    for cols in product(range(1<<k),repeat=m):
        p=ONE
        for e,t in zip(eps,ts):p=mul(p,f_eval(k,m,cols,e,t,nonzero))
        z=add(z,p)
    return z

def f_coeff(k,m,cols):
    n=k+m;out=[ZERO]*(n+1)
    for u in range(1<<k):
        w=u.bit_count()+sum((u&v).bit_count()&1 for v in cols)
        for j in range(n+1):
            v=sum((-1)**a*comb(w,a)*comb(n-w,j-a) for a in range(max(0,j-n+w),min(w,j)+1))
            out[j]=add(out[j],scale(IP[w%4],v))
    return out

def dual_check(k,m,cols):
    n=k+m
    transpose=[sum(((cols[j]>>i)&1)<<j for j in range(m)) for i in range(k)]
    f=f_coeff(k,m,cols);g=f_coeff(m,k,transpose)
    pref=pw((1,1),n)
    for j in range(n+1):
        assert scale(f[j],1<<m)==mul(pref,mul(conj(g[j]),IP[(-j)%4]))

def singular_spaces(h):
    l=2*h;eps=[1]*h+[-1]*h
    sing=[v for v in range(1,1<<l) if sum(e*((v>>j)&1) for j,e in enumerate(eps))%4==0]
    lev={frozenset({0})}
    for d in range(h):
        nex=set()
        for U in lev:
            for v in sing:
                if v not in U and all((v&w).bit_count()%2==0 for w in U):nex.add(U|frozenset(w^v for w in U))
        lev=nex
    return lev

if __name__=='__main__':
    tests=[((1,), (2,)), ((-1,), (0,)), ((1,-1),(1,-2)), ((1,1), (0,2)), ((1,-1,1),(-1,2,0)), ((1,1,-1,-1),(2,-2,1,-1)), ((1,1,1,-1),(0,0,0,0))]
    ct=0
    for k in range(1,4):
        for m in range(4):
            for eps,ts in tests:
                for nonzero in (False,True):
                    assert kernel(k,m,eps,ts,nonzero)==brute(k,m,eps,ts,nonzero),(k,m,eps,ts,nonzero)
                    ct+=1
    print('Exact kernel identities:',ct,flush=True)
    ct=0
    for k in range(1,4):
        for m in range(1,4):
            for cols in product(range(1<<k),repeat=m):dual_check(k,m,cols);ct+=1
    print('Exact transformed MacWilliams identities:',ct,flush=True)
    count=1
    for h in range(1,5):
        if h>=2:count*=1+2**(h-2)
        ss=singular_spaces(h)
        assert len(ss)==count
        print('Balanced self-dual zero-quadratic subspaces',2*h,len(ss),flush=True)
