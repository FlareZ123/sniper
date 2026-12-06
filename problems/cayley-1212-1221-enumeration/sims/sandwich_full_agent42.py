"""Exact full-word 1 2^h 1 transfer. Run: python sandwich_full_agent42.py 9 5."""
from collections import defaultdict, deque, Counter
from functools import lru_cache
from itertools import combinations_with_replacement as cwr, product
import sys

@lru_cache(None)
def geom(s):
    op=deque(); a=[]
    for i,c in enumerate(s,1):
        if c=='+': op.append(i)
        elif c=='-': a.append((op.popleft(),i))
    assert not op
    A=[0]*(len(s)+1)
    for k,(l,r) in enumerate(a):
        for g in range(l,r): A[g]|=1<<k
    return tuple(a),tuple(A)

def legal(g,A,h):
    return all(not(A[g[k-h+1]]&A[g[k]]) for k in range(h-1,len(g)))

def sigout(s,g,a,A):
    t=len(g); m=len(s); L=list(s)
    if t<2 or A[g[0]]&A[g[-1]]: marks='o'*t
    else:
        i,j=g[0],g[-1]
        for f,r in a:
            if i<f and r<=j: L[f-1]=L[r-1]='o'
        marks='+'+'o'*(t-2)+'-'
    at=['']*(m+1)
    for x,c in zip(g,marks):at[x]+=c
    return ''.join(at[x]+(L[x] if x<m else '') for x in range(m+1))

def literal(s,N,h):
    a,A=geom(s); ans=Counter()
    for t in range(1,N-len(s)+1):
        for g in cwr(range(len(s)+1),t):
            if legal(g,A,h): ans[sigout(s,g,a,A)]+=1
    return ans

def append(q,g,c,A,h):
    for _ in range(c):
        if len(q)==h-1 and A[q[0]]&A[g]:return None
        q=(q+(g,))[-(h-1):]
    return q

def center_counts(i,j,l,r,boundary,A,h,cap):
    counts=Counter(boundary); states={((i,),0):1}
    for g in range(i,j+1):
        nxt=defaultdict(int)
        for (q,k),v in states.items():
            if l<=g<=r:
                for c in range(cap-k+1):
                    new=append(q,g,c,A,h)
                    if new is None:break
                    nxt[new,k+c]+=v
            else:
                new=append(q,g,counts[g],A,h)
                if new is not None:nxt[new,k]+=v
        states=nxt
        if not states:break
    out=Counter()
    for (q,k),v in states.items():
        if append(q,j,1,A,h) is not None:out[k]+=v
    return out

def bounded(lo,hi,cap):
    for c in range(cap+1):yield from cwr(range(lo,hi+1),c)

def fast(s,N,h):
    assert h>=2
    a,A=geom(s);m=len(s);cap=N-m;ans=Counter()
    if cap>=1:
        for i in range(m+1):ans[s[:i]+'o'+s[i:]]+=1
    if cap<2:return ans
    for i in range(m+1):
        for j in range(i,m+1):
            if A[i]&A[j]:
                for q in range(min(h-1,cap)-1):
                    for mid in cwr(range(i,j+1),q):ans[sigout(s,(i,)+mid+(j,),a,A)]+=1
                continue
            L=max((r for f,r in a if f<=i<r),default=i)
            R=min((f for f,r in a if f<=j<r),default=j+1)
            if L>=R:
                for q in range(min(2*(h-1),cap)-1):
                    for mid in cwr(range(i,j+1),q):
                        g=(i,)+mid+(j,)
                        if legal(g,A,h):ans[sigout(s,g,a,A)]+=1
                continue
            lc=min(h-1-int(L>i),cap-2); rc=min(h-1-int(R<=j),cap-2)
            for left in bounded(i,L-1,lc):
                for right in bounded(R,j,min(rc,cap-2-len(left))):
                    b=left+right
                    for q,v in center_counts(i,j,L,R-1,b,A,h,cap-2-len(b)).items():
                        g=(i,)+left+(L,)*q+right+(j,)
                        ans[sigout(s,g,a,A)]+=v
    return ans

def signature(w):
    a=[(w.index(x)+1,len(w)-w[::-1].index(x)) for x in set(w)]
    s=['o']*len(w)
    for f,r in a:
        if f<r and not any(g<f and r<t for g,t in a):s[f-1]='+';s[r-1]='-'
    return ''.join(s)

def wordlegal(w,h):
    for i,x in enumerate(w):
        for j in range(i+1,len(w)):
            if w[j]==x and any(w[i+1:j].count(y)>=h for y in set(w[i+1:j]) if y>x):return False
    return True

def motzkin(n,b=0):
    if n==0:
        if b==0:yield ''
        return
    if b>n:return
    for c,d in [('o',0),('+',1),('-',-1)]:
        if b+d>=0:
            for s in motzkin(n-1,b+d):yield c+s

def check(N,H):
    tested=raw=words=0
    for h in range(2,H+1):
        dp=[defaultdict(Counter) for _ in range(N+1)];dp[0][''][0]=1
        for m in range(N+1):
            assert set(dp[m])==set(motzkin(m))
            for s,v in dp[m].items():
                if m==N:continue
                x=fast(s,N,h);y=literal(s,N,h)
                assert x==y,(h,s,x-y,y-x)
                tested+=1;raw+=sum(y.values())
                for t,c in x.items():
                    for k,u in v.items():dp[len(t)][t][k+1]+=c*u
        for n in range(min(N,7)+1):
            e=defaultdict(Counter)
            if n==0:e[''][0]=1
            else:
                for k in range(1,n+1):
                    for w in product(range(k),repeat=n):
                        if len(set(w))!=k:continue
                        words+=1
                        if wordlegal(w,h):e[signature(w)][k]+=1
            assert dict(e)==dict(dp[n]),(h,n)
        print('h',h,'counts',[sum(sum(v.values()) for v in x.values()) for x in dp],flush=True)
    print('PASS',tested,'state/threshold comparisons;',raw,'legal literal insertion tuples;',words,'literal packed-word/threshold tests',flush=True)
if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 9,int(sys.argv[2]) if len(sys.argv)>2 else 5)
