#!/usr/bin/env python3
"""Exact degree-bounded cyclotomic census, leaf filters, and cobipartite exclusion."""
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb, gcd

N=18

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): c[i+j]+=u*v
    return tuple(c)

def div_monic(a,b):
    a=list(a);q=[0]*(len(a)-len(b)+1)
    assert b[-1]==1 and len(q)>0
    for k in range(len(q)-1,-1,-1):
        v=a[k+len(b)-1];q[k]=v
        for i,w in enumerate(b):a[k+i]-=v*w
    assert not any(a)
    return tuple(q)

@lru_cache(None)
def phi_poly(m):
    a=(-1,)+(0,)*(m-1)+(1,)
    for d in range(1,m):
        if m%d==0:a=div_monic(a,phi_poly(d))
    return a

def shift(p):
    n=len(p)-1
    return tuple(sum(p[j]*comb(j,i) for j in range(i,n+1)) for i in range(n+1))

def kk_min(k,m):
    """Kruskal--Katona lower shadow by canonical binomial expansion."""
    ans=0
    for r in range(k,0,-1):
        if not m:break
        j=r
        while comb(j+1,r)<=m:j+=1
        m-=comb(j,r);ans+=comb(j,r-1)
    return ans

def cyclotomic_candidates(limit=N):
    fs=[]
    for m in range(1,2*limit*limit+1):
        d=sum(gcd(j,m)==1 for j in range(1,m+1))
        if d<=limit:
            f=phi_poly(m);assert len(f)==d+1
            fs.append((m,d,f))
    fs.sort(key=lambda t:(t[1],t[0]))
    def analyze(p,e):
        n=len(p)-1
        if n<2 or p[-2]!=0:return
        # Unique binomial exponents by downward divisor inversion.
        hi=max(e);q={}
        for m in range(hi,0,-1):
            q[m]=e.get(m,0)-sum(q[j] for j in range(2*m,hi+1,m))
        if min(q.values())>=0:return
        d=shift(p)
        if d[0]!=0 or any(not 0<=d[k]<=comb(n,k) for k in range(n+1)):return
        c=tuple(comb(n,k)-d[k] for k in range(n+1))
        if any(kk_min(k,c[k])>c[k-1] for k in range(1,n+1)):return
        j=max(i for i,v in enumerate(p[:-1]) if v)
        if p[j]>0:return
        m=n-j;cnt=-p[j]
        if m*cnt>n:return
        gamma=next(k for k,v in enumerate(d) if v)
        if gamma*m>n:return
        return n,p,tuple(sorted(e.items())),d,m,cnt,gamma
    def rec(i,p,e):
        n=len(p)-1
        if i==len(fs) or fs[i][1]>limit-n:
            r=analyze(p,e)
            if r:yield r
            return
        m,d,f=fs[i];k=int(m==1)
        if k:p=mul(p,f)
        while len(p)-1<=limit:
            if k:e[m]=k
            else:e.pop(m,None)
            yield from rec(i+1,p,e.copy())
            k+=1;p=mul(p,f)
    return list(rec(0,(1,),{}))

def compositions(total,k):
    if k==1:
        yield (total,);return
    for j in range(total+1):
        for tail in compositions(total-j,k-1):yield (j,)+tail

def partitions(total,lo=1):
    if total==0:
        yield ();return
    for j in range(lo,total+1):
        for tail in partitions(total-j,j):yield (j,)+tail

def leaf_survivors(candidates,limit=11):
    out=[]
    for n,p,e,d,m,q,gamma in candidates:
        if n>limit or m!=2:continue
        for ts in partitions(q):
            s=len(ts);r=n-q-s;u=ts.count(1)
            if gamma<s+2 or gamma-s>r:continue
            if d[gamma]>2**u*comb(r,gamma-s):continue
            overlap=sum(comb(t,2) for t in ts)
            if not 0<=overlap-p[n-3]<=r:continue
            out.append((n,p,ts,d))
    return out

def cobip_small_side(limit, candidates):
    want=defaultdict(set)
    for n,p,e,d,m,q,gamma in candidates:
        if gamma==2:
            want[n].add(p)
            assert m<=4, (n,p,m)
    counts=Counter()
    for b in (1,2,3):
        B=(1<<b)-1;types=tuple(range(1,B+1))
        supersets={I:tuple(j for j,T in enumerate(types) if T&I==I) for I in types}
        terms=[tuple((-1)**(k-j)*comb(k,j) for j in range(k+1)) for k in range(b+1)]
        for a in range(b,limit-b+1):
            n=a+b
            if not want[n]:continue
            for c in compositions(a,len(types)):
                union=0
                for T,u in zip(types,c):
                    if u:union|=T
                if union!=B:continue
                p=[0]*(n+1);p[n]=1;p[0]=1
                for I in types:
                    k=sum(c[j] for j in supersets[I]);p[k]+=(-1)**I.bit_count()
                for I in range(B+1):
                    if I==0 or any(c[j] for j in supersets[I]):
                        for k,u in enumerate(terms[I.bit_count()]):p[k]-=u
                counts[b]+=1
                assert tuple(p) not in want[n], (a,b,c,p)
    return counts

if __name__=='__main__':
    cs=cyclotomic_candidates()
    print('nonbinomial necessary candidate counts:',sorted(Counter(c[0] for c in cs).items()))
    print('gamma=2 leafless profiles:', [(n,m,q,d[2]) for n,p,e,d,m,q,g in sorted(cs) if g==2 and m>=3])
    print('leaf survivors <=11:',sorted(leaf_survivors(cs)))
    print('cobipartite count checked by small side:',sorted(cobip_small_side(N,cs).items()))
    print('PASS: no nonbinomial cobipartite disk graph through order',N)
