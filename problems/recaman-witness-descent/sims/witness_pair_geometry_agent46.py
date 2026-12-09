#!/usr/bin/env python3
"""Exact joint area feasibility and maximum number of span>=19 endpoints, D<=25."""
def ceildiv(a,b): return -((-a)//b)

def bounds(i,j,i2,j2):
    k=j-i; l=j2-i2; h=j2-j; d=i2-i
    assert k+h>0 and k-d>0
    lo=ceildiv(4*h-h*h-d*d,2*(k+h))
    hi=(h*h+d*d+2*h)//(2*(k-d))
    lo=max(lo,1-h)
    if d>0: lo=max(lo,-d)
    if d<0: hi=min(hi,-d)
    return lo,hi

def joint_feasible(items, return_word=False):
    points=sorted(set((i,q) for i,j,q in items)|set((j,q+1) for i,j,q in items))
    idx={v:i for i,v in enumerate(points)}
    ends={(j,q+1) for i,j,q in items}
    if not points: return (True,"") if return_word else True
    p=[0]; segs=[]; edges=[]
    for a,b in zip(points,points[1:]):
        d=b[0]-a[0]; delta=b[1]-a[1]; u=d+delta
        req=a in ends
        if d<0 or u<0 or (req and u==0):
            return (False,None) if return_word else False
        n=d+u
        L=a[1]*n-d*d+delta*(delta-1)//2+2*d*req
        U=a[1]*n+d*d+2*d*delta+delta*(delta-1)//2
        if L>U: return (False,None) if return_word else False
        p.append((p[-1]+L)%2)
        segs.append((d,u,L,U,req))
    for k,(d,u,L,U,req) in enumerate(segs):
        lo=ceildiv(L-p[k+1]+p[k],2); hi=(U-p[k+1]+p[k])//2
        edges.extend([(k,k+1,hi),(k+1,k,-lo)])
    for i,j,q in items:
        a,b=idx[(i,q)],idx[(j,q+1)]
        diff=q*(2*(j-i)+1)-1-p[b]+p[a]
        if diff%2: return (False,None) if return_word else False
        diff//=2
        edges.extend([(a,b,diff),(b,a,-diff)])
    dist=[0]*len(points)
    for it in range(len(points)):
        changes=False
        for a,b,c in edges:
            if dist[b]>dist[a]+c:
                dist[b]=dist[a]+c; changes=True
        if not changes: break
    else: return (False,None) if return_word else False
    if not return_word: return True
    out='D'*points[0][0]
    for k,(d,u,L,U,req) in enumerate(segs):
        val=2*(dist[k+1]-dist[k])+p[k+1]-p[k]
        swaps=(val-L)//2
        prefix='U' if req else ''
        u-=req
        if d:
            full,part=divmod(swaps,d)
            assert full<=u and (not part or full<u)
            block='U'*full+'D'*(d-part)+('U' if part else '')+'D'*part+'U'*(u-full-bool(part))
        else:
            assert swaps==0; block='U'*u
        out+=prefix+block
    if points[-1] in ends: out+='U'
    return True,out

def max_long_exact(D,L=19):
    assert (D-L)**2<2*L  # one endpoint per run
    best=[]; count=0; feasible_nodes=0
    def dfs(j,items):
        nonlocal best,count,feasible_nodes
        if len(items)>len(best): best=items[:]
        if j>D or len(items)+D-j+1<=len(best): return
        for k in range(L,j+1,2):
            i=j-k
            if not items: vals=[0]
            else:
                intervals=[(q+a,q+b) for ii,jj,q in items for a,b in [bounds(ii,jj,i,j)]]
                lo=max(a for a,b in intervals); hi=min(b for a,b in intervals)
                vals=range(lo,hi+1)
            for q in vals:
                test=items+[(i,j,q)]
                count+=1
                if joint_feasible(test):
                    feasible_nodes+=1; dfs(j+1,test)
        dfs(j+1,items)
    dfs(L,[])
    return best,count,feasible_nodes

def witnesses(word):
    a=[0]
    for c in word:
        if c=='D': a.append(0)
        else: a[-1]+=1
    d=len(a)-1; A=[0]
    for k in range(d): A.append(A[-1]+a[k])
    B=[0]
    for x in A[1:]: B.append(B[-1]+x)
    out={}
    for j in range(1,d+1):
        for i in range(j-1,-1,-2):
            k=j-i
            z=B[j]-B[i]-(k*k-1)//2
            if z%k: continue
            x=z//k; e=x+k+1-A[j]
            if A[i]<=x<=A[i]+a[i] and 0<=e<a[j]:
                out.setdefault((j,e),[]).append(i)
    return a,out

if __name__=="__main__":
    for D,expected in zip(range(19,26),(1,1,2,2,3,3,4)):
        b,c,f=max_long_exact(D)
        ok,wd=joint_feasible(b,True)
        assert ok and len(b)==expected and wd.count('D')<=D
        aw,ww=witnesses(wd)
        found={(i,j) for (j,e),ii in ww.items() for i in ii}
        assert all((i,j) in found for i,j,q in b)
        actual=sum(any(j-i>=19 for i in ii) for (j,e),ii in ww.items())
        assert actual==expected
        print(D,len(b),b,c,f,len(wd),wd)
