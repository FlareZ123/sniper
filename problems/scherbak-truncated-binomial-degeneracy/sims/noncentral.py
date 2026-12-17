"""Finite cubic pure-power classification at any fixed rational lambda != 1."""
from fractions import Fraction
from math import gcd,isqrt
from functools import lru_cache

@lru_cache(maxsize=200000)
def factor(n):
    n=abs(n); f=[]; p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:n//=p;e+=1
            f.append((p,e))
        p=3 if p==2 else p+2
    if n>1:f.append((n,1))
    return tuple(f)

def divisors_prod(xs):
    f={}
    for x in xs:
        for p,e in factor(x):f[p]=f.get(p,0)+e
    ds=[1]
    for p,e in f.items():ds=[d*p**j for d in ds for j in range(e+1)]
    return ds

def classify(p,q):
    assert p>0 and q>0 and gcd(p,q)==1 and p!=q
    L=2*p+q; sols=set()
    for d in divisors_prod([L,L-3*q,L+3*q]):
        for D in [d,-d]:
            if (D+L)%q:continue
            k=(D+L)//q
            if k<=0:continue
            num=q**3*k*(k*k-9); den=27*p*(p+q)*D
            if num%den:continue
            H=num//den
            if H<3 or 3*H*p%q:continue
            T=3*H*p//q
            A=Fraction(H*p*(p+q),q*q)
            delta=36*(3*A+1)-3*k*k
            if delta.denominator!=1 or delta<0:continue
            delta=int(delta); s=isqrt(delta)
            if s*s!=delta or (k+s)%2:continue
            ys=[-k,(k-s)//2,(k+s)//2]
            # only middle negative root
            if not ys[1]<ys[0]<ys[2]:continue
            if any((y+T)%3 for y in ys):continue
            ds=tuple(sorted((y+T)//3+1 for y in ys))
            if ds[0]<=0 or len(set(ds))!=3:continue
            a,b,c=ds[::-1]; h=H-2; lam=Fraction(p,q)
            assert a+b+c-3==3*(h+2)*lam
            assert a*b+a*c+b*c-a-b-c+1==3*(h+1)*(h+2)*lam*lam
            assert a*b*c==h*(h+1)*(h+2)*lam**3
            sols.add((h,ds))
    return sorted(sols)

def bounded_numerator(lo,hi):
    n=0; found=[]
    for p in range(max(2,lo),hi+1):
        q=1
        while q<p and 16*q**3 < 2916*p:
            if gcd(p,q)==1:
                n+=1
                for h,ds in classify(p,q):
                    found.append((p,q,h,ds))
            q+=1
    return n,found


if __name__=='__main__':
    import sys,time
    lo,hi=map(int,sys.argv[1:]) if len(sys.argv)==3 else (2,10000)
    t=time.monotonic(); n,found=bounded_numerator(lo,hi)
    print(lo,hi,'tested',n,'fractions; solutions',len(found),'seconds',time.monotonic()-t)
    for solution in found: print('FOUND',solution)
    if (lo,hi)==(2,10000):
        assert n==556965 and not found
    elif (lo,hi) in {(2,3000),(3001,6500),(6501,10000)}:
        assert n=={(2,3000):111838,(3001,6500):201700,(6501,10000):243427}[(lo,hi)] and not found
