"""Marked adjacency transfer for full and primitive sandwich-avoiding packed words.
Run: python sandwich_marked_agent42.py 9 5
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement as cwr, product
from math import comb
from functools import lru_cache
from sandwich_full_agent42 import geom, legal, sigout, append, bounded, signature, wordlegal, motzkin
import sys

@lru_cache(None)
def compositions(n,k):
    if k==0:return ((),) if n==0 else ()
    return tuple((i,)+tail for i in range(1,n-k+2) for tail in compositions(n-i,k-1))

def weighted_literal(s,cap,h):
    m=len(s);a,A=geom(s); ans=Counter()
    for t in range(1,cap+1):
        for g in cwr(range(m+1),t):
            v=sigout(s,g,a,A)
            for W in range(t,cap+1):
                for ell in compositions(W,t):
                    if legal(tuple(x for x,l in zip(g,ell) for _ in range(l)),A,h):ans[v,W]+=1
    return ans

def short(s,i,j,cap,h,a,A):
    ans=Counter()
    for t in range(2,cap+1):
        for mid in cwr(range(i,j+1),t-2):
            g=(i,)+mid+(j,); v=sigout(s,g,a,A)
            for W in range(t,cap+1):
                for ell in compositions(W,t):
                    if legal(tuple(x for x,l in zip(g,ell) for _ in range(l)),A,h):ans[v,W]+=1
    return ans

def weighted_center(i,j,L,R,boundary,A,h,cap):
    """Return counts indexed by (number center interior blocks, total weight)."""
    fixed=Counter(boundary); states=defaultdict(int)
    for w in range(1,cap):
        q=append((),i,w,A,h)
        if q is None:break
        states[q,w,0]+=1
    for g in range(i,j+1):
        nxt=defaultdict(int); central=L<=g<R
        for (q,W,k),v in states.items():
            # reserve >=1 expanded occurrence for the final block
            for w in range(cap-W):
                z=append(q,g,w,A,h)
                if z is None:break
                if central:
                    if w==0:nxt[z,W,k]+=v
                    else:
                        for b in range(1,w+1):nxt[z,W+w,k+b]+=v*comb(w-1,b-1)
                else:
                    b=fixed[g]
                    if b==w==0:nxt[z,W,k]+=v
                    elif 1<=b<=w:nxt[z,W+w,k]+=v*comb(w-1,b-1)
        states=nxt
        if not states:break
    out=Counter()
    for (q,W,k),v in states.items():
        for w in range(1,cap-W+1):
            if append(q,j,w,A,h) is None:break
            out[k,W+w]+=v
    return out

def weighted_fast(s,cap,h):
    a,A=geom(s);m=len(s);ans=Counter()
    for i in range(m+1):
        for w in range(1,(min(cap,h-1) if A[i] else cap)+1):ans[s[:i]+'o'+s[i:],w]+=1
    if cap<2:return ans
    for i in range(m+1):
        for j in range(i,m+1):
            if A[i]&A[j]:
                ans.update(short(s,i,j,min(cap,h-1),h,a,A));continue
            L=max((r for f,r in a if f<=i<r),default=i)
            R=min((f for f,r in a if f<=j<r),default=j+1)
            if L>=R:
                ans.update(short(s,i,j,min(cap,2*(h-1)),h,a,A));continue
            lc=min(h-2,cap-2) if L>i else 0
            rc=min(h-2,cap-2) if R<=j else 0
            for left in bounded(i,L-1,lc):
                for right in bounded(R,j,min(rc,cap-2-len(left))):
                    for (q,W),v in weighted_center(i,j,L,R,left+right,A,h,cap).items():
                        target=sigout(s,(i,)+left+(L,)*q+right+(j,),a,A)
                        ans[target,W]+=v
    return ans

def mark_compress(w,edges,mask):
    marks={g for i,g in enumerate(edges) if mask>>i&1}
    return tuple(x for j,x in enumerate(w) if j==0 or j-1 not in marks)

def check(N,H):
    states=transitions=words=marks=0
    for h in range(2,H+1):
        dp=[defaultdict(Counter) for _ in range(N+1)];dp[0][''][0,0]=1
        for m in range(N+1):
            assert set(dp[m])==set(motzkin(m))
            if m==N:continue
            for s,v in dp[m].items():
                x=weighted_fast(s,N-m,h);y=weighted_literal(s,N-m,h)
                assert x==y,(h,s,x-y,y-x)
                states+=1;transitions+=sum(y.values())
                for (target,W),c in x.items():
                    for (n,k),u in v.items():
                        if n+W<=N:dp[len(target)][target][n+W,k+1]+=c*u
        direct=[defaultdict(Counter) for _ in range(min(N,7)+1)];direct[0][''][0,0]=1
        for n in range(1,len(direct)):
            for k in range(1,n+1):
                for w in product(range(k),repeat=n):
                    if len(set(w))!=k:continue
                    words+=1
                    if not wordlegal(w,h):continue
                    edges=[j for j in range(n-1) if w[j]==w[j+1]]
                    for mask in range(1<<len(edges)):
                        v=mark_compress(w,edges,mask);marks+=1
                        direct[len(v)][signature(v)][n,k]+=1
        for m in range(len(direct)):
            actual={s:Counter({(n,k):v for (n,k),v in x.items() if n<len(direct)}) for s,x in dp[m].items()}
            assert dict(direct[m])==actual,(h,m)
        totals=Counter()
        for m in range(N+1):
            for v in dp[m].values():
                for (n,k),c in v.items():totals[n,n-m]+=c
        full=[totals[n,0] for n in range(N+1)]
        primitive=[sum((-1)**d*totals[n,d] for d in range(n+1)) for n in range(N+1)]
        print('h',h,'full',full,'primitive',primitive,flush=True)
    print('PASS',states,'state/threshold comparisons;',transitions,'weighted literal insertion tuples;',words,'literal words;',marks,'marked words',flush=True)

if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 9,int(sys.argv[2]) if len(sys.argv)>2 else 5)
