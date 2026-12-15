"""Independent exact finite regression for Theorem C and its heterogeneous extension.
No code or expected graph construction copied from Agent56.
Python standard library only. Full literal counts via product; no literal graph materialization.
"""
from itertools import combinations, product
from collections import deque
from math import prod


def tournament(n, arc):
    out = [sum(1 << v for v in range(n) if arc(u, v)) for u in range(n)]
    assert all(not (out[u] >> u & 1) for u in range(n))
    assert all(((out[u] >> v) ^ (out[v] >> u)) & 1 for u,v in combinations(range(n),2))
    return out


def transitive_sets(out, k):
    # Triangles are forbidden; bitsets enumerate every subset.
    n = len(out)
    ts = [[] for _ in range(k+1)]
    triangles = [sum(1<<u for u in t) for t in combinations(range(n),3)
                 if all(sum(bool(out[u] & (1<<v)) for v in t)==1 for u in t)]
    for mask in range(1<<n):
        c=mask.bit_count()
        if c<=k and not any(mask&t==t for t in triangles): ts[c].append(mask)
    return ts


def strong(adj):
    if not adj: return False
    rev=[[] for _ in adj]
    for u, ns in enumerate(adj):
        for v in ns: rev[v].append(u)
    def reach(a):
        visited={0}; q=deque([0])
        while q:
            for v in a[q.popleft()]:
                if v not in visited: visited.add(v); q.append(v)
        return len(visited)
    return reach(adj)==reach(rev)==len(adj)


def support(c): return sum(1<<i for i,x in enumerate(c) if x)


def compose(k,r,s):
    w1=max(r-1,k-r+1); w2=max(s-1,k-s+1)
    def child(t,w):
        return tournament(t+w,lambda x,y:(0<y<t) if x==0 else (x>=t) if y==0 else x<y)
    q=tournament(5,lambda i,j:(j-i)%5 in (1,2))
    chain=tournament(k,lambda x,y:x<y)
    children=[chain, child(r,w1), child(s,w2), chain, chain]
    return q,children


def local_edges(out, masks, rev=False):
    if rev: out=[sum(1<<v for v in range(len(out)) if out[v]>>u&1) for u in range(len(out))]
    allowed=set(masks)
    for a in masks:
        targets=[]
        for u in range(len(out)):
            if a>>u&1:
                for v in range(len(out)):
                    if not a>>v&1 and out[u]>>v&1:
                        b=(a^(1<<u))|(1<<v)
                        if b in allowed: targets.append(b)
        yield targets


def first_blocked(out, ts, k, rev=False):
    for m in range(k):
        masks=ts[m]; idx={a:i for i,a in enumerate(masks)}
        good={idx[b^(1<<v)] for b in ts[m+1] for v in range(len(out)) if b>>v&1}
        pred=[[] for _ in masks]
        for i,ns in enumerate(local_edges(out,masks,rev)):
            for b in ns: pred[idx[b]].append(i)
        q=deque(good)
        while q:
            for j in pred[q.popleft()]:
                if j not in good: good.add(j); q.append(j)
        if len(good)<len(masks): return m
    return k


def check(k,r=3,s=3):
    q,ch=compose(k,r,s)
    for removed in [None,*range(5)]:
        live=[i for i in range(5) if i!=removed]
        assert strong([[j for j,v in enumerate(live) if q[u]>>v&1] for u in live])
    supports={x for level in transitive_sets(q,5) for x in level}
    ts=[transitive_sets(t,k) for t in ch]
    assert all(a[k] for a in ts)
    counts=[c for c in product(range(k+1),repeat=5) if sum(c)==k and support(c) in supports]
    ids={c:j for j,c in enumerate(counts)}
    ce=[]
    for c in counts:
        edges=[]
        for i in range(5):
            if c[i]==0: continue
            for j in range(5):
                if not q[i]>>j&1: continue
                d=list(c); d[i]-=1; d[j]+=1; d=tuple(d)
                if d in ids: edges.append((ids[d],i,j))
        ce.append(edges)
    assert strong([[v for v,_,_ in es] for es in ce])
    nf=[]; ne=[]
    for i in range(5):
        vs=[(c,a) for c in range(len(counts)) for a in ts[i][counts[c][i]]]
        vi={v:j for j,v in enumerate(vs)}
        a_set=[set(a) for a in ts[i]]
        slides={a:ns for level in ts[i] for a,ns in zip(level,local_edges(ch[i],level))}
        adj=[]
        for c,a in vs:
            ns=[vi[c,b] for b in slides[a]]
            m=counts[c][i]
            for d,src,dst in ce[c]:
                if src==i: ns.extend(vi[d,a^(1<<v)] for v in range(len(ch[i])) if a>>v&1)
                elif dst==i: ns.extend(vi[d,a|(1<<v)] for v in range(len(ch[i])) if not a>>v&1 and a|(1<<v) in a_set[m+1])
                else: ns.append(vi[d,a])
            adj.append(ns)
        assert strong(adj)
        nf.append(len(vs));ne.append(sum(map(len,adj)))
    verts=[(i,u) for i in range(5) for u in range(len(ch[i]))]
    def arc(x,y):
        i,u=x; j,v=y
        return bool((ch[i][u]>>v if i==j else q[i]>>j)&1)
    def good(A):
        return all(not (arc(x,y) and arc(y,z) and arc(z,x) or arc(y,x) and arc(x,z) and arc(z,y)) for x,y,z in combinations(A,3))
    A=set([(0,u) for u in range(r+s,k)]+[(1,u) for u in range(r)]+[(2,u) for u in range(s)])
    assert len(A)==k and good(A)
    assert all(not good((A-{u})|{v}) for u in A for v in verts if v not in A and arc(u,v))
    # U5 primeness from all modules, not just degree sequence; then closure under substitution.
    U=tournament(5,lambda i,j: ((i==1 and j==0) or (not(i==0 and j==1) and (j-i)%5 in (1,2))))
    # Correct reversal: remove 0->1; add 1->0.
    assert all(any(len({bool(U[v]>>u&1) for u in range(5) if M>>u&1})>1 for v in range(5) if not M>>v&1)
               for M in range(32) if 2<=M.bit_count()<=4)
    assert sorted(x.bit_count() for x in U)!=sorted(x.bit_count() for x in q)
    ef=[first_blocked(ch[i],ts[i],k) for i in range(5)]
    er=[first_blocked(ch[i],ts[i],k,True) for i in range(5)]
    assert ef==[k,r,s,k,k] and all(x>=y for x,y in zip(er,ef))
    total=sum(prod(len(ts[i][c[i]]) for i in range(5)) for c in counts)
    print(dict(k=k,r=r,s=s,order=len(verts),literal=total,count_vertices=len(counts),count_arcs=sum(map(len,ce)),fiber_vertices=nf,fiber_arcs=ne,forward=ef,reverse=er),flush=True)
    if (k,r,s)==(7,3,3):
        assert total==770444 and len(counts)==140 and sum(map(len,ce))==425
        assert nf==[1520,1933,1933,1520,1520] and ne==[19457,25831,25831,19457,19457]
    if r==s==3 and k in [8,9]: assert total=={8:4842023,9:30692175}[k]

if __name__=='__main__':
    for t in [(7,3,3),(8,3,3),(9,3,3),(9,3,5),(10,4,5)]: check(*t)
