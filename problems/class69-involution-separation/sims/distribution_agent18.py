"""Exact Class 69 distribution on involutions, two record-based subset DPs."""
from functools import cache
from itertools import combinations
import sys

def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit

def add(out, poly, shift=0):
    for i, c in enumerate(poly):
        out[i+shift] += c

def trim(p):
    while len(p)>1 and p[-1]==0:
        p.pop()
    return tuple(p)

def p_distribution(n):
    if n==0: return (1,)
    allmask=(1<<(n+1))-2
    high=[allmask & ~((1<<(a+1))-1) for a in range(n+1)]
    total=[0]*(n+1)
    for rm in range(1<<(n-1)):
        R=[1]+[x+2 for x in bits(rm)]
        rm= sum(1<<x for x in R)
        V=allmask^rm
        m=len(R)
        reps=[(R[s],R[m-1-s],1 if s==m-1-s else 2) for s in range((m+1)//2)]
        threshold=[0]*(n+1)
        for s,x in enumerate(R):
            end=R[s+1] if s+1<m else n+1
            for y in range(x+1,end): threshold[y]=R[m-1-s]
        allowed={u:sum(1<<v for v in bits(V) if v>threshold[u] and u>threshold[v]) for u in bits(V)}
        @cache
        def dp(F,U):
            if not F: return (1,)
            u=(F&-F).bit_length()-1
            ans=[0]*(m+1)
            for v in bits(F&allowed[u]):
                J=d=0
                for k in bits(U):
                    i,a,w=reps[k]
                    if u>i and v>a:
                        J|=1<<k
                        H=F&high[a]
                        if (1<<v)==H&-H: d+=w
                add(ans,dp(F&~((1<<u)|(1<<v)),U^J),d)
            return trim(ans)
        add(total,dp(V,(1<<len(reps))-1))
        dp.cache_clear()
    return trim(total)

def q_distribution(n):
    if n==0: return (1,)
    allmask=(1<<(n+1))-2
    total=[0]*(n+1)
    for r in range(1,n+1):
        for pp in combinations(range(2,n+1),r-1):
            P=(1,)+pp
            for vv in combinations(range(1,n),r-1):
                W=vv+(n,)
                if any(p>v for p,v in zip(P,W)) or any(P[s]-1>W[s-1] for s in range(1,r)): continue
                forced=[0]*(n+1)
                ok=True
                for p,v in zip(P,W):
                    if forced[p] not in (0,v) or forced[v] not in (0,p):
                        ok=False;break
                    forced[p]=v;forced[v]=p
                if not ok:continue
                bound=[0]*(n+1)
                j=0
                for x in range(1,n+1):
                    if j+1<r and x==P[j+1]: j+=1
                    bound[x]=W[j]
                    if x!=P[j] and forced[x]>=W[j]:ok=False;break
                if not ok:continue
                V=sum(1<<x for x in range(1,n+1) if not forced[x])
                allowed={u:sum(1<<v for v in bits(V) if v<bound[u] and u<bound[v]) for u in bits(V)}
                tr=[]; start={}; trivial=0
                for s in range(1,r):
                    i=P[s]-1;b=W[s-1]+1
                    assert b>i
                    if b==i+1:trivial+=1;continue
                    k=len(tr);tr.append((i,b));start[i]=k
                init={}
                for k,(i,b) in enumerate(tr):
                    for a in range(i+1,b):
                        Y=range(a+1,b)
                        if any(forced[y]>=i for y in Y):continue
                        init[k,a]=sum(1<<y for y in Y if not forced[y])
                @cache
                def dp(t,F,U):
                    if t>n: return (1,)
                    if forced[t]: choices=(forced[t],)
                    elif F>>t&1: choices=tuple(bits(F&allowed[t]))
                    else: choices=(0,) # mate already assigned at an earlier index
                    ans=[0]*(len(tr)+1)
                    for v in choices:
                        U2=d=0
                        for k in bits(U):
                            i,b=tr[k]
                            if t<b and v>b:U2|=1<<k
                            elif t<b and v==b:d+=1
                        k=start.get(t)
                        if k is not None and (k,v) in init and not F&init[k,v]:U2|=1<<k
                        F2=F&~((1<<t)|(1<<v)) if not forced[t] and F>>t&1 else F
                        add(ans,dp(t+1,F2,U2),d)
                    return trim(ans)
                add(total,dp(1,V,0),trivial)
                dp.cache_clear()
    return trim(total)

def involutions(n):
    a=[0]*(n+1)
    def go(F):
        if not F:yield tuple(a);return
        u=(F&-F).bit_length()-1
        for v in bits(F):
            a[u]=v;a[v]=u
            yield from go(F&~((1<<u)|(1<<v)))
    yield from go((1<<(n+1))-2)

def literal(pi):
    n=len(pi)-1;p=q=0
    for i in range(1,n+1):
        a=pi[i]
        for j in range(i+1,n+1):
            b=pi[j]
            if a>=b:continue
            hit=0
            for x in range(1,n+1):
                if x==i or x==j:continue
                y=pi[x];xx=(x>i)+(x>j);yy=(y>a)+(y>b)
                hit|=1<<(xx+3*yy)
                if hit&177 and hit&114:break
            p+=not hit&177;q+=not hit&114
    return p,q

def brute(n):
    P=[0]*(n+1);Q=P.copy()
    for pi in involutions(n):
        p,q=literal(pi);P[p]+=1;Q[q]+=1
    return trim(P),trim(Q)

if __name__=='__main__':
    import time
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 10
    br=int(sys.argv[2]) if len(sys.argv)>2 else lim
    T=[1,1]
    for n in range(2,lim+1):T.append(T[-1]+(n-1)*T[-2])
    for n in range(lim+1):
        t=time.monotonic();P=p_distribution(n);Q=q_distribution(n)
        assert sum(P)==sum(Q)==T[n],(n,P,Q,T[n])
        if n<=br:assert (P,Q)==brute(n),(n,P,Q,brute(n))
        if n>=3:assert P[n-2]==n//2 and Q[n-2]==n-1
        print(n,P,Q,'seconds',round(time.monotonic()-t,3),flush=True)
