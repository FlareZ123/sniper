#!/usr/bin/env python3
"""Exact finite diagnostics for paired-block-statewise-agent32.md (stdlib only).
The proof is analytic; these tests check local indexed constructions independently.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product

@lru_cache(None)
def states(m):
    return tuple(s for s in combinations(range(1,2*m+1),m)
                 if all(p>=2*i for i,p in enumerate(s,1)))

@lru_cache(None)
def U(s,g):
    return tuple(sorted([p+2*(p>g) for p in s]+[g+1,g+2])[1:])

def A(s,g):
    return not s or g<s[0]

def le(s,t):
    return len(s)==len(t) and all(x<=y for x,y in zip(s,t))

@lru_cache(None)
def K(s,e):
    out=Counter()
    for g in range(2*len(s)+1):
        t=U(s,g)
        for c in range(2*len(t)+1):
            if A(s,g)+A(t,c)==e:
                out[U(t,c)]+=1
    return out

def tails_dom(x,y):
    """Normalized y stochastically dominates x."""
    X,Y=sum(x.values()),sum(y.values())
    return all(sum(v for i,v in y.items() if i>=c)*X >=
               sum(v for i,v in x.items() if i>=c)*Y
               for c in set(x)|set(y))

def local(maxm=7):
    ns=nc=0
    for m in range(1,maxm+1):
        q=2*m+1
        for s in states(m):
            h=s[0];ns+=1
            x=Counter({a+2:a+2 for a in range(h)})
            y=Counter({d:min(h,d-1) for d in range(2,q+2)})
            assert tails_dom(x,y)
            if m>=5:assert sum(y.values())+(q-h)*(h+1)>=3*sum(x.values())
            if m>=4:assert F(sum(y.values()),(q-h)*(m+1))+F(m+2,m+1)<=3
            # AA -> AB endpoint comparison and independence from first A gap.
            for a in range(h):
                t=U(s,a)
                for c in range(a+2):assert le(U(t,c),U(U(s,0),a+2))
                for d in range(a+2,q+2):assert U(t,d)==U(U(s,0),d)
            # Cover injection for one-luck kernels.
            for i in range(m):
                t=s[:i]+(s[i]+1,)+s[i+1:]
                if t not in states(m):continue
                image=set()
                for g in range(q):
                    ss,tt=U(s,g),U(t,g)
                    for c in range(q+2):
                        if A(s,g)+A(ss,c)!=1:continue
                        cc=c if A(s,g)==A(t,g) else c+s[0]+2
                        assert cc<q+2 and A(t,g)+A(tt,cc)==1
                        assert le(U(ss,c),U(tt,cc)) and (g,cc) not in image
                        image.add((g,cc));nc+=1
                assert len(image)==sum(K(s,1).values())
    print('local kernels and cover injections PASS',ns,nc,flush=True)

def cyclic(maxn=10):
    ne=0
    for n in range(2,maxn+1,2):
        for k in range(n//2+1,n+1):
            incoming=Counter()
            for c in combinations(range(n),k):
                C=set(c);survivors=[]
                for i in c:
                    h=0
                    for t in range(1,n):
                        h+=1 if (i+t)%n in C else -1
                        if h<0:break
                    else:survivors.append(i)
                assert len(survivors)==2*k-n
                row=0
                for i,j in zip(survivors,survivors[-1:]+survivors[:-1]):
                    t=(j+1)%n;w=1
                    while t!=i:
                        w+=t not in C;t=(t+1)%n
                    row+=w;incoming[tuple(x for x in c if x!=i)]+=w;ne+=1
                    hh=0
                    for a in range(2*(i//2+1),n,2):
                        hh+=int(a in C)+int(a+1 in C)-1
                        assert hh>=0
                    if (i^1) not in C:assert i%2==1
                assert row==k
            assert len(incoming)==len(tuple(combinations(range(n),k-1)))
            assert set(incoming.values())=={n-k+1}
    print('cyclic weighted rows and columns PASS',ne,flush=True)

@lru_cache(None)
def continuation(s,w):
    if not w:return 1
    return sum(continuation(U(s,g),w[1:]) for g in range(2*len(s)+1)
               if A(s,g)==w[0])

def displacement():
    n=0
    for m in range(1,5):
        for s in states(m):
            for t in states(m):
                if not le(s,t):continue
                D=max(y-x for x,y in zip(s,t))
                for w in product((False,True),repeat=4):
                    h=d=0
                    for a in w:h+=1 if a else -1;d=max(d,-h)
                    fac=F(1)
                    for i in range(d):fac*=F(m+i,m+i+D)
                    assert continuation(t,w)>=fac*continuation(s,w);n+=1
    print('arbitrary suffix displacement PASS',n,flush=True)

def neutral(maxm=6):
    n=0
    for m in range(1,maxm+1):
        j=m+1
        for s in states(m):
            H=tuple(j-(p-i) for i,p in enumerate(s,1));M=H[0];c=H.count(M)
            def Hnext(t):return tuple(j+1-(p-i) for i,p in enumerate(t,1))
            b=Counter();a=Counter()
            for g in range(2*m+1):
                t=U(s,g);Ht=Hnext(t)
                if A(s,g):
                    v=j-g
                    assert Ht==tuple(sorted(H+(v,),reverse=True))
                    if v==M:a[t]+=1
                elif Ht==tuple(sorted(H+(M,),reverse=True)):b[t]+=1
            assert sum(a.values())==1 and sum(b.values())==c and set(a)==set(b)
            t=next(iter(b));D=Counter(U(t,g) for g in range(2*m+3) if not A(t,g))
            for g in range(s[0]-1):
                tt=U(s,g)
                E=Counter()
                for g2 in range(2*m+3):
                    if A(tt,g2):continue
                    end=U(tt,g2);HH=Counter(j+2-(p-i) for i,p in enumerate(end,1));base=Counter(H)
                    if all(HH[v]>=base[v] for v in base):
                        rest=HH-base
                        if len(rest)==1 and sum(rest.values())==2 and max(rest)<=M:E[end]+=1
                assert D==E;n+=1
    print('exact-level neutral endpoint multiplicities PASS',n,flush=True)

if __name__=='__main__':
    local();cyclic();displacement();neutral()
