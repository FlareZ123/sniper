"""Independent absorbing-cap audit and constructive high-girth graphic caps.
Only standard library. The arbitrary-input reduction is established in the proof;
this script checks the local gadgets and constructive cubic graph algorithm.
"""
from collections import deque, Counter
from itertools import combinations


def stops(n, edges):
    em = [sum(1<<v for v in e) for e in edges]
    return [s for s in range(1<<n) if all((s&e).bit_count()!=1 for e in em)]


def minima(stopping):
    ans=[]
    for s in sorted((s for s in stopping if s), key=int.bit_count):
        if not any(s&t==t for t in ans): ans.append(s)
    return ans


def core_audit():
    E=list(combinations(range(4),2)); idx={e:i for i,e in enumerate(E)}
    es=[tuple(i for i,e in enumerate(E) if v in e) for v in range(4)]
    es += [(6,idx[0,1],idx[2,3]),(7,idx[0,2],idx[1,3]),(8,idx[0,3],idx[1,2])]
    S=stops(9,es); M=minima(S)
    assert Counter(s.bit_count() for s in M)=={4:3,6:4}
    assert all(s>>6 in (0,7) for s in M)
    # Product parameterization is exhaustive because the two seven-check cores
    # are disjoint, and the only remaining variables are the three ports.
    cap=[]
    for a in S:
        for b in S:
            for p in range(8):
                if all(((p>>i&1)+(q>>(6+i)&1)+(q>>(6+(i+1)%3)&1))!=1
                       for q in (a,b) for i in range(3)):
                    cap.append(a|(b<<9)|(p<<18))
    assert set(minima(cap))==set(M+[s<<9 for s in M])
    print('K4 core supports',len(S),'cap supports',len(cap),'cap minima 14 PASS')


def bfs(a,u):
    d={u:0}; q=deque([u])
    while q:
        v=q.popleft()
        for x in a[v]:
            if x not in d: d[x]=d[v]+1; q.append(x)
    return d


def girth(a):
    best=len(a)+1
    for u in range(len(a)):
        d={u:0}; parent={u:-1}; q=deque([u])
        while q:
            v=q.popleft()
            if 2*d[v]>=best: continue
            for x in a[v]:
                if x not in d: d[x]=d[v]+1; parent[x]=v; q.append(x)
                elif parent[v]!=x: best=min(best,d[v]+d[x]+1)
    return best


def edge_list(a):
    return [(u,v) for u,ns in enumerate(a) for v in sorted(ns) if u<v]


def cubic(h):
    assert h>=3
    N=6*(1<<h); a=[set() for _ in range(N)]
    def add(u,v):
        assert u!=v and v not in a[u] and len(a[u])<3 and len(a[v])<3
        a[u].add(v);a[v].add(u)
    while True:
        deficient=[v for v in range(N) if len(a[v])<3]
        if not deficient: break
        u=deficient[0]; du=bfs(a,u)
        v=next((v for v in deficient[1:] if du.get(v,N)>=h-1),None)
        if v is not None:
            add(u,v);continue
        v=deficient[1] if len(deficient)>1 else u
        assert u!=v or len(a[u])<=1
        dv=bfs(a,v)
        x=next(x for x in range(N) if du.get(x,N)>=h and dv.get(x,N)>=h)
        assert len(a[x])==3
        y=min(a[x]); a[x].remove(y);a[y].remove(x)
        add(u,x);add(v,y)
    # Any component works. A smallest one keeps diagnostics compact.
    unseen=set(range(N)); comps=[]
    while unseen:
        c=set(bfs(a,min(unseen)));unseen-=c;comps.append(c)
    C=sorted(min(comps,key=len)); lab={v:i for i,v in enumerate(C)}
    a=[{lab[w] for w in a[v]} for v in C]
    assert all(len(s)==3 for s in a)
    assert girth(a)>=h
    return a


def switched(a):
    n=len(a)
    for u,v in edge_list(a):
        a[u].remove(v);a[v].remove(u)
        good=v in bfs(a,u)
        a[u].add(v);a[v].add(u)
        if good: break
    else: raise AssertionError('no nonbridge in cubic graph')
    b=[set() for _ in range(2*n)]
    for i in (0,n):
        for x,y in edge_list(a):
            if (x,y)!=(u,v):b[x+i].add(y+i);b[y+i].add(x+i)
    b[u].add(u+n);b[u+n].add(u);b[v].add(v+n);b[v+n].add(v)
    assert all(len(s)==3 for s in b)
    return b,((u,u+n),(v,v+n))


def incidence(n,edges):
    a=[set() for _ in range(n+len(edges))]
    for j,e in enumerate(edges,n):
        for v in e:a[v].add(j);a[j].add(v)
    return a


def graphic_cap(h,Q):
    G,cuts=switched(Q); es=edge_list(G); n=len(es); ids={e:i for i,e in enumerate(es)}
    c1,c2=map(ids.__getitem__,cuts)
    star=[tuple(i for i,e in enumerate(es) if v in e) for v in range(len(G))]
    E=star+[(i+n,j+n,k+n) for i,j,k in star]+[(2*n,c1,c2),(2*n,c1+n,c2+n)]
    A=incidence(2*n+1,E)
    assert all(len(e)==3 for e in E)
    assert max(map(len,A[:2*n+1]))<=3 and len(A[2*n])==2
    assert girth(A)>=2*h
    # Every star-only stopping edge set is a subgraph without degree-one
    # vertices. When small enough, independently check every such set
    # contains a simple-cycle set satisfying the port check with port absent.
    if n<=18:
        cycle=[]
        for s in range(1,1<<n):
            deg=[0]*len(G)
            for i,(u,v) in enumerate(es):
                if s>>i&1:deg[u]+=1;deg[v]+=1
            if 1 in deg:continue
            if all(d in (0,2) for d in deg):
                if ((s>>c1&1)+(s>>c2&1))==1:raise AssertionError('odd cut intersection')
                cycle.append(s)
        for s in stops(n,star):
            if s: assert any(s&t==t for t in cycle)
    return len(Q),len(G),2*n+1,girth(A)


if __name__=='__main__':
    core_audit()
    for h in range(3,9):
        Q=cubic(h)
        print('h, cubic vertices, switched vertices, cap variables, Tanner girth:',h,*graphic_cap(h,Q),flush=True)
