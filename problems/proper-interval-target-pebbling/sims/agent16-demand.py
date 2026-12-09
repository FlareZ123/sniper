#!/usr/bin/env python3
"""Polynomial simultaneous-target pebbling for an umbrella-ordered graph."""
def directional(c,d,adj,witness=False):
    """All moves decrease index. Max output at 0, or None if d[1:] infeasible."""
    c=list(c);h=len(c)-1;moves=[]
    for v in range(h,0,-1):
        if c[v]<d[v]:return (None,[]) if witness else None
        p=(c[v]-d[v])//2
        if not p:continue
        left=v
        while left>0 and adj(v,left-1):left-=1
        if left==v:continue
        for w in range(v-1,left-1,-1):
            if not p:break
            q=min(p,d[w]-c[w]) if c[w]<d[w] else ((c[w]-d[w])&1)
            if q:
                c[w]+=q;c[v]-=2*q;p-=q;moves.append((v,w,q))
        if p:
            c[left]+=p;c[v]-=2*p;moves.append((v,left,p))
    return (c[0],moves) if witness else c[0]

def solve(C,D,adj,witness=False):
    """Return feasibility or (feasible, list of legal batches (source,dest,count))."""
    n=len(C);assert n==len(D) and n>=1 and min(C)>=0 and min(D)>=0
    def done(ok,moves=[]):return (ok,moves) if witness else ok
    if sum(C)<sum(D):return done(False)
    if n==1:return done(C[0]>=D[0])
    A=[None]*n;B=[None]*n;pa=[None]*n;pb=[None]*n
    if C[0]>=D[0]:A[0]=C[0]-D[0]
    B[0]=max(0,D[0]-C[0])
    def right(i,j,record=False):
        c=[C[j]]+list(C[i+1:j][::-1])+[A[i]]
        d=[0]+list(D[i+1:j][::-1])+[0]
        return directional(c,d,lambda a,b:adj(j-a,j-b),record)
    def left(i,j,p,record=False):
        c=[0]+list(C[i+1:j])+[p];d=[0]+list(D[i+1:j])+[0]
        return directional(c,d,lambda a,b:adj(i+a,i+b),record)
    for j in range(1,n):
        for i in range(j):
            if A[i] is not None:
                y=right(i,j)
                if y is not None:
                    rem=max(0,D[j]-y)
                    if B[j] is None or rem<B[j]:B[j]=rem;pb[j]=i
            if B[i] is not None and C[j]>=D[j]:
                def good(p):
                    y=left(i,j,p)
                    return y is not None and y>=B[i]
                lo,hi=0,C[j]-D[j]
                if good(hi):
                    while lo<hi:
                        m=(lo+hi)//2
                        if good(m):hi=m
                        else:lo=m+1
                    spare=C[j]-D[j]-lo
                    if A[j] is None or spare>A[j]:A[j]=spare;pa[j]=(i,lo)
    ok=A[-1] is not None or B[-1]==0
    if not ok or not witness:return done(ok)
    j=n-1;source=A[j] is not None;segments=[]
    while j:
        if source:
            i,p=pa[j];y,moves=left(i,j,p,True);assert y is not None and y>=B[i]
            segments.append([(i+v,i+w,q) for v,w,q in moves])
        else:
            i=pb[j];y,moves=right(i,j,True);assert y is not None and max(0,D[j]-y)==B[j]
            segments.append([(j-v,j-w,q) for v,w,q in moves])
        j=i;source=not source
    moves=[m for s in reversed(segments) for m in s]
    c=list(C)
    for v,w,q in moves:
        assert q>0 and adj(v,w) and c[v]>=2*q
        c[v]-=2*q;c[w]+=q
    assert all(x>=y for x,y in zip(c,D))
    return done(True,moves)

if __name__=='__main__':
    from random import Random
    from functools import lru_cache
    r=Random(20261202)
    def exact(C,D,adj):
        @lru_cache(None)
        def f(c):
            if all(x>=y for x,y in zip(c,D)):return True
            if sum(c)<=sum(D):return False
            for i,x in enumerate(c):
                if x>=2:
                    for j in range(len(c)):
                        if i!=j and adj(i,j):
                            b=list(c);b[i]-=2;b[j]+=1
                            if f(tuple(b)):return True
            return False
        return f(tuple(C))
    def exact_dir(C,D,adj):
        @lru_cache(None)
        def f(v,c):
            if v==0:return c[0]
            if c[v]<D[v]:return -1
            p=(c[v]-D[v])//2;nei=[w for w in range(v) if adj(v,w)]
            def rec(j,m,a):
                if j==len(nei):return f(v-1,tuple(a[:-1]))
                w=nei[j];old=a[w];best=-1
                for t in range(m+1):
                    a[w]=old+t;best=max(best,rec(j+1,m-t,a))
                a[w]=old;return best
            return rec(0,p,list(c))
        y=f(len(C)-1,tuple(C));return None if y<0 else y
    count=0
    for n in range(2,10):
        for it in range(5000):
            x=sorted(r.randrange(20) for _ in range(n));k=r.randrange(1,10)
            adj=lambda a,b:abs(x[a]-x[b])<=k and a!=b
            C=[0]*n;D=[0]*n
            for _ in range(r.randrange(1,14)):C[r.randrange(n)]+=1
            for _ in range(r.randrange(1,min(6,sum(C))+1)):D[r.randrange(n)]+=1
            assert directional(C,D,adj)==exact_dir(C,D,adj),(n,x,k,C,D)
            ok,moves=solve(C,D,adj,True)
            assert ok==exact(C,D,adj),(n,x,k,C,D)
            count+=1
        print('pass',n,count,flush=True)
