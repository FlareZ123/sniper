"""Finite regression for the path decoder and central-block marking transfer.
The upper bound is analytic; this checks its graph-theoretic interfaces only.
"""
from collections import Counter, deque
from random import Random
from itertools import product
import math

R=Random(13020261213)

def bfs(A,r):
    n=len(A); par=[-2]*n;par[r]=-1;dist=[-1]*n;dist[r]=0;q=[r];pred=[0]*n
    for u in q:
        for v in A[u]:
            if dist[v]<0:dist[v]=dist[u]+1;par[v]=u;q.append(v)
            if dist[v]==dist[u]+1:pred[v]+=1
    assert len(q)==n and all(pred[v]==1 for v in range(n) if v!=r)
    return par,q

def tree_from_par(par):
    T=[set() for _ in par]
    for u,v in enumerate(par):
        if v>=0:T[u].add(v);T[v].add(u)
    return T

def orient_tree(T,r):
    par,q=bfs(T,r); ch=[[] for _ in T]
    for u in q[1:]:ch[par[u]].append(u)
    typ=['']*len(T); sz=[0]*len(T)
    for u in reversed(q):
        typ[u]='('+''.join(sorted(typ[v] for v in ch[u]))+')'
        sz[u]=1+sum(sz[v] for v in ch[u])
    return par,q,ch,typ,sz

def centroids(T):
    par,q,ch,typ,sz=orient_tree(T,0); n=len(T)
    return [u for u in q if 2*max([n-sz[u]]+[sz[v] for v in ch[u]])<=n]

def component_sizes(A,skip):
    unseen=set(range(len(A)))-{skip}; out=[]
    while unseen:
        u=unseen.pop();q=[u]
        for v in q:
            for z in A[v]:
                if z in unseen:unseen.remove(z);q.append(z)
        out.append(set(q))
    return out

def decode(A,p,r,H):
    n=len(A); _,_,hch,htyp,_=orient_tree(H,p)
    card=tree_from_par(bfs(A,r)[0]); par,_,ch,typ,_=orient_tree(card,p)
    path=[r]
    while path[-1]!=p:path.append(par[path[-1]])
    path.reverse()
    truepath=[r];hpar=bfs(H,p)[0]
    while truepath[-1]!=p:truepath.append(hpar[truepath[-1]])
    truepath.reverse();assert path==truepath
    profiles=[]
    for i,u in enumerate(path):
        profiles.append(Counter(typ[v] for v in ch[u] if i+1==len(path) or v!=path[i+1]))
    children_by_type={htyp[u]:Counter(htyp[v] for v in hch[u]) for u in range(n)}
    typcur=htyp[p];incoming=Counter(); decoded=[]
    for i,u in enumerate(path):
        assert typcur==htyp[u]
        assert all(profiles[i][t]>=k for t,k in incoming.items())
        rest=profiles[i]-incoming
        assert all(children_by_type[typcur][t]>=k for t,k in rest.items())
        group=children_by_type[typcur]-rest
        if i+1==len(path):assert not group;break
        assert group
        deficit=group-profiles[i+1]
        assert sum(deficit.values())==1
        typnext=next(iter(deficit)); assert typnext==htyp[path[i+1]]
        actual=Counter(htyp[v] for v in hch[u] if v==path[i+1] or v in A[path[i+1]])
        assert group==actual
        decoded.append((typnext,tuple(sorted(group.items()))))
        incoming=group-Counter([typnext]);typcur=typnext
    return tuple(decoded)

def connect(A,u,v):A[u].add(v);A[v].add(u)
def disconnect(A,u,v):A[u].remove(v);A[v].remove(u)

def test_transfer(A,triangles,marker=None):
    n=len(A);balanced=[]
    for u in range(n):
        cs=component_sizes(A,u)
        if all(2*len(c)<=n for c in cs):balanced.append((u,cs))
    E=None
    for u,cs in balanced:
        for c in cs:
            if 2*len(c)==n and len(A[u]&c)==1:E=(u,next(iter(A[u]&c)));break
        if E:break
    if E:
        typ='bridge';a,b=E
        H=[set(x) for x in A]+[set()];disconnect(H,a,b);connect(H,a,n);connect(H,b,n)
        for r in range(n):
            T=tree_from_par(bfs(A,r)[0]);assert set(centroids(T))=={a,b}
            T.append(set());disconnect(T,a,b);connect(T,a,n);connect(T,b,n)
            assert T==tree_from_par(bfs(H,r)[0])
            if r in E:assert T==tree_from_par(bfs(H,n)[0])
    elif balanced:
        typ='vertex';a=balanced[0][0]
        for r in range(n):
            T=tree_from_par(bfs(A,r)[0]);C=centroids(T);assert a in C
            if len(C)==2:
                par,q=bfs(T,r);dist=[0]*n
                for u in q[1:]:dist[u]=dist[par[u]]+1
                assert a==max(C,key=lambda u:dist[u])
            else:assert C==[a]
    else:
        typ='triangle';B=None
        for tri in triangles:
            X=[set(x) for x in A]
            for i in range(3):disconnect(X,tri[i],tri[(i+1)%3])
            bs=[]
            for u in tri:
                q=[u];seen={u}
                for v in q:
                    for z in X[v]:
                        if z not in seen:seen.add(z);q.append(z)
                bs.append(seen)
            if all(2*len(s)<n for s in bs):B=tri;branches=bs;break
        assert B is not None
        H=[set(x) for x in A]+[set()]
        for i in range(3):disconnect(H,B[i],B[(i+1)%3]);connect(H,B[i],n)
        roots=[]
        for r in range(n):
            T=tree_from_par(bfs(A,r)[0]);C=centroids(T);assert len(C)==1
            e=C[0];assert e in B and r in branches[B.index(e)]
            if e!=r:
                par,q=bfs(T,r);others=T[e]-{par[e]};assert others==set(B)-{e}
            else:roots.append(r);others=set(B)-{e}
            T.append(set())
            for v in others:disconnect(T,e,v);connect(T,n,v)
            connect(T,n,e);assert T==tree_from_par(bfs(H,r)[0])
            if e==r:assert T==tree_from_par(bfs(H,n)[0])
        assert set(roots)==set(B)
    p=R.randrange(n) if marker is None else marker;H=tree_from_par(bfs(A,p)[0])
    for r in range(n):decode(A,p,r,H)
    return typ

def random_branch(A,root,k,triangles):
    ch={root:[]};avail=[root]
    for _ in range(k-1):
        u=R.choice(avail);v=len(A);A.append(set());connect(A,u,v);ch[u].append(v);ch[v]=[];avail.append(v)
        if len(ch[u]) >= (1 if u==root else 2):avail.remove(u)
    for u,cs in ch.items():
        if len(cs)==2 and all(len(ch[v])<=1 for v in cs) and R.randrange(2):
            connect(A,*cs);triangles.append((u,*cs))

def forced_graph(sizes,center):
    k=len(sizes);A=[set() for _ in sizes];tris=[]
    for i in range(k):
        for j in range(i):connect(A,i,j)
    if k==3:tris.append(tuple(range(3)))
    for u,s in enumerate(sizes):random_branch(A,u,s,tris)
    return A,tris

def random_graph(n):
    A=[set()];ch=[[]];avail=[0];tris=[]
    for v in range(1,n):
        u=R.choice(avail);A.append(set());connect(A,u,v);ch[u].append(v);ch.append([]);avail.append(v)
        if len(ch[u]) >= (3 if u==0 else 2):avail.remove(u)
    for u,cs in enumerate(ch):
        can=[v for v in cs if len(ch[v])<=1]
        if len(can)>=2 and R.randrange(2):
            pair=R.sample(can,2);connect(A,*pair);tris.append((u,*pair))
    return A,tris

if __name__=='__main__':
    out=Counter(); ncard=0
    for n in range(5,46):
        for _ in range(4):
            A,B=random_graph(n);out[test_transfer(A,B)]+=1;ncard+=n
    for a in range(1,11):
        for b in range(1,11):
            for c in [max(1,abs(a-b)+1),a+b]:
                A,B=forced_graph([a,b,c],3);out[test_transfer(A,B)]+=1;ncard+=len(A)
        A,B=forced_graph([a+2,a+2],2);out[test_transfer(A,B)]+=1;ncard+=len(A)
    print('central types',dict(out),'all-root cards decoded and transferred',ncard)
