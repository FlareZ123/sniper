#!/usr/bin/env python3
"""Exhaustive two-terminal multigraph ear census, p<=8; Python stdlib only.
Vertices 0 and 1 are ordered terminals. All other degree-two vertices
are suppressed; a multiedge stands for internally disjoint paths.
"""
from collections import Counter, defaultdict
from itertools import combinations


def matrix(edges):
    n = 1 + max(max(a,b) for a,b in edges)
    a = [[0]*n for _ in range(n)]
    for i,j in edges:
        assert i != j
        a[i][j] += 1
        a[j][i] += 1
    return tuple(map(tuple,a))


def edges_of(a):
    return tuple((i,j) for i in range(len(a)) for j in range(i+1,len(a)) for _ in range(a[i][j]))


def canonical(a):
    """Ordered terminals fixed; equitable refinement + exhaustive individualization."""
    n=len(a)
    def refine(part):
        while True:
            new=[]
            for cell in part:
                groups=defaultdict(list)
                for i in cell:
                    # exact multiplicity multiset into each cell
                    sig=tuple(tuple(sorted(a[i][j] for j in c)) for c in part)
                    groups[sig].append(i)
                new.extend(tuple(groups[k]) for k in sorted(groups))
            new=tuple(new)
            if new==part:return new
            part=new
    def rec(part):
        part=refine(part)
        idx=next((k for k,c in enumerate(part) if len(c)>1),None)
        if idx is None:
            order=[c[0] for c in part]
            return tuple(tuple(a[i][j] for j in order) for i in order)
        cell=part[idx]
        # Equal literal rows are interchangeable (not needed for correctness).
        seen=set(); results=[]
        for i in cell:
            # only skip exact twins under transposition, not generic WL equality
            if any(all(a[i][w]==a[j][w] for w in range(n) if w not in (i,j)) for j in seen):
                continue
            seen.add(i)
            results.append(rec(part[:idx]+((i,),tuple(j for j in cell if j!=i))+part[idx+1:]))
        return min(results)
    return rec(((0,),(1,))+((tuple(range(2,n)),) if n>2 else ()))


def path_masks(a, cap=8):
    adj=[[] for _ in a]
    for k,(i,j) in enumerate(edges_of(a)):
        adj[i].append((j,1<<k));adj[j].append((i,1<<k))
    paths=[]
    def dfs(v,seen,mask):
        if v==1:
            paths.append(mask)
            return len(paths)>cap
        for w,e in adj[v]:
            if not ((seen>>w)&1) and dfs(w,seen|(1<<w),mask|e):return True
        return False
    dfs(0,1,0)
    return paths


def cycle_mask(mask,edges):
    deg=Counter(); adj=defaultdict(list)
    for k,(i,j) in enumerate(edges):
        if mask>>k&1:
            deg[i]+=1;deg[j]+=1;adj[i].append(j);adj[j].append(i)
    if not deg or any(d!=2 for d in deg.values()):return False
    seen={next(iter(deg))};stack=list(seen)
    while stack:
        for w in adj[stack.pop()]:
            if w not in seen:seen.add(w);stack.append(w)
    return len(seen)==len(deg)


def profile(a,paths):
    es=edges_of(a)
    groups=defaultdict(list)
    cycles=set()
    covered=set();rectangles=set()
    for i,j in combinations(range(len(paths)),2):
        z=paths[i]^paths[j]
        groups[z].append((i,j))
        if cycle_mask(z,es):cycles.add(z)
    for pairs in groups.values():
        if len(pairs)>=2:
            for i,j in pairs:covered.update((i,j))
            for x,y in combinations(pairs,2):rectangles.add(tuple(sorted(x+y)))
    return len(paths)*(len(paths)-1)//2-len(cycles),len(covered),len(rectangles)


def extensions(a):
    """One ear in the augmented graph, endpoints in K (never marked uv edge).
    Endpoints may be existing vertices, or distinct internal positions of edges.
    Interior of new ear suppressed. All parallel edges are treated identically.
    """
    es=list(edges_of(a)); n=len(a)
    distinct=[k for k,e in enumerate(es) if k==0 or e!=es[k-1]]
    # existing endpoints
    for i,j in combinations(range(n),2):
        yield matrix(es+[(i,j)])
    # existing endpoint and internal position on an edge
    for k in distinct:
        i,j=es[k];rest=es[:k]+es[k+1:]+[(i,n),(n,j)]
        for v in range(n):yield matrix(rest+[(v,n)])
    # both endpoints inside edges, same or distinct (including parallel)
    for k in distinct:
        i,j=es[k]
        yield matrix(es[:k]+es[k+1:]+[(i,n),(n,n+1),(n+1,j),(n,n+1)])
        for l in range(k+1,len(es)):
            if l>k+1 and es[l]==es[l-1]:continue
            x,y=es[l]
            rest=[e for t,e in enumerate(es) if t not in (k,l)]
            yield matrix(rest+[(i,n),(n,j),(x,n+1),(n+1,y),(n,n+1)])


def census(cap=8):
    # each nontrivial ear strictly increases the number of simple terminal paths
    levels={1:{matrix([(0,1)])}}; seen={matrix([(0,1)])}; atoms=[]
    for p in range(1,cap+1):
        layer=levels.get(p,set()); counts=Counter(); cands=0
        for a in sorted(layer):
            paths=path_masks(a,cap);assert len(paths)==p
            d,covered,rects=profile(a,paths)
            if covered==p:
                counts[(p,d)]+=1
                if d in (6,7,8):atoms.append((p,d,a))
            if p==cap or d>8 or rects>2 or p-covered>2*(2-rects):continue
            for b in extensions(a):
                cands+=1
                bpaths=path_masks(b,cap);q=len(bpaths);assert q>p
                if q>cap:continue
                bd,bc,br=profile(b,bpaths)
                if bd>8:continue
                if not (q==6 and bc==6 and bd==8) and (br>2 or q-bc>2*(2-br)):continue
                b=canonical(b)
                if b not in seen:
                    seen.add(b);levels.setdefault(q,set()).add(b)
        print('p',p,'skeletons',len(layer),'extensions',cands,'rectangle profiles',sorted(counts.items()),flush=True)
    return atoms


def comp(total,k,minimum=1):
    if k==0:
        if total==0:yield ()
    elif total>=k*minimum:
        if k==1:yield (total,)
        else:
            for x in range(minimum,total-(k-1)*minimum+1):
                for rest in comp(total-x,k-1,minimum):yield (x,)+rest


def valid_sum(adj):
    n=len(adj);r=n-2;out=0
    for selection in range(1<<r):
        for roots in (1,2,3):
            mask=(selection<<2)|roots
            reached=roots;front=roots
            while front:
                v=(front&-front).bit_length()-1
                front &= front-1
                new=adj[v]&mask&~reached
                reached|=new;front|=new
            out+=reached==mask
    return out


def subdiv(a,lengths):
    es=edges_of(a); n=len(a)+sum(l-1 for l in lengths);adj=[0]*n; next_v=len(a)
    def add(i,j):
        assert not(adj[i]>>j&1), (es,lengths,i,j)
        adj[i]|=1<<j;adj[j]|=1<<i
    for (i,j),l in zip(es,lengths):
        for _ in range(l-1):
            add(i,next_v);i=next_v;next_v+=1
        add(i,j)
    return adj


def check_atoms(atoms):
    counts=Counter();maxima=defaultdict(lambda: -1)
    for p,d,a in atoms:
        es=edges_of(a);n=len(a);m=len(es)
        # Terminal tails have already been peeled in the structural theorem.
        if sum(a[0])<2 or sum(a[1])<2:continue
        # All paths in rectangles implies no length-one terminal path.
        # For a parallel bundle other than uv, at most one edge has length 1.
        # For uv every edge must have length >=2.
        mins=sum((mult if e==(0,1) else mult-1) for e,mult in Counter(es).items())
        rmin=n-2+mins
        rs=[x for x in (p,p+1) if x>=rmin] or [rmin]
        for r in rs:
            for lengths in comp(r-(n-2)+m,m):
                if any(es[k]==es[k-1] and lengths[k]<lengths[k-1] for k in range(1,m)):continue
                if any(e==(0,1) and l==1 for e,l in zip(es,lengths)):continue
                direct=[e for e,l in zip(es,lengths) if l==1]
                if len(set(direct))!=len(direct):continue
                score=valid_sum(subdiv(a,lengths));counts[(p,d,r)]+=1
                maxima[(p,d,r)]=max(maxima[(p,d,r)],score)
                assert score<=2*(1<<r),(p,d,r,a,lengths,score)
    print('ATOM SKELETONS',len(atoms), 'length cases',sum(counts.values()),flush=True)
    for k in sorted(counts):print('validity',k,'tuples',counts[k],'maximum',maxima[k],flush=True)


def count_cycles(adj):
    n=len(adj);count=0
    for s in range(n):
        def dfs(v,seen,length):
            c=int(length>=3 and bool(adj[v]>>s&1))
            for w in range(s+1,n):
                if adj[v]>>w&1 and not seen>>w&1:
                    c+=dfs(w,seen|1<<w,length+1)
            return c
        count+=dfs(s,1<<s,1)
    assert count%2==0
    return count//2


def count_connected(adj):
    count=0
    for mask in range(1,1<<len(adj)):
        f=mask&-mask;seen=f
        while f:
            v=(f&-f).bit_length()-1;f&=f-1
            new=adj[v]&mask&~seen;seen|=new;f|=new
        count+=seen==mask
    return count


def cone_four():
    es=list(combinations(range(4),2)); entries=defaultdict(list)
    for mask in range(64):
        adj=[0]*4
        for k,(i,j) in enumerate(es):
            if mask>>k&1:adj[i]|=1<<j;adj[j]|=1<<i
        e=count_cycles([a|16 for a in adj]+[15])
        entries[e].append((count_connected(adj)-4,tuple(sorted(a.bit_count() for a in adj))))
    result=[]
    for e,vals in sorted(entries.items()):
        f=max(x for x,_ in vals); degrees=sorted({d for x,d in vals if x==f})
        wins=sum(x==f for x,_ in vals)
        result.append((e,f,wins,degrees))
    assert [(e,f) for e,f,_,_ in result]==[(0,0),(1,1),(2,2),(3,3),(6,7),(7,4),(12,8),(13,9),(22,10),(37,11)]
    print('L=4 residual table',result,flush=True)


if __name__=='__main__':
    a=census();check_atoms(a);cone_four()
