"""Exact necklace/Sturm scan. No floating point or third-party packages."""
from math import comb, gcd
from functools import reduce, lru_cache
from itertools import permutations
import argparse

def mobius(n):
    p=2; s=1
    while p*p<=n:
        if n%p==0:
            n//=p; s=-s
            if n%p==0:return 0
        p+=1
    return -s if n>1 else s

def divisors(n):return [d for d in range(1,n+1) if n%d==0]

def trim(p):
    while p and p[-1]==0:p.pop()
    return p

def rows(N):
    div=[[]]+[divisors(j) for j in range(1,N+1)]
    mu=[0]+[mobius(j) for j in range(1,N+1)]
    vals={(n,k):[] for n in range(3,N+1) for k in range(3,n+1)}
    for q in range(1,N+1):
        P=[q**j for j in range(N+1)]
        B=[0]+[sum(mu[d]*P[j//d] for d in div[j]) for j in range(1,N+1)]
        for k in range(3,N+1):
            b=[0]+[sum(B[d] for d in div[j] if d>=k) for j in range(1,N+1)]
            f=[1]+[0]*N
            for n in range(k,N+1):
                f[n],r=divmod(sum(b[j]*f[n-j] for j in range(k,n+1)),n)
                assert r==0
                if q<=n:vals[n,k].append(f[n])
    ans={}
    for (n,k),v in vals.items():
        c=[sum((-1)**j*comb(n+1,j)*v[i-j] for j in range(i+1)) for i in range(n)]
        assert c[0]==0 and all(t>=0 for t in c)
        ans[n,k]=tuple(trim(c[1:]))
    return ans

def direct(n,k):
    c=[0]*n
    for p in permutations(range(n)):
        allowed=True
        for i in range(n):
            x=i
            for j in range(1,k):
                x=p[x]
                if x==i:
                    allowed=False;break
            if not allowed:break
        if allowed:c[sum(p[i]>p[i+1] for i in range(n-1))]+=1
    return tuple(trim(c[1:]))

def primitive(p):
    g=reduce(gcd,p,0)
    return [v//g for v in p] if g>1 else list(p)

def rem(a,b):
    # Positive multiple of exact rational remainder; gcd normalization
    # never changes the signs.
    a=list(a)
    while a and len(a)>=len(b):
        d=len(a)-len(b); x=a[-1]; y=b[-1]
        if y<0:x=-x;y=-y
        a=[y*t for t in a]
        for j,v in enumerate(b):a[j+d]-=x*v
        a=primitive(trim(a))
    return a

@lru_cache(maxsize=None)
def weak_interlaces(f,g):
    # f and g positive-leading, degrees m and m+1.
    # Known rowwise real-rootedness handles the common factor at termination.
    if len(g)!=len(f)+1:return False
    a,b=primitive(g),primitive(f)
    while b:
        c=[-x for x in rem(a,b)]
        if not c:return True
        if len(c)!=len(b)-1 or c[-1]<0:return False
        a,b=b,c
    return True

def eulerian(N):
    a=[1];out={1:tuple(a)}
    for n in range(1,N):
        b=[0]*(n+1)
        for i,v in enumerate(a):b[i]+=(i+1)*v;b[i+1]+=(n-i)*v
        a=b;out[n+1]=tuple(a)
    return out

def main(N):
    a=rows(N); E=eulerian(N)
    assert a[5,4]==(6,12,6) and a[6,4]==(9,53,47,11)
    for n in range(3,min(8,N)+1):
        for k in range(3,n+1):
            assert direct(n,k)==a[n,k],(n,k)
    consec=[]; counts=0; others=[]; cn=0
    for (n,k),p in a.items():
        if (n+1,k) in a:
            counts+=1
            if not weak_interlaces(p,a[n+1,k]):consec.append((n,k))
        if n>=6:
            cn+=1
            if not weak_interlaces(p,E[n-1]):others.append((n,k))
    print("N",N,"consecutive pairs",counts,"failures",consec,flush=True)
    print("Eulerian pairs",cn,"failures",others,flush=True)
    assert consec==[(5,4),(5,5)] and not others
    print("PASS exact positive Sturm-chain certificates and direct permutation cross-check",flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--N",type=int,default=40)
    main(p.parse_args().N)
