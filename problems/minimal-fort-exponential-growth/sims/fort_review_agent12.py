"""Independent exact sanity checks for Agent 12's structural fort results.
The manuscript proofs are analytic; these checks only test small cases.
"""
from itertools import combinations

def adj(n, edges):
    a=[0]*n
    for u,v in edges:
        a[u]|=1<<v; a[v]|=1<<u
    return a

def forts(a):
    n=len(a); out=[]
    for mask in range(1,1<<n):
        if any(f&mask==f for f in out): continue
        if all((a[i]&mask).bit_count()!=1 for i in range(n) if not mask>>i&1): out.append(mask)
    return out

def connected(a):
    seen=1
    while True:
        nxt=seen
        for i in range(len(a)):
            if seen>>i&1:nxt|=a[i]
        if nxt==seen:return seen==(1<<len(a))-1
        seen=nxt

def root_stats(a):
    """root = last vertex; return (clean,dirty,root-free,deficient)."""
    t=len(a)-1; r=1<<t
    h=[x&(r-1) for x in a[:t]]
    ds=[f for f in forts(h) if (f&a[t]).bit_count()==1]
    fs=forts(a)
    clean=sum(bool(f&r) and not any(d&f==d for d in ds) for f in fs)
    dirty=sum(bool(f&r) and any(d&f==d for d in ds) for f in fs)
    return clean,dirty,sum(not f&r for f in fs),len(ds)

def wedge(petals):
    """Each petal adjacency has root last; identify roots."""
    t=sum(len(a)-1 for a in petals); edges=[]; off=0
    for a in petals:
        n=len(a)
        for i in range(n-1):
            for j in range(i+1,n):
                if a[i]>>j&1: edges.append((off+i, t if j==n-1 else off+j))
        off+=n-1
    return adj(t+1,edges)

def count_formula(stats):
    import math
    e,c,b,d=zip(*stats)
    return math.prod(e)+sum(c[i]*math.prod(e[j] for j in range(len(e)) if j!=i) for i in range(len(e)))+sum(b)+sum(d[i]*d[j] for i,j in combinations(range(len(e)),2))

def graph_from_mask(n,mask):
    return adj(n,[edge for i,edge in enumerate(combinations(range(n),2)) if mask>>i&1])

def attach(a,v):
    n=len(a); edges=[(i,j) for i,j in combinations(range(n),2) if a[i]>>j&1]
    return adj(n+2,edges+[(v,n),(n,n+1)])

def check():
    ncases=0; glues=0
    # Every labeled connected graph through n=5 and every choice of v.
    for n in range(1,6):
        for mask in range(1<<(n*(n-1)//2)):
            a=graph_from_mask(n,mask)
            if not connected(a):continue
            fs=forts(a)
            for v in range(n):
                p=attach(a,v)
                assert root_stats(p)[0]==sum(f>>v&1 for f in fs),(n,mask,v)
                ncases+=1
    # 2- and 3-vertex nonroot padding petals.
    p2=adj(3,[(0,1),(0,2)])
    p3=adj(4,[(0,1),(1,2),(0,3),(1,3),(2,3)])
    assert root_stats(p2)==(1,0,0,1)
    assert root_stats(p3)==(1,0,1,0)
    # Complement path petals, independently encoded.
    a=adj(6,[(i,j) for i,j in combinations(range(6),2) if (i,j) not in [(0,1),(1,2),(3,4)]])
    b=adj(7,[(i,j) for i,j in combinations(range(7),2) if (i,j) not in [(0,1),(1,2),(3,4),(4,5)]])
    assert root_stats(a)==(8,0,6,0)
    assert root_stats(b)==(13,0,14,0)
    c=attach(adj(3,[(0,1),(1,2),(0,2)]),0)
    for ps in ((a,b),(a,p2,p2),(b,p3,p2),(c,c),(c,p2,p3),(p2,p3,p3),(a,c)):
        assert len(forts(wedge(ps)))==count_formula([root_stats(p) for p in ps]);glues+=1
    # Both original irrelevance witnesses (minimal forts by masks).
    a=adj(5,[(0,1),(0,2),(1,2),(0,3),(3,4)])
    assert set(forts(a))=={6,19,21}
    b=adj(6,[(0,1),(0,2),(1,2),(0,4),(0,5),(1,3)])
    assert set(forts(b))=={14,28,44,48}
    print('PASS',ncases,'rooted attachments,',glues,'wedges, both irrelevance witnesses')

if __name__=='__main__':check()
