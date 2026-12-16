"""Exact small-instance diagnostic for coefficient locality and tree DP (Python 3)."""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations_with_replacement
from random import Random
import sys
K = 5
ONE = (1,) + (0,) * K
ZERO = (0,) * (K + 1)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(a,b): return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(K+1))
def shift(a,j):
    assert j >= 0
    return ZERO if j>K else (0,)*j+a[:K+1-j]
@lru_cache(None)
def gauss(a,b):
    if b<0 or b>a:return ZERO
    if b==0 or a==b:return ONE
    return add(gauss(a-1,b),shift(gauss(a-1,b-1),a-b))
@lru_cache(None)
def parts(n,m,maxp=None):
    if n==0:return ((),) if m==0 else ()
    if maxp is None:maxp=m
    return tuple((a,)+p for a in range(min(maxp,m-n+1),(m+n-1)//n-1,-1) for p in parts(n-1,m-a,a))
def H(p):return sum(max(a-b-1,0) for i,a in enumerate(p) for b in p[i+1:])
def E(p,r):return sum(max(b-a,0) for a in p for b in r)
def c(p,j):return sum(a>j for a in p)
def compatible(p,r):return all(a>b for a,b in zip(p,r))
@lru_cache(None)
def free(p):
    res=ONE;n=len(p)
    for j in set(p):res=mul(res,gauss(n-c(p,j),p.count(j)))
    return res
@lru_cache(None)
def conditional(p,r,out):
    # p parent, r child; out means p -> r. Shift target by one.
    if out:
        if not compatible(p,r):return ZERO
        r=tuple(x+1 for x in r)
        res=ONE
        for j in set(r):res=mul(res,gauss(c(p,j-1)-c(r,j),r.count(j)))
    else:
        if not compatible(r,p):return ZERO
        p=tuple(x+1 for x in p)
        res=ONE
        for j in set(r):res=mul(res,gauss(c(r,j-1)-c(p,j),c(r,j)-c(p,j)))
    return res
@lru_cache(None)
def states(n,a):
    if a<n:return ()
    if n==1:return ((a,),)
    W=2+(K-1)//(n-1)
    cand=[]
    if n<=K:
        shapes=(tuple(reversed(p)) for p in combinations_with_replacement(range(W+1),n) if p[0]==0)
    else:
        # Width <=2. Enumerate multiplicities of both extremes with product <= K.
        shapes=[(1,)*r+(0,)*(n-r) for r in range(n)]
        shapes += [(2,)*r+(1,)*(n-r-s)+(0,)*s for r in range(1,min(K,n-1)+1) for s in range(1,min(K//r,n-r)+1)]
    for p in shapes:
        rem=a-sum(p)
        if rem>=n and rem%n==0 and H(p)<=K:cand.append(tuple(x+rem//n for x in p))
    return tuple(sorted(set(cand)))
def forest(n,a,edges,brute=False):
    N=len(a); adj=[[] for _ in a]
    for x,y in edges:adj[x].append((y,True));adj[y].append((x,False))
    seen=set(); comps=[]
    def dp(i,parent):
        seen.add(i); children=[(j,out,dp(j,i)) for j,out in adj[i] if j!=parent]
        res={}
        for p in states(n,a[i]):
            v=ONE
            for j,out,msg in children:
                s=ZERO
                for r,z in msg.items():
                    if not (compatible(p,r) if out else compatible(r,p)):continue
                    e=E(p,r) if out else E(r,p)
                    s=add(s,shift(mul(conditional(p,r,out),z),H(r)-e))
                v=mul(v,s)
            res[p]=v
        return res
    res=ONE
    for i in range(N):
        if i in seen:continue
        val=ZERO
        for p,z in dp(i,-1).items():val=add(val,shift(mul(free(p),z),H(p)))
        res=mul(res,val)
    if not brute:return res
    # Independent global summation over ALL partitions, including high-defect ones.
    seen.clear(); rooted=[]; roots=[]
    def visit(i,parent):
        seen.add(i)
        for j,out in adj[i]:
            if j!=parent:rooted.append((i,j,out));visit(j,i)
    for i in range(N):
        if i not in seen:roots.append(i);visit(i,-1)
    ans=ZERO
    for pp in product(*(parts(n,x) for x in a)):
        if any(not compatible(pp[x],pp[y]) for x,y in edges):continue
        defect=sum(map(H,pp))-sum(E(pp[x],pp[y]) for x,y in edges)
        assert defect>=max(map(H,pp),default=0)
        if defect>K:continue
        term=ONE
        for i in roots:term=mul(term,free(pp[i]))
        for i,j,out in rooted:term=mul(term,conditional(pp[i],pp[j],out))
        ans=add(ans,shift(term,defect))
    assert res==ans,(n,a,edges,res,ans)
    return res

def main():
    cases=[0,0,0];checks=0
    for n in range(2,7):
        ps=[a[::-1] for a in combinations_with_replacement(range(1,6),n)]
        for x,y in product(ps,repeat=2):
            g=sum(x)-sum(y)-n
            if g<0:continue
            hx,hy,e=H(x),H(y),E(x,y)
            if not compatible(x,y):
                assert hx+hy>=g+1;cases[0]+=1
            elif e:
                assert hx+hy-e>=g+1;cases[1]+=1
            else:
                y1=tuple(b+1 for b in y)
                for j in set(y1):
                    s=c(x,j-1);t=c(y1,j-1)
                    if s<n:assert hx+hy+s-t+1>=g+1;cases[2]+=1
            checks+=1
    sc=0
    for n in range(1,11):
        for a in range(n,min(4*n+3,31)):
            assert set(states(n,a))=={p for p in parts(n,a) if H(p)<=K},(n,a)
            sc+=1
    rng=Random(62026);fc=0;cc=0
    for _ in range(240):
        n=rng.randrange(1,4);N=rng.randrange(1,5)
        edges=[]
        for j in range(1,N):
            if rng.randrange(4):
                i=rng.randrange(j);edges.append((i,j) if rng.randrange(2) else (j,i))
        # Small arbitrary masses, including infeasible ones; create feasible examples as well.
        a=[rng.randrange(n,n+5) for i in range(N)]
        if rng.randrange(2):
            for i in range(N):
                for x,y in edges:a[x]=max(a[x],a[y]+n)
        f=forest(n,tuple(a),tuple(edges),True);fc+=1
        for e in edges:
            x,y=e;g=a[x]-a[y]-n
            if g<0:continue
            cut=forest(n,tuple(a),tuple(t for t in edges if t!=e))
            assert f[:min(K,g)+1]==cut[:min(K,g)+1],(n,a,edges,e,g,f,cut)
            cc+=1
    sharp=0
    for n in range(2,8):
        for g in range(K):
            a=(2*n+g,n)
            f=forest(n,a,((0,1),)); cut=forest(n,a,())
            assert f[:g+1]==cut[:g+1] and f[g+1]==cut[g+1]-1,(n,g,f,cut)
            sharp+=1
    print('PASS local pairs',checks,'cases',cases,'state sets',sc,'forest sums',fc,'cut checks',cc,'sharp examples',sharp)
if __name__=='__main__':main()
