"""Exact finite base for the signed subcubic (8,5) theorem.
Python 3.10+ standard library only. No external graph catalog or solver.
Every accepted witness is rechecked by direct signed propagation.
"""
from itertools import combinations
from functools import lru_cache
from collections import defaultdict

def verts(mask):
    while mask:
        lsb = mask & -mask
        yield lsb.bit_length()-1
        mask ^= lsb

def edges(G):
    return [(u,v) for u,adj in enumerate(G) for v in verts(adj) if u<v]

def refine(G):
    col=tuple(x.bit_count() for x in G)
    while True:
        sig=[(col[v],tuple(sorted(col[u] for u in verts(G[v])))) for v in range(len(G))]
        ids={s:i for i,s in enumerate(sorted(set(sig)))}
        new=tuple(ids[s] for s in sig)
        if len(set(new))==len(set(col)):
            return new
        col=new

def iso(G,H,c,d):
    n=len(G)
    if sorted(c)!=sorted(d):return False
    image=[-1]*n
    target=[tuple(v for v in range(n) if d[v]==c[u]) for u in range(n)]
    def rec(used,remaining):
        if not remaining:return True
        u=max(verts(remaining),key=lambda u:((G[u]&~remaining).bit_count(),-len(target[u])))
        for v in target[u]:
            if used>>v&1:continue
            if any(((G[u]>>w)&1)!=((H[v]>>image[w])&1) for w in range(n) if image[w]>=0):continue
            image[u]=v
            if rec(used|(1<<v),remaining^(1<<u)):return True
            image[u]=-1
        return False
    return rec(0,(1<<n)-1)

def extend_graphs(prev):
    groups=defaultdict(list)
    for G in prev:
        n=len(G)
        free=[i for i in range(n) if G[i].bit_count()<3]
        for k in range(1,min(3,len(free))+1):
            for S in combinations(free,k):
                H=list(G)+[sum(1<<v for v in S)]
                for v in S:H[v]|=1<<n
                H=tuple(H)
                c=refine(H)
                key=(tuple(sorted(x.bit_count() for x in H)),tuple(sorted(c)))
                if not any(iso(H,J,c,d) for J,d in groups[key]):
                    groups[key].append((H,c))
    return [G for L in groups.values() for G,c in L]

def connected_after_delete_edge(G,u,v):
    H=list(G);H[u]^=1<<v;H[v]^=1<<u
    seen=1;todo=1
    while todo:
        b=todo&-todo;todo^=b
        add=H[b.bit_length()-1]&~seen
        todo|=add;seen|=add
    return seen==(1<<len(G))-1

def bridgeless(G):
    return all(connected_after_delete_edge(G,u,v) for u,v in edges(G))

def sign_data(G):
    n=len(G);tree=set();seen=1;todo=[0]
    while todo:
        u=todo.pop()
        for v in verts(G[u]&~seen):
            seen|=1<<v;todo.append(v);tree.add(tuple(sorted((u,v))))
    chords=[e for e in edges(G) if e not in tree]
    label=[[0]*n for _ in range(n)]
    for i,(u,v) in enumerate(chords):label[u][v]=label[v][u]=1<<i
    constraints=[]
    for mask in range(1<<n):
        seen=0;pot=[0]*n;cycles=set()
        for r in verts(mask):
            if seen>>r&1:continue
            seen|=1<<r;todo=[r]
            while todo:
                u=todo.pop()
                for v in verts(G[u]&mask):
                    p=pot[u]^label[u][v]
                    if seen>>v&1:
                        if p!=pot[v]:cycles.add(p^pot[v])
                    else:
                        seen|=1<<v;pot[v]=p;todo.append(v)
        constraints.append(tuple(cycles))
    return chords,label,constraints

def excluded(G,label,sig):
    n=len(G)
    if n==4 and all(a.bit_count()==3 for a in G):
        V=list(range(4));q=[r[:] for r in label]
    elif n==5 and sorted(a.bit_count() for a in G)==[2,3,3,3,3]:
        t=next(i for i,a in enumerate(G) if a.bit_count()==2)
        u,v=verts(G[t])
        if G[u]>>v&1:return False
        V=[i for i in range(5) if i!=t];q=[r[:] for r in label]
        q[u][v]=q[v][u]=q[u][t]^q[t][v]
        if not all((a,b)==(min(u,v),max(u,v)) or G[a]>>b&1 for a,b in combinations(V,2)):return False
    else:return False
    return all((sig&(q[a][b]^q[b][c]^q[c][a])).bit_count()%2==1 for a,b,c in combinations(V,3))

def balanced_masks(n,constraints,sig):
    return [m for m in range(1<<n) if all((sig&q).bit_count()%2==0 for q in constraints[m])]

def exact_cover(n,allowed):
    good=set(allowed);full=(1<<n)-1
    maximal=[m for m in allowed if all((m|(1<<i)) not in good for i in verts(full^m))]
    cuts=tuple(sorted((full^m for m in maximal),key=lambda d:(d.bit_count(),d)))
    ix={d:tuple(verts(d)) for d in cuts}
    minlen=min(d.bit_count() for d in cuts)
    @lru_cache(None)
    def search(cap,k):
        if k==0:return ()
        if sum(cap)<k*minlen:return None
        avail=[d for d in cuts if all(cap[i]>0 for i in ix[d])]
        if not avail:return None
        for d in avail:
            if all(cap[i]>=k for i in ix[d]):return (d,)*k
        avail.sort(key=lambda d:sum(6//cap[i] for i in ix[d]))
        for d in avail:
            c=list(cap)
            for i in ix[d]:c[i]-=1
            r=search(tuple(c),k-1)
            if r is not None:return (d,)+r
        return None
    d=search((3,)*n,8)
    return None if d is None else tuple(full^m for m in d)

def verify_balanced(G,label,sig,mask):
    # Independent direct sign propagation, without precomputed cycle constraints.
    seen=0;p=[0]*len(G)
    for r in verts(mask):
        if seen>>r&1:continue
        seen|=1<<r;todo=[r]
        while todo:
            u=todo.pop()
            for v in verts(G[u]&mask):
                want=p[u]^((label[u][v]&sig).bit_count()%2)
                if seen>>v&1:
                    if p[v]!=want:return False
                else:
                    p[v]=want;seen|=1<<v;todo.append(v)
    return True

def run_small():
    graphs=[(0,)];total=passed=bad=0;report=[]
    for n in range(1,10):
        if n>1:graphs=extend_graphs(graphs)
        ng=nc=npas=nbad=0
        if n>=3:
            for G in graphs:
                if not bridgeless(G):continue
                ng+=1
                chords,label,cs=sign_data(G)
                for sig in range(1<<len(chords)):
                    nc+=1
                    al=balanced_masks(n,cs,sig)
                    if excluded(G,label,sig):
                        assert max(m.bit_count() for m in al)==(2 if n==4 else 3)
                        nbad+=1
                        continue
                    cert=exact_cover(n,al)
                    assert cert is not None,(n,G,sig)
                    assert len(cert)==8
                    assert all(verify_balanced(G,label,sig,m) for m in cert)
                    assert all(sum((m>>v)&1 for m in cert)>=5 for v in range(n))
                    npas+=1
        total+=nc;passed+=npas;bad+=nbad
        report.append((n,len(graphs),ng,nc,npas,nbad))
    return report,total,passed,bad

if __name__=="__main__":
    report,total,passed,bad=run_small()
    expected=[(1,1,0,0,0,0),(2,1,0,0,0,0),(3,2,1,2,2,0),(4,6,3,14,13,1),(5,10,4,18,17,1),(6,29,10,78,78,0),(7,64,18,154,154,0),(8,194,49,618,618,0),(9,531,115,1742,1742,0)]
    assert report==expected
    assert (total,passed,bad)==(2626,2624,2)
    print("n connected bridgeless switching_classes passed excluded")
    for row in report:print(*row)
    print("PASS:",passed,"admissible classes;",bad,"excluded of",total)
