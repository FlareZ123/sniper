"""Exact diagnostics for disjoint-block/singleton Gaussian inequalities."""
from functools import lru_cache
from random import Random
from math import comb

def mul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): p[i+j]+=x*y
    return tuple(p)

@lru_cache(None)
def G(n,k):
    if k<0 or k>n: return (0,)
    if k==0 or k==n: return (1,)
    if k>n-k: return G(n,n-k)
    a,b=G(n-1,k),G(n-1,k-1)
    p=[0]*(k*(n-k)+1)
    for i,v in enumerate(a): p[i]+=v
    for i,v in enumerate(b): p[n-k+i]+=v
    return tuple(p)

def products(x,y,N,blocks,c):
    def p(z):
        a=(1,)
        for C,k in blocks: a=mul(a,G(z+C,k))
        for t in c: a=mul(a,(1,)*(z+t))
        return a
    return mul(p(x),G(N,y)),mul(p(y),G(N,x))

def check(x,y,N,blocks,c):
    L,R=products(x,y,N,blocks,c)
    K=sum(k for _,k in blocks)+len(c)
    gap=(y-x)*(N-x-y-K)
    assert len(L)-len(R)==gap
    for h in range(gap+1):
        assert all(L[i+h]>=v for i,v in enumerate(R)),(x,y,N,blocks,c,h)
    occupied=[j for C,k in blocks for j in range(C-k+1,C+1)]
    assert (L==R)==(gap==0 and sorted(occupied+list(c))==list(range(1,K+1)))
    return gap+1

def main():
    rng=Random(2595); fixed=0; mixed=0; uniform=0; shifts=0; scalar=0
    for _ in range(260):
        blocks=[]; end=0
        for _ in range(rng.randrange(0,4)):
            k=rng.randrange(1,5); end+=k+rng.randrange(0,4); blocks.append((end,k))
        x=rng.randrange(0,4); y=x+rng.randrange(1,5)
        N=x+y+sum(k for _,k in blocks)+rng.randrange(0,3)
        shifts+=check(x,y,N,blocks,()); fixed+=1
        occupied={j for C,k in blocks for j in range(C-k+1,C+1)}
        m=rng.randrange(1,5); c=[]; j=0
        while len(c)<m:
            j+=1
            if j not in occupied: c.append(j)
        for _ in range(8):
            i=rng.randrange(m)
            if rng.randrange(2): c[i]+=rng.randrange(0,4)
            else:
                j=rng.randrange(m)
                if c[i]+1<c[j]: c[i]+=1; c[j]-=1
        N+=m
        shifts+=check(x,y,N,blocks,tuple(sorted(c)));mixed+=1
    for k in range(1,9):
        for m in range(1,9):
            K=k+m; T=(K*K+k*k+m+2*K-1)//(2*K)
            for ell in (T,T+1):
                for x in range(3):
                    for d in (1,2,4):
                        y=x+d; N=x+y+K
                        shifts+=check(x,y,N,((ell,k),),(ell,)*m);uniform+=1
                        L,R=products(x,y,N,((ell,k),),(ell,)*m)
                        dif=[a-b for a,b in zip(L,R)]
                        assert next(i for i,v in enumerate(dif) if v)==x+1 and dif[x+1]==1
            ell=T-1; r=max(k,ell)+2
            while True:
                num=(r+K-ell)*(r-k)*(r-1)**m
                den=r**(m+1)*(r-ell)
                if num<den: break
                r*=2
            a=r-1; b=r; N=a+b+K-2*ell
            assert comb(a,k)*a**m*comb(N,b-ell)<comb(b,k)*b**m*comb(N,a-ell)
            scalar+=1
    print(f'PASS fixed={fixed}, mixed={mixed}, uniform={uniform}, shifts={shifts}, scalar={scalar}')
if __name__=='__main__': main()
