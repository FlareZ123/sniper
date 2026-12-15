"""Improved mark slack using inactive components."""
from signed_binary_smith33 import cycle_smith,weyr

def marked_second_cap(X,q,cat):
    """X=unmarked second Weyr count, q=inactive marked components.
    Inactive singly marked components lose their one second-column chain.
    Inactive doubly marked components never increase it.
    """
    if cat[0]=='s':return X+(0 if q else 2)
    return X+2-2*q

def profiles(N,perm,mask):
    """Return unmarked X, actual marked X, inactive marks q, category."""
    edges=[];adj=[[] for _ in range(N)]
    def endpoint(i,side):return (i if side else (i-1)%N,i%2,int(i==N-1 and side==1))
    for k,i in enumerate(perm):
        j=perm[(k+1)%N];v,a,ma=endpoint(i,1^((mask>>i)&1));w,b,mb=endpoint(j,(mask>>j)&1)
        mb+=int(k==N-1)
        edges.append((v,w,a,b,ma,mb));adj[v].append((k,0));adj[w].append((k,1))
    seen=set();X=Y=q=0;marks=[]
    for start in range(N):
        if all(e in seen for e,s in adj[start]):continue
        v=start;u=[];m=[];hasA=hasB=False
        while True:
            cand=[(e,s) for e,s in adj[v] if e not in seen]
            if not cand:break
            e,s=cand[0];seen.add(e);v0,v1,a,b,ma,mb=edges[e]
            hasA|=v0==N-1 or v1==N-1;hasB|=e==N-1
            if s:v=v0;a,b,ma,mb=b,a,mb,ma
            else:v=v1
            u.append((a,b));m.append((a+ma,b+mb))
        C=sum(a!=b for a,b in u);x=weyr(cycle_smith(u),2);y=weyr(cycle_smith(m),2);X+=x;Y+=y
        if hasA or hasB:
            marks.append((len(u),hasA,hasB,C));q+=C==0
            if C==0:assert y<=(1 if hasA and hasB else 0),(u,m,x,y)
    assert sum(a for s,a,b,c in marks)==sum(b for s,a,b,c in marks)==1
    cat=('s'+('o' if marks[0][0]%2 else 'e')) if len(marks)==1 else ''.join(sorted('o' if s%2 else 'e' for s,*_ in marks))
    assert Y<=marked_second_cap(X,q,cat),(N,perm,mask,X,Y,q,cat)
    return X,Y,q,cat

if __name__=='__main__':
    from itertools import permutations
    from random import Random
    c=0
    for N in (2,4,6):
        for p in permutations(range(N)):
            for mask in range(1<<N):profiles(N,p,mask);c+=1
    r=Random(330042)
    for N in (8,10,20,40,90):
        for _ in range(1000):profiles(N,r.sample(range(N),N),r.getrandbits(N));c+=1
    print('mark slack checks:',c)
