"""Deterministic two-switch construction for arbitrary fixed girth g."""
from collections import deque

def clean(word,fixed,g):
    n=len(word);positions=list(range(0,n-1,2));fixed=list(fixed);moves=0
    while True:
        variable=[(word[i],word[i+1]) for i in positions]
        adj=[[] for _ in range(n+1)]
        for eid,(a,b) in enumerate(fixed+variable):
            adj[a].append((b,eid));adj[b].append((a,eid))
        assert max(map(len,adj))<=4
        def distances(starts,radius,excluded=-1,goal=None):
            D={u:0 for u in starts};q=deque(starts)
            while q:
                u=q.popleft();d=D[u]
                if u==goal:return d
                if d==radius:continue
                for v,eid in adj[u]:
                    if eid!=excluded and v not in D:D[v]=d+1;q.append(v)
            return D if goal is None else None
        best=None;ell=g
        for j,(a,b) in enumerate(variable):
            d=distances([a],ell-2,len(fixed)+j,b)
            if d is not None:
                ell=d+1;best=j
                if ell==2:break
        if best is None:return word,moves
        a,b=variable[best];D=distances([a,b],g)
        partner=next(j for j,(u,v) in enumerate(variable) if u not in D and v not in D)
        lo,hi=sorted([positions[best],positions[partner]])
        word[lo+1:hi+1]=word[lo+1:hi+1][::-1];moves+=1

def high_girth_block(g):
    assert g>=4
    ball=2*3**g-1;n=max(4*ball+3,3*g+1)
    if n%2==0:n+=1
    p0,p1=g,2*g;R=list(range(n));star=[(n,u) for u in (0,p0,p1,n-1)]
    pairs=[(i,i+1) for i in range(1,n,2)]
    q=next(q for q in pairs if p0 in q);pairs.remove(q);pairs.append(q if q[-1]==p0 else q[::-1])
    chain=[0]+[v for q in pairs for v in q]
    fixed=list(zip(R,R[1:]))+star
    chain,s1=clean(chain,fixed,g)
    assert chain[0]==0 and chain[-1]==p0
    P=list(zip(chain[::2],chain[1::2]));q=next(q for q in P if p1 in q);P.remove(q);P.append(q if q[-1]==p1 else q[::-1])
    B=[p0]+[v for q in P for v in q]
    B,s2=clean(B,fixed+P,g)
    assert B[0]==p0 and B[-1]==p1 and sorted(B)==R
    return B,s1,s2

def verify(B,g):
    n=len(B);R=list(range(n));E=list(zip(R,R[1:]))+list(zip(B,B[1:]))+[(n,u) for u in (0,n-1,B[0],B[-1])]
    adj=[[] for _ in range(n+1)]
    for i,(a,b) in enumerate(E):adj[a].append((b,i));adj[b].append((a,i))
    for i,(a,b) in enumerate(E):
        D={a:0};q=deque([a])
        while q:
            u=q.popleft()
            assert u!=b
            if D[u]>=g-2:continue
            for v,j in adj[u]:
                if j!=i and v not in D:D[v]=D[u]+1;q.append(v)
    M=[]
    for X in (R,B):
        a={}
        for u,v in zip(X[1::2],X[2::2]):a[u]=v;a[v]=u
        M.append(a)
    u=0;c=1;seen={u}
    while u in M[c]:u=M[c][u];assert u not in seen;seen.add(u);c=1-c
    assert len(seen)==n and u==B[0]

if __name__=='__main__':
    import sys,time
    for g in map(int,sys.argv[1:] or [4,5]):
        t=time.time();B,s1,s2=high_girth_block(g);verify(B,g)
        print('g',g,'n',len(B),'switches',s1,s2,'seconds',time.time()-t,'PASS',flush=True)
