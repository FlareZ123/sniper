from math import gcd,isqrt
from functools import lru_cache
from collections import Counter

def F(m): return 1+(m+1)**2//4

def invF(x):
    if x<1: return -1
    n=max(0,isqrt(4*x)-1)
    while F(n)>x: n-=1
    while F(n+1)<=x: n+=1
    return n

@lru_cache(None)
def divisors(n):
    return sorted({d for i in range(1,isqrt(n)+1) if n%i==0 for d in (i,n//i)})

@lru_cache(None)
def oddprimes(n):
    return [d for d in divisors(n) if d>2 and len(divisors(d))==2]

def Z(c,L):
    j,s=divmod(c,L)
    return 1+(L-s)*(F(j)-1)+s*(F(j+1)-1)

@lru_cache(None)
def lift_rows(m,M,R,p):
    rows=[]
    for h in divisors(M):
        if h==M or h%p: continue
        r=M//h
        t=max(2 if h%2==0 else 1,R//gcd(R,r))
        if h%t: continue
        L=h//t
        for a in range(min(L-1,invF(h-1),invF((F(m)-1)//r))+1):
            v=max(F(a),h-L)
            rows.append((h,r,L,a,v))
    return rows

def forbidden(m,M,R,p,d):
    for h,r,L,a,v in lift_rows(m,M,R,p):
        c=max(0,m-a-d)
        z=Z(c,L)
        if z<r and h*z+(r-z)*v<F(m): return False
    return True

def budget(m,M,R,p):
    lo,hi=-1,m+1
    while hi-lo>1:
        d=(hi+lo)//2
        if forbidden(m,M,R,p,d):lo=d
        else:hi=d
    return lo

def topK(n,L,K):
    if L==0: return 0
    a,r=divmod(n,L)
    marg=[(v,c) for j in range(1,(a+1)//2+1) for v,c in ((a-2*j+1,L-r),(a+2-2*j,r)) if v>0 and c]
    result=0
    for v,c in sorted(marg,reverse=True):
        k=min(K,c); result+=v*k; K-=k
        if not K: break
    return result

def pmass(n,k):return k*(n-k)

def maxmass(n,K): return pmass(n,min(n//2,K))

def two_mass(n,s,K):
    return max((pmass(n,k)+maxmass(s,K-k) for k in range(1,min(n//2,K-1)+1) if s>=2),default=0)

def max_two(n,s,K):
    return max((pmass(n,k)+maxmass(s,K-k) for k in range(min(n//2,K)+1)),default=0)

def bounds(m,M,R):
    b=budget(m,M,R,2)
    out=[]
    for p in oddprimes(M//R):
        vp=budget(m,M,R,p)
        K=min(b,vp)//2
        if K<=0:continue
        L=M//(R*p)
        capold=p
        # A94 internal difference and triple-intersection threshold.
        for n in range(2,min(p,m)+1):
            if b>=4 and n>=max(2*p//3+1,(p+5)//2) and maxmass(n,vp//2)>=p-1:
                capold=n-1;break
        Kr=min(vp//2,(b-2)//2)
        capnew=capold
        for n in range(2,min(p,m)+1):
            if maxmass(n,K)>=p or (Kr>0 and n>=2 and maxmass(n-2,Kr)>=p-1):
                capnew=min(capnew,n-1);break
        # A94 cross-bin threshold if a second bin has >p/2 points.
        # New two-bin test, uniform in every pair of occupied projected bins.
        old=max(n+(L-1)*min(n, p//2 if b>=4 and n>2*p//3 and maxmass(n,vp//2)>=p-1 else n) for n in range(1,min(capold,m)+1))
        Kr=min(vp//2,(b-2)//2)
        new=0
        for n in range(1,min(capnew,m)+1):
            lo,hi=1,min(n,p//2 if b>=4 and n>2*p//3 and maxmass(n,vp//2)>=p-1 else n)+1
            while hi-lo>1:
                s=(lo+hi)//2
                valid=two_mass(n,s,K)<p
                if Kr>0:
                    if n>=2 and max_two(n-2,s,Kr)>=p-1: valid=False
                    if s>=2 and max_two(n,s-2,Kr)>=p-1: valid=False
                if valid:lo=s
                else:hi=s
            new=max(new,n+(L-1)*lo)
        # Global balanced top-K and p-1 excess bound.
        if topK(m,L,K)>=p: new=min(new,m-1)
        if K>=p: new=min(new,L+p-1)
        # A disjoint reserve pair always exists if m>L. The remaining
        # projected bin counts, with zeros allowed, are bounded by balanced top-K'.
        Kr=min(vp//2,(b-2)//2)
        if m>L and Kr>0 and topK(m-2,L,Kr)>=p-1:new=min(new,m-1)
        # If p=3 and a reserve and two selections can be made from separate
        # pairs, the only exceptions have total excess at most two.
        if p==3 and Kr>=2:new=min(new,L+2)
        out.append((p,b,vp,K,old,new,capold,capnew))
    return out

def run():
    for R,mmax in [(2,63),(4,121)]:
        counts=Counter();examples=[]; strict=[]
        for m in range(2,mmax+1):
            for M in range(max(F(m-1)+1,R*(m+1)), (F(m)-1)*R//(R-1)+1):
                if M%R:continue
                counts['profiles']+=1
                res=bounds(m,M,R)
                if not res:continue
                counts['tested']+=1
                if any(old<m for p,b,vp,K,old,new,co,cn in res):counts['old']+=1;continue
                if any(cn<co for p,b,vp,K,old,new,co,cn in res):counts['strict_single']+=1
                if any(new<old for p,b,vp,K,old,new,co,cn in res):
                    counts['strict_global']+=1
                    if len(strict)<6:strict.append((m,M,res))
                if any(new<m for p,b,vp,K,old,new,co,cn in res):
                    counts['new_excluded']+=1
                    if len(examples)<10:examples.append((m,M,res))
                else:counts['max_m_not_excluded']=max(counts['max_m_not_excluded'],m)
        assert counts['profiles']=={2:11670,4:13660}[R]
        assert counts['old']=={2:0,4:46}[R]
        assert counts['new_excluded']=={2:57,4:10463}[R]
        print('R',R,dict(counts));print('new examples',examples);print('strict examples',strict)

if __name__=='__main__':run()
