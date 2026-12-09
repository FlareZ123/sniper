"""Exact weighted Motzkin transfer for x^a y^h x^b (x<y).
Run: python sandwich_outer_agent42.py 8 6
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement as cwr, product
from functools import lru_cache
from math import comb
from sandwich_full_agent42 import geom, legal, append, bounded, motzkin
from sandwich_marked_agent42 import compositions
import sys

# Weighted blocks are (gap, positive weight).
def units(v):return tuple(g for g,w in v for _ in range(w))
def total(v):return sum(w for g,w in v)

def endpoints(v,a,b):
    W=total(v)
    if W<a+b:return None
    u=0;i=j=None
    for k,(g,w) in enumerate(v):
        if u<a<=u+w:i=k
        if u<W-b+1<=u+w:j=k
        u+=w
    assert i is not None and j is not None and i<=j
    return (i,j) if i<j else None

def out(s,g,ep,intervals,A):
    m=len(s); L=list(s);marks=['o']*len(g)
    if ep is not None:
        l,r=ep;i,j=g[l],g[r]
        if not A[i]&A[j]:
            marks[l]='+';marks[r]='-'
            for f,t in intervals:
                if i<f and t<=j:L[f-1]=L[t-1]='o'
    at=['']*(m+1)
    for x,c in zip(g,marks):at[x]+=c
    return ''.join(at[x]+(L[x] if x<m else '') for x in range(m+1))

def add(q,g,w,A,h):
    if h==1:return None if w and A[g] else ()
    return append(q,g,w,A,h)

def add_blocks(q,v,A,h):
    for g,w in v:
        q=add(q,g,w,A,h)
        if q is None:return None
    return q

@lru_cache(None)
def bounded_blocks(lo,hi,cap):
    ans=[]
    for W in range(cap+1):
        for t in range(W+1):
            for ell in compositions(W,t):
                for g in cwr(range(lo,hi+1),t):ans.append(tuple(zip(g,ell)))
    return tuple(ans)

def literal(s,cap,a,h,b):
    intervals,A=geom(s); ans=Counter()
    for v in bounded_blocks(0,len(s),cap):
        if not v:continue
        if legal(units(v),A,h):ans[out(s,tuple(g for g,w in v),endpoints(v,a,b),intervals,A),total(v)]+=1
    return ans

def short_middle(s,i,j,cap,a0,b0,h,prefix,suffix,intervals,A):
    ans=Counter();pre=tuple(g for g,w in prefix);suf=tuple(g for g,w in suffix);outer=total(prefix)+total(suffix)
    for wl in range(a0,cap-b0+1):
        for wr in range(b0,cap-wl+1):
            for mid in bounded_blocks(i,j,cap-wl-wr):
                v=prefix+((i,wl),)+mid+((j,wr),)+suffix
                if not legal(units(v),A,h):continue
                g=pre+(i,)+tuple(x for x,w in mid)+(j,)+suf
                ans[out(s,g,(len(pre),len(pre)+len(mid)+1),intervals,A),outer+wl+wr+total(mid)]+=1
    return ans

def center(i,j,L,R,boundary,A,h,cap,a0,b0,prefix,suffix):
    # cap is middle budget (endpoint blocks and interior); prefix/suffix are fixed.
    fixed=Counter(boundary); states=defaultdict(int)
    q0=add_blocks((),prefix,A,h)
    if q0 is None:return Counter()
    for w in range(a0,cap-b0+1):
        q=add(q0,i,w,A,h)
        if q is None:break
        states[q,w,0]+=1
    for g in range(i,j+1):
        nxt=defaultdict(int); central=L<=g<R
        for (q,W,k),v in states.items():
            for w in range(cap-W-b0+1):
                z=add(q,g,w,A,h)
                if z is None:break
                if central:
                    if w==0:nxt[z,W,k]+=v
                    else:
                        for nb in range(1,w+1):nxt[z,W+w,k+nb]+=v*comb(w-1,nb-1)
                else:
                    nb=fixed[g]
                    if nb==w==0:nxt[z,W,k]+=v
                    elif 1<=nb<=w:nxt[z,W+w,k]+=v*comb(w-1,nb-1)
        states=nxt
        if not states:break
    ans=Counter()
    for (q,W,k),v in states.items():
        for w in range(b0,cap-W+1):
            z=add(q,j,w,A,h)
            if z is None:break
            if add_blocks(z,suffix,A,h) is not None:ans[k,W+w]+=v
    return ans

def fast(s,cap,a,h,b):
    m=len(s);intervals,A=geom(s);ans=Counter()
    # Too short to have an effective span.
    for v in bounded_blocks(0,m,min(cap,a+b-1)):
        if v and legal(units(v),A,h):ans[out(s,tuple(g for g,w in v),None,intervals,A),total(v)]+=1
    if cap<a+b:return ans
    # Both effective occurrences in a single weighted block.
    for i in range(m+1):
        for pre in bounded_blocks(0,i,a-1):
            for suf in bounded_blocks(i,m,b-1):
                outer=total(pre)+total(suf);need=a+b-outer
                for w in range(need,cap-outer+1):
                    v=pre+((i,w),)+suf
                    if legal(units(v),A,h):ans[out(s,tuple(g for g,w in v),None,intervals,A),outer+w]+=1
    # Distinct effective endpoint blocks, including two blocks in the same gap.
    for i in range(m+1):
        for j in range(i,m+1):
            L=max((r for f,r in intervals if f<=i<r),default=i)
            R=min((f for f,r in intervals if f<=j<r),default=j+1)
            for pre in bounded_blocks(0,i,a-1):
                a0=a-total(pre);pg=tuple(g for g,w in pre)
                for suf in bounded_blocks(j,m,b-1):
                    b0=b-total(suf);sg=tuple(g for g,w in suf);outer=total(pre)+total(suf);C=cap-outer
                    if C<a0+b0:continue
                    if A[i]&A[j]:
                        ans.update(short_middle(s,i,j,min(C,h-1),a0,b0,h,pre,suf,intervals,A));continue
                    if L>=R:
                        ans.update(short_middle(s,i,j,min(C,2*(h-1)),a0,b0,h,pre,suf,intervals,A));continue
                    if h==1 and (A[i] or A[j]):continue
                    lc=min(h-2,C-a0-b0) if L>i else 0
                    rc=min(h-2,C-a0-b0) if R<=j else 0
                    for left in bounded(i,L-1,lc):
                        for right in bounded(R,j,min(rc,C-a0-b0-len(left))):
                            for (q,W),v in center(i,j,L,R,left+right,A,h,C,a0,b0,pre,suf).items():
                                g=pg+(i,)+left+(L,)*q+right+(j,)+sg
                                ep=(len(pg),len(g)-len(sg)-1)
                                ans[out(s,g,ep,intervals,A),outer+W]+=v
    return ans

def wordlegal(w,a,h,b):
    for x in set(w):
        ps=[i for i,y in enumerate(w) if y==x]
        if len(ps)>=a+b:
            middle=w[ps[a-1]+1:ps[-b]]
            if any(middle.count(y)>=h for y in set(middle) if y>x):return False
    return True

def signature(v,a,b):
    # Independent weighted-word oracle, using expanded positions and block map.
    w=tuple(x for x,l in v for _ in range(l)); idx=tuple(i for i,(x,l) in enumerate(v) for _ in range(l)); I=[]
    for x in set(w):
        ps=[i for i,y in enumerate(w) if y==x]
        if len(ps)>=a+b:
            f,r=idx[ps[a-1]],idx[ps[-b]]
            if f<r:I.append((f,r))
    s=['o']*len(v)
    for f,r in I:
        if not any(g<f and r<t for g,t in I):s[f]='+';s[r]='-'
    return ''.join(s)

def compressed(w,edges,mask):
    marks={g for i,g in enumerate(edges) if mask>>i&1};v=[]
    for j,x in enumerate(w):
        if j and j-1 in marks:v[-1]=(x,v[-1][1]+1)
        else:v.append((x,1))
    return tuple(v)

def check(N,literalN):
    cases=[(a,h,b) for a in range(1,4) for h in range(1,4) for b in range(1,4)]
    test=raw=wordcount=marked=0
    for a,h,b in cases:
        dp=[defaultdict(Counter) for _ in range(N+1)];dp[0][''][0,0]=1
        # All abstract Motzkin shapes, including unattainable shapes for a,b>1.
        for m in range(N+1):
            if m==N:continue
            for s in motzkin(m):
                x=fast(s,N-m,a,h,b);y=literal(s,N-m,a,h,b)
                assert x==y,(a,h,b,s,x-y,y-x)
                test+=1;raw+=sum(y.values())
                if s not in dp[m]:continue
                for (target,W),c in x.items():
                    for (n,k),u in dp[m][s].items():
                        if n+W<=N:dp[len(target)][target][n+W,k+1]+=c*u
        direct=[defaultdict(Counter) for _ in range(literalN+1)];direct[0][''][0,0]=1
        for n in range(1,literalN+1):
            for k in range(1,n+1):
                for w in product(range(k),repeat=n):
                    if len(set(w))!=k:continue
                    wordcount+=1
                    if not wordlegal(w,a,h,b):continue
                    edges=[j for j in range(n-1) if w[j]==w[j+1]]
                    for mask in range(1<<len(edges)):
                        v=compressed(w,edges,mask);marked+=1
                        direct[len(v)][signature(v,a,b)][n,k]+=1
        for m in range(literalN+1):
            actual={s:Counter({(n,k):v for (n,k),v in x.items() if n<=literalN}) for s,x in dp[m].items()}
            actual={s:x for s,x in actual.items() if x}
            assert actual==dict(direct[m]),(a,h,b,m,actual,direct[m])
        totals=Counter()
        for m in range(N+1):
            for s,x in dp[m].items():
                for (n,k),c in x.items():
                    assert s.count('+')*(a+b)<=n
                    totals[n,n-m]+=c
        full=totals[N,0];prim=sum((-1)**d*totals[N,d] for d in range(N+1))
        print((a,h,b),'full',full,'primitive',prim,flush=True)
    print('PASS',test,'state/pattern comparisons;',raw,'weighted insertions;',wordcount,'literal words;',marked,'marked words',flush=True)
if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 8,int(sys.argv[2]) if len(sys.argv)>2 else 6)
