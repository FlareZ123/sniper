"""Exact diagnostics for A143's marked-root cut certificate (not a universal DRS proof)."""
from collections import Counter, deque
from itertools import combinations, product
from random import Random


def distances(g, s, banned=None):
    d = {s: 0}; q = deque([s])
    while q:
        v = q.popleft()
        for w in g[v]:
            if w != banned and w not in d:
                d[w] = d[v] + 1; q.append(w)
    return d


def model(n, edges, r, b, parent=None, rng=None):
    g = [set() for _ in range(n)]
    for u,v in edges:
        assert u != v
        g[u].add(v); g[v].add(u)
    assert all(len(distances(g, (v+1)%n, v)) == n-1 for v in range(n))
    d = [distances(g,s) for s in range(n)]; h = d[r]
    if parent is None:
        parent = {v: rng.choice(sorted(w for w in g[v] if h[w]+1 == h[v])) for v in range(n) if v != r}
    assert set(parent) == set(range(n))-{r}
    assert all(p in g[v] and h[p]+1==h[v] for v,p in parent.items())
    tree = {tuple(sorted((v,p))) for v,p in parent.items()}
    cot = sorted({tuple(sorted((u,v))) for u,v in edges}-tree)
    H = [set() for _ in range(n)]
    for u,v in cot: H[u].add(v); H[v].add(u)
    todo = {v for v in range(n) if H[v]}; free=[]; fixed={r,b}
    while todo:
        C = set(distances(H,min(todo))); todo -= C
        if C & fixed or sum(len(H[v]) for v in C)//2 >= len(C): fixed |= C
        else: free.append(C)
    endpoints={v for v in range(n) if H[v]}
    pairs=[]
    for x,y in combinations(range(n),2):
        if d[b][x]-h[x] != d[b][y]-h[y]: continue
        D={v for v in endpoints if d[v][x]-h[x]!=d[v][y]-h[y]}
        if D & fixed or any(len(D&C)>1 for C in free): continue
        assert D
        if h[x]<h[y]: x,y=y,x
        i,j=h[x],h[y]; assert i-j<=1
        X={v for v in range(n) if d[x][v]+i==h[v]}
        Y={v for v in range(n) if d[y][v]+j==h[v]}
        if i>j:
            owners={v for v in X if H[v] and not any(h[w]>h[v] for w in g[v])}
        elif X&Y:
            J=min(h[v] for v in X&Y)
            owners={u for w in X&Y if h[w]==J for u in H[w] if h[u]+1==J and u in (X^Y)}
        else:
            H0=min(h[v] for v in (X|Y)&endpoints)
            owners={v for v in (X|Y)&endpoints if h[v]==H0}
        assert owners and owners<=D
        pairs.append((x,y,D,owners))
    return g,d,h,parent,cot,H,free,fixed,pairs


def cut(h,parent,cot,M,r,a,b,relaxed=True):
    """Return minimal Horn-closed set containing a, excluding b and r, or None."""
    k=min(h[a],h[b]); outgoing=h[a]<h[b]
    if h[a]==h[b]: return None  # horizontal owner exclusion is separate
    adj=[set() for _ in h]
    for v,p in parent.items():
        adj[p].add(v)
        if v not in M: adj[v].add(p)
    for u,v in cot:
        if h[u]>h[v]: u,v=v,u
        if not relaxed:
            if h[u]<k or (h[u]==k==h[v]):
                adj[u].add(v); adj[v].add(u)
            elif not outgoing and h[u]==k: adj[u].add(v)
        elif h[u]!=h[v]:
            if h[u]<k or (not outgoing and h[u]==k): adj[u].add(v)
            if not outgoing and h[u]<k and v not in M: adj[v].add(u)
    P=set(distances(adj,a))
    return None if r in P or b in P else P


def legal(P,h,parent,cot,M,r,a,b,relaxed):
    if a not in P or b in P or r in P: return False
    if any((p in P and v not in P) or (v in P and p not in P and v not in M) for v,p in parent.items()): return False
    k=min(h[a],h[b]); outgoing=h[a]<h[b]
    for u,v in cot:
        if h[u]>h[v]: u,v=v,u
        if not relaxed:
            if (h[u]<k or h[u]==k==h[v]) and ((u in P)!=(v in P)): return False
            if not outgoing and h[u]==k and u in P and v not in P: return False
        elif h[u]!=h[v]:
            if (h[u]<k or (not outgoing and h[u]==k)) and u in P and v not in P: return False
            if not outgoing and h[u]<k and v not in M and v in P and u not in P: return False
    return True


def test_instance(n,edges,r,b,parent,rng,count):
    g,d,h,par,cot,H,free,fixed,pairs=model(n,edges,r,b,parent,rng)
    count['graphs']+=1; count['pairs']+=len(pairs)
    # Every candidate receives all its own component's other marks. Sample additional
    # previously fixed states; all remaining pairs must agree at the guaranteed marks.
    for C in free:
        extra=set(fixed)
        for K in free:
            if K!=C and rng.randrange(2): extra |= K-{rng.choice(sorted(K))}
        for a in C:
            M=extra|(C-{a}); live=[q for q in pairs if not q[2]&M]
            for w in H[a]:
                if h[a]==h[w]: continue
                count['cuts']+=1
                P=cut(h,par,cot,M,r,a,w,True); Q=cut(h,par,cot,M,r,a,w,False)
                assert Q is None or P is not None
                for R,relaxed in ((P,True),(Q,False)):
                    if R is not None:
                        assert legal(R,h,par,cot,M,r,a,w,relaxed)
                    if n<=8:
                        brute=any(legal({v for v in range(n) if mask>>v&1},h,par,cot,M,r,a,w,relaxed) for mask in range(1<<n))
                        assert brute==(R is not None)
                        count['brute']+=1
                if P is not None:
                    count['certified']+=1; count['strictly_new']+=Q is None
                    assert all(a not in owner for _,_,_,owner in live)
                    count['live_distinguishing']+=any(a in D for _,_,D,_ in live)


def witness():
    edges=[(0,1),(0,6),(1,2),(1,7),(1,12),(1,16),(2,3),(3,4),(4,5),(4,11),(5,6),(7,8),(8,9),(9,10),(9,15),(10,11),(10,17),(11,16),(12,13),(12,16),(12,17),(13,14),(14,15)]
    par={0:1,1:12,2:1,3:2,4:11,5:6,6:0,7:1,8:9,9:15,10:17,11:16,12:13,14:13,15:14,16:12,17:12}
    g,d,h,par,cot,H,free,fixed,pairs=model(18,edges,13,12,par)
    assert cot==[(1,16),(3,4),(4,5),(7,8),(9,10),(10,11)]
    assert [(x,y,D) for x,y,D,_ in pairs]==[(5,4,{1,5,7})]
    M={8,12,13}; P=cut(h,par,cot,M,13,7,8,True)
    assert P=={0,1,2,3,4,5,6,7,10,11,12,16,17}
    assert cut(h,par,cot,M,13,7,8,False) is None
    assert 7 not in pairs[0][3] and 7 in pairs[0][2]
    # Omit 7, and other holes 16,3,9; directly check all vertex signatures.
    marks={12,13}|{v for v in range(18) if H[v] and v not in {7,16,3,9}}
    assert len({tuple(d[s][v]-h[v] for s in sorted(marks)) for v in range(18)})==18


def ear(rng,n):
    k=rng.randint(3,min(7,n)); edges={tuple(sorted((v,(v+1)%k))) for v in range(k)}
    while k<n:
        a,b=rng.sample(range(k),2); z=rng.randint(1,min(4,n-k)); path=[a]+list(range(k,k+z))+[b]
        edges.update(tuple(sorted((u,v))) for u,v in zip(path,path[1:])); k+=z
    for _ in range(rng.randrange(4)):
        edges.add(tuple(sorted(rng.sample(range(n),2))))
    return sorted(edges)


if __name__=='__main__':
    witness(); rng=Random(1436375); count=Counter()
    for _ in range(2200):
        n=rng.randint(4,32); r,b=rng.sample(range(n),2)
        test_instance(n,ear(rng,n),r,b,None,rng,count)
    assert count['strictly_new'] and count['brute'] and count['live_distinguishing']
    print(dict(sorted(count.items())))
