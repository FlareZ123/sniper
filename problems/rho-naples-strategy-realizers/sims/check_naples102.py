"""Independent exact tests for exchange minimality, inverse prefix-state DP,
   and the rectangular signed-outcome product theorem. Python standard library."""
from itertools import product
from functools import lru_cache
from collections import Counter
from math import prod


def rank(a, r, z):
    if z <= a:
        return a-z if a-z <= r else None
    return r+z-a


def choose(H, a, r):
    # literal search, independent of rank()
    return next((z for z in (*range(a,max(0,a-r-1),-1),*range(a+1,H.bit_length()+1)) if H & (1<<(z-1))),0)


def trace(a,r,m=None):
    H=(1<<(len(a) if m is None else m))-1
    p=[]
    for ai,ri in zip(a,r):
        x=choose(H,ai,ri)
        if not x:return None
        p.append(x);H^=1<<(x-1)
    return tuple(p)


def canonical(a,m=None):
    n=len(a)
    def go(i,H,c):
        if i==n:
            yield tuple(c);return
        x=a[i];b=1<<(x-1)
        if H&b:
            yield from go(i+1,H^b,c+[0]);return
        L=H&(b-1);R=H&~(b-1)
        if L:
            p=L.bit_length();yield from go(i+1,H^(1<<(p-1)),c+[x-p])
        if R:
            yield from go(i+1,H^(R&-R),c+[0])
    return go(0,(1<<(n if m is None else m))-1,[])


def defect_minimal(a,c):
    n=len(a);H=(1<<n)-1;p=[];s=[]
    for ai,ri in zip(a,c):
        x=choose(H,ai,ri)
        assert x
        H^=1<<(x-1);p.append(x);s.append(choose(H,ai,ri))
    def survives(i):
        # In a canonical vector decrement removes the selected left spot.
        x,y=p[i],s[i]
        if not y:return False
        for k in range(i+1,n):
            v=p[k] if p[k]!=y else s[k]
            rx=rank(a[k],c[k],x);rv=rank(a[k],c[k],v) if v else None
            q=x if rx is not None and (rv is None or rx<rv) else v
            if not q:return False
            if p[k]==y:
                if q==x:return True
                y=q
            elif q==x:x=p[k]
        raise AssertionError('distinct holes after full parking')
    return all(not survives(i) for i in range(n) if c[i])


def literal_minimal(a,c):
    return all(trace(a,c[:i]+(c[i]-1,)+c[i+1:]) is None for i in range(len(a)) if c[i])


def inverse_count(n,M,F):
    R=tuple(M)+tuple(F);m=len(M);full=(1<<n)-1
    @lru_cache(None)
    def go(i,H):
        if i==n:return int(all(x==-1 for x in H[m:]))
        ans=0
        for a in range(1,n+1):
            J=[]
            for k,(h,r) in enumerate(zip(H,R)):
                if h==-1:J.append(-1);continue
                p=choose(h,a,r[i])
                if p:J.append(h^(1<<(p-1)))
                elif k<m:break
                else:J.append(-1)
            else:ans+=go(i+1,tuple(J))
        return ans
    return go(0,(full,)*len(R))


def main():
    total=0
    for n in range(1,7):
        cnum=mins=0
        for a in product(range(1,n+1),repeat=n):
            C=list(canonical(a));assert len(C)==len(set(C))
            for c in C:
                m=defect_minimal(a,c);assert m==literal_minimal(a,c),(a,c)
                mins+=m;cnum+=1
        total+=cnum;print('defect',n,cnum,mins,flush=True)
    print('defect total',total,flush=True)
    # All actual signed patterns, including rectangular streets.
    for m in range(1,7):
        for n in range(1,m+1):
            cnt=Counter()
            for a in product(range(1,m+1),repeat=n):
                for r in canonical(a,m):
                    p=trace(a,r,m)
                    assert p is not None
                    sign=tuple((u>v)-(u<v) for u,v in zip(p,a))
                    cnt[sign]+=1
            for sign in product((-1,0,1),repeat=n):
                expected=(m+1-n)*int(sign[0]==0)*prod(i-1 if s else m+2-i for i,s in enumerate(sign[1:],2))
                assert cnt[sign]==expected,(m,n,sign,cnt[sign],expected)
            print('signed',m,n,sum(cnt.values()),flush=True)
    # Exhaust every up-set for n<=4, including impossible empty set.
    # Generate via each subset of strategy lattice for n<=3 and antichains
    # via recursion for n=4 (24 elements, 490 antichains).
    for n in range(1,5):
        R=list(product(*(range(i) for i in range(1,n+1))))
        N=len(R);le=lambda x,y:all(a<=b for a,b in zip(x,y))
        U=[sum(1<<j for j,y in enumerate(R) if le(x,y)) for x in R]
        D=[sum(1<<j for j,y in enumerate(R) if le(y,x)) for x in R]
        counts={}
        for a in product(range(1,n+1),repeat=n):
            mask=sum(1<<i for i,r in enumerate(R) if trace(a,r) is not None)
            counts[mask]=counts.get(mask,0)+1
        def antichains(i,S):
            if i==N:
                yield S;return
            yield from antichains(i+1,S)
            if all(not ((U[i]|D[i])>>j&1) for j in S):yield from antichains(i+1,S+[i])
        k=0
        for I in antichains(0,[]):
            mask=0
            for i in I:mask|=U[i]
            F=[j for j in range(N) if not (mask>>j&1) and U[j]&~mask==1<<j]
            z=inverse_count(n,[R[i] for i in I],[R[j] for j in F]);assert z==counts.get(mask,0),(n,I,F,z,counts.get(mask,0));k+=1
        print('inverse',n,k,len(counts),flush=True)

if __name__=='__main__':main()
