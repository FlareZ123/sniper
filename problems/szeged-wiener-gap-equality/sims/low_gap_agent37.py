#!/usr/bin/env python3
"""Independent exact low-gap census via BFS exceptional skeletons + dominated additions.
No external graph library.  Vertices are integers 0,...,n-1; graph = tuple of neighbor bitmasks.
"""
from itertools import combinations
from functools import lru_cache
from collections import Counter, defaultdict
import time

def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit

def graph(n, edges):
    a=[0]*n
    for u,v in edges:
        assert u!=v
        a[u]|=1<<v; a[v]|=1<<u
    return tuple(a)

def edges(a):
    return [(u,v) for u,mask in enumerate(a) for v in vertices(mask) if u<v]

def connected(a, omit=-1):
    left=((1<<len(a))-1) & ~(1<<omit if omit>=0 else 0)
    if left==0: return True
    todo=left&-left; left^=todo
    while todo:
        u=(todo&-todo).bit_length()-1; todo^=1<<u
        add=a[u]&left; todo|=add; left^=add
    return left==0

def biconnected(a):
    return len(a)>=3 and min(x.bit_count() for x in a)>=2 and all(connected(a,i) for i in range(len(a)))

def nested(a):
    closed=[m|(1<<i) for i,m in enumerate(a)]
    return any(i!=j and x&~y==0 for i,x in enumerate(closed) for j,y in enumerate(closed))

def distances(a):
    n=len(a); d=[]
    for i in range(n):
        row=[n]*n; row[i]=0; front=1<<i; unseen=((1<<n)-1)^front; k=0
        while front:
            k+=1; q=0
            for u in vertices(front): q|=a[u]
            front=q&unseen; unseen^=front
            for v in vertices(front): row[v]=k
        assert unseen==0
        d.append(row)
    return d

def gap(a, root=False):
    n=len(a); d=distances(a); ee=edges(a)
    w=sum(d[u][v] for u in range(n) for v in range(u+1,n))
    sz=0
    for u,v in ee:
        s=t=0
        for x in range(n):
            s+=d[x][u]<d[x][v]; t+=d[x][v]<d[x][u]
        sz+=s*t
    if root:
        c=sum(sum((d[0][u]<d[0][v] and d[x][u]>d[x][v]) or (d[0][v]<d[0][u] and d[x][v]>d[x][u]) for u,v in ee)-d[0][x] for x in range(1,n))
        return sz-w,c
    return sz-w

def independent_good_gap(a):
    d=distances(a); ee=edges(a); n=len(a)
    return sum(sum((d[x][u]-d[x][v])*(d[y][u]-d[y][v])<0 for u,v in ee)-d[x][y] for x in range(n) for y in range(x+1,n))

def iso(a,b):
    """Exhaustive injective partial adjacency matches; degree and neighbor-degree multiset are necessary filters only."""
    n=len(a)
    if n!=len(b): return False
    da=[x.bit_count() for x in a]; db=[x.bit_count() for x in b]
    sa=[(da[i],tuple(sorted(da[j] for j in vertices(a[i])))) for i in range(n)]
    sb=[(db[i],tuple(sorted(db[j] for j in vertices(b[i])))) for i in range(n)]
    if sorted(sa)!=sorted(sb): return False
    order=sorted(range(n),key=lambda i:(sa.count(sa[i]),-da[i],i))
    cand=[[j for j in range(n) if sa[i]==sb[j]] for i in order]
    def go(t,used,img):
        if t==n: return True
        i=order[t]
        for j in cand[t]:
            if used>>j&1: continue
            if all((a[i]>>order[s]&1)==(b[j]>>img[s]&1) for s in range(t)):
                if go(t+1,used|(1<<j),img+[j]): return True
        return False
    return go(0,0,[])

def signature(a):
    return tuple(sorted(x.bit_count() for x in a))

class Distinct:
    def __init__(self): self.buckets=defaultdict(list)
    def add(self,a):
        group=self.buckets[signature(a)]
        if any(iso(a,b) for b in group): return False
        group.append(a); return True
    def list(self): return [a for g in self.buckets.values() for a in g]

@lru_cache(None)
def trees(n):
    """Every rooted unordered tree on n vertices, as a tuple of sorted child trees."""
    if n==1: return ((),)
    options=sorted((k,t) for k in range(1,n) for t in trees(k))
    def grow(rem,start):
        if rem==0:
            yield (); return
        for j in range(start,len(options)):
            k,t=options[j]
            if k>rem: break
            for tail in grow(rem-k,j): yield (t,)+tail
    return tuple(grow(n-1,0))

def rooted(t):
    par=[]; dep=[]
    def visit(t,p,d):
        i=len(par); par.append(p);dep.append(d)
        for c in t: visit(c,i,d+1)
    visit(t,-1,0); return par,dep

def path_mask(i,j,par,dep):
    # bit k represents the tree edge to nonroot vertex k.
    mask=0
    while i!=j:
        if dep[i]>=dep[j]: mask|=1<<i; i=par[i]
        else: mask|=1<<j; j=par[j]
    return mask

def nonnested_low(n):
    found=Distinct(); stats=Counter(); full=((1<<n)-1)^1
    for t in trees(n):
        par,dep=rooted(t); te=[(i,par[i]) for i in range(1,n)]
        v=[];h=[];s=[]
        for i,j in combinations(range(n),2):
            if par[i]==j or par[j]==i: continue
            diff=abs(dep[i]-dep[j])
            if diff>1: continue
            if diff==1: v.append((i,j,path_mask(i,j,par,dep)))
            elif par[i]==par[j]: s.append((i,j))
            else: h.append((i,j,path_mask(i,j,par,dep)))
        # c(root)<=4: V<=2; every different-parent horizontal edge costs >=1,
        # and if V=0 every such edge costs 2. Hence (V,H) in these ranges.
        for nv in range(3):
            for vs in combinations(v,nv):
                vm=0
                for _,_,m in vs: vm|=m
                maxh=2 if nv<=1 else 0
                for nh in range(maxh+1):
                    for hs in combinations(h,nh):
                        stats['exception choices']+=1
                        mask=vm
                        for _,_,m in hs: mask|=m
                        if mask!=full: continue
                        stats['cover choices']+=1
                        base=te+[(i,j) for i,j,_ in vs+hs]
                        for sm in range(1<<len(s)):
                            stats['sibling choices']+=1
                            a=graph(n,base+[s[i] for i in vertices(sm)])
                            if nested(a) or not biconnected(a): continue
                            stats['nonnested biconnected']+=1
                            z,c=gap(a,True)
                            if z>2*n or c>4: continue
                            assert z==independent_good_gap(a)
                            stats['low gap labelled hits']+=1
                            found.add(a)
    return found.list(),stats

def extend(a,mask):
    n=len(a)
    return tuple(a[i]|((1<<n) if (mask>>i)&1 else 0) for i in range(n))+(mask,)

def dominated_mask(a,mask):
    return mask.bit_count()>=2 and any(mask & ~(a[i]|(1<<i))==0 for i in vertices(mask))

def all_low(maxn=10):
    previous=[]
    allrep={}
    for n in range(3,maxn+1):
        start=time.time()
        base,stats=nonnested_low(n)
        found=Distinct()
        for a in base: found.add(a)
        # n=3 only K3. At later orders every nested low-gap graph has a
        # 2-connected dominated deletion (the irreducible-cut proof),
        # possibly complete; deletion gain >=2 if the remainder noncomplete.
        tests=hits=0
        if n==3: found.add(graph(3,combinations(range(3),2)))
        else:
            for a in previous:
                for mask in range(1<<len(a)):
                    if not dominated_mask(a,mask): continue
                    tests+=1
                    b=extend(a,mask); z=gap(b)
                    if z<=2*n:
                        hits+=1
                        assert biconnected(b) and z==independent_good_gap(b)
                        found.add(b)
        previous=found.list();allrep[n]=previous
        hist=dict(sorted(Counter(gap(a) for a in previous).items()))
        print(f'n={n}: rooted trees={len(trees(n))} nonnested={len(base)} skeleton stats={dict(stats)}; dominated tests={tests} hits={hits}; classes={len(previous)} gap_hist={hist}; seconds={time.time()-start:.3f}',flush=True)
    return allrep

def cycle_family(r,s):
    ee=[(0,1),(1,2),(2,3),(3,0)]; n=4+r+s
    ee+=list(combinations([0,1]+list(range(4,4+r)),2))
    ee+=list(combinations([1,2]+list(range(4+r,n)),2))
    return graph(n,ee)

def chain_cone(sizes):
    ee=[]; nxt=1; last=None
    for k in sizes:
        block=([last] if last is not None else [])+list(range(nxt,nxt+k-(last is not None)))
        nxt=max(block)+1; last=block[-1]
        ee+=list(combinations(block,2))
    ee += [(0,i) for i in range(1,nxt)]
    return graph(nxt,ee)

CHAINS=[(2,2,2,2,2,2,2,2),(3,2,2,2,2,3),(2,2,2,2,2,2,3),(4,2,2,4),(3,2,2,2,4),(2,2,2,2,2,4),(3,2,2,5),(2,2,2,2,5),(2,2,2,6),(2,2,7)]
if __name__=='__main__':
    reps=all_low()
    eq=[a for a in reps[10] if gap(a)==20]
    expected=[cycle_family(r,6-r) for r in range(4)]+[chain_cone(s) for s in CHAINS]
    assert len(eq)==len(expected)==14
    assert all(sum(iso(a,b) for b in eq)==1 for a in expected)
    assert all(sum(iso(a,b) for b in expected)==1 for a in eq)
    # The only low-gap non-equality graphs at n=10 are the three exceptions.
    assert Counter(gap(a) for a in reps[10])==Counter({20:14,14:2,0:1})
    print('PASS: independent low-gap census, n=10 equality types exact')
    import json
    with open('low_gap_representatives.json','w') as f: json.dump(reps,f)
