#!/usr/bin/env python3
"""Independent exact checks of ERZ high/low/core joint enumeration.
No author code or Dyck encoding used on permutation side.
"""
from collections import Counter
from functools import lru_cache
from itertools import permutations, combinations
from math import comb, factorial

# Coordinates (red count, high left-big-ascent count, low count).
def add(*ps):
    z=Counter()
    for p in ps: z.update(p)
    return z

def mul(p,q,limit):
    z=Counter()
    for (a,b,c),v in p.items():
        for (d,e,f),w in q.items():
            if a+d<=limit: z[a+d,b+e,c+f]+=v*w
    return z

def joint_formula(N):
    one=Counter({(0,0,0):1})
    low=Counter({(0,0,1):1})
    A=Counter({(p,1,0):1 for p in range(1,N+1)})
    A2=mul(A,A,N)
    P=add(A,A2)
    H=add(one,A,A,mul(low,A,N),A2,A2)
    C=mul(add(one,A),add(low,A),N)
    @lru_cache(None)
    def power(name,n):
        if n==0:return one
        return mul({'P':P,'H':H,'C':C}[name],power(name,n-1),N)
    out=Counter({(n,0,0,n,n):1 for n in range(N+1)}) # (n,h,l,p,r)
    for m in range(1,N+1):
        for b in range((m-1)//2+1):
            u=m-2*b-1
            trees=factorial(m-1)//(factorial(b+1)*factorial(b)*factorial(u))
            poly=mul(mul(power('P',b+1),power('H',u),N),power('C',b),N)
            for (p,h,l),v in poly.items():
                for r in range(N-m-p+1): out[m+p+r,h,l,p+r,r]+=trees*v
    return out

def avoiders_321(N):
    level=[()]
    for n in range(N+1):
        yield n,level
        if n==N:break
        nxt=[]
        for s in level:
            # Inserting largest is legal iff suffix is increasing.
            k=len(s)
            while k>0 and (k==len(s) or s[k-1]<s[k]): k-=1
            nxt.extend(s[:i]+(n+1,)+s[i:] for i in range(k,len(s)+1))
        level=nxt

def direct(N):
    out=Counter()
    for n,ss in avoiders_321(N):
        assert len(ss)==comb(2*n,n)//(n+1)
        for s in ss:
            r=0
            while r<n and s[r]==r+1:r+=1
            p=sum(x>=i for i,x in enumerate(s,1))
            h=l=0
            prev=0
            for i,x in enumerate(s,1):
                if x>prev+1:
                    if x>=i:h+=1
                    else:l+=1
                prev=x
            out[n,h,l,p,r]+=1
    return out

def large_sets_check(N=8):
    allp=list(permutations((1,2,3)))
    patindex={p:i for i,p in enumerate(allp)}
    actual=Counter()
    for n in range(N+1):
        for s in permutations(range(1,n+1)):
            mask=0
            for a,b,c in combinations(s,3):
                v=(a,b,c); p=tuple(1+sum(y<x for y in v) for x in v)
                mask |= 1<<patindex[p]
                if mask.bit_count()>3:break
            if mask.bit_count()>3:continue
            k=sum(a>b+1 for a,b in zip(s,s[1:]))
            for S in range(64):
                if S.bit_count()<=3 and mask&S==mask:actual[n,S,k]+=1
    # independent all-size templates evaluated directly, rather than copying histogram table
    def transforms(s):
        n=len(s)
        R=s[::-1]; C=tuple(n+1-x for x in s); RC=C[::-1]
        I=lambda w:tuple(w.index(i)+1 for i in range(1,n+1))
        return [s,R,C,RC,I(s),I(R),I(C),I(RC)]
    def tiles(n):
        if n==0:yield ()
        if n>=1:
            for t in tiles(n-1):yield (1,)+tuple(x+1 for x in t)
        if n>=2:
            for t in tiles(n-2):yield (2,1)+tuple(x+2 for x in t)
    expected=Counter()
    for n in range(N+1):
        if n<=4:
            candidates=set(permutations(range(1,n+1)))
        else:
            candidates=set()
            for s in tiles(n):candidates.update(transforms(s))
            for x in range(1,n+1):
                w=tuple(i for i in range(1,n+1) if i!=x)+(x,)
                v=tuple(range(1,x))+tuple(range(n,x-1,-1))
                z=tuple(range(x,n+1))+tuple(range(1,x))
                for s in (w,v,z):candidates.update(transforms(s))
        for s in candidates:
            mask=0
            for a,b,c in combinations(s,3):
                v=(a,b,c); p=tuple(1+sum(y<x for y in v) for x in v)
                mask|=1<<patindex[p]
            if mask.bit_count()>3:continue
            k=sum(a>b+1 for a,b in zip(s,s[1:]))
            for S in range(64):
                if S.bit_count()<=3 and mask&S==mask:expected[n,S,k]+=1
    assert actual==expected,(actual-expected,expected-actual)
    return len(actual),42*(N+1)

if __name__=='__main__':
    N=10
    x=joint_formula(N); y=direct(N)
    assert x==y,(x-y,y-x)
    # Leading fixed prefix r means peel r positions; ordinary count is h+l-[r=0].
    for n in range(1,N+1):
        for k in range(n):
            nar=lambda m:comb(m-1,k)*comb(m,k)//(k+1) if m>=1 and k<m else int(m==0 and k==0)
            assert sum(v for (nn,h,l,p,r),v in y.items() if nn==n and h+l==k)==nar(n)
            for r in range(n):
                assert sum(v for (nn,h,l,p,rr),v in y.items() if nn==n and h+l==k and rr==r)==nar(n-r)-nar(n-r-1)
    print('joint coefficient cells:',len(y),'permutations:',sum(y.values()))
    print('larger sets:',large_sets_check())
