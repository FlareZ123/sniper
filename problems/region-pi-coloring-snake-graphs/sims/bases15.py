"""Exact pi-coloring decision for standard one-polygon-per-edge snake bases."""
from itertools import combinations, combinations_with_replacement
from functools import lru_cache
import random


def harmonious(sizes, q):
    if q < 0: return False
    p = sorted(sizes, reverse=True)
    if sum(p) > q*(q-1)//2: return False
    total = 0
    for j, x in enumerate(p[:q], 1):
        total += x
        if total > j*q-j*(j+1)//2: return False
    return True


def cactus_decide(sizes, b, q):
    """q+1 colors, sizes>=3 cycle lengths, b bridges; all base cycles nonnested."""
    if q < b: return False
    p = sorted(sizes, reverse=True)
    k = len(p)
    if not k: return True
    states = {(0, 0)}  # total size and count of zero-colored far hubs
    total = 0
    for i, x in enumerate(p, 1):
        total += x
        out = set()
        for zsum, zcnt in states:
            kept = i-zcnt
            s = total-zsum
            if s <= q*(q-1)//2 and (kept>q or s <= kept*q-kept*(kept+1)//2):
                out.add((zsum, zcnt))
            if zsum+x+b <= q:
                out.add((zsum+x, zcnt+1))
        states = out
    return any(not (b==0 and zcnt==1 and (k==1 or zsum==q)) for zsum, zcnt in states)


def cactus_decide_subsets(sizes, b, q):
    for mask in range(1<<len(sizes)):
        zero=[s for i,s in enumerate(sizes) if mask>>i&1]
        if b+sum(zero)>q:continue
        if b==0 and len(zero)==1 and (len(sizes)==1 or sum(zero)==q):continue
        if harmonious([s for i,s in enumerate(sizes) if not(mask>>i&1)], q):return True
    return False


def bits(colors):
    m=0
    for c in colors: m |= 1<<c
    return m


def necklace_decide(arcs, h):
    """Each block (a,b) has a private hub and a/b petals to global hubs O,I.
    O and I not adjacent, all a,b>=1 and a+b>=3. h-color feasibility.
    Compress each petal bundle to a subset of colors, then transfer signature masks.
    """
    if not arcs or h < 1: return False
    for beta in range(min(h,2)): # by palette symmetry fix O=0, I=0 or 1
        states={(0,1,1<<beta)}  # finished signatures, O's partial set, I's partial set
        for a,b in arcs:
            local=set()
            for c in range(h):
                A=[x for x in range(h) if x not in (0,c)]
                B=[x for x in range(h) if x not in (beta,c)]
                for xs in combinations(A,a):
                    for ys in combinations(B,b):
                        sig=[bits((0,c,x)) for x in xs]
                        sig.extend(bits((beta,c,y)) for y in ys)
                        sig.append(bits((c,*xs,*ys)))
                        if len(set(sig))!=len(sig):continue
                        local.add((bits(sig),bits(xs),bits(ys)))
            out=set()
            for m,u,v in states:
                for l,x,y in local:
                    if not (m&l):out.add((m|l,u|x,v|y))
            states=out
            if not states:break
        if any(u!=v and not (m>>u&1) and not (m>>v&1) for m,u,v in states):return True
    return False


def graph_from_bundles(groups, hubs, b=0):
    adj=[set() for _ in range(hubs+len(groups))]
    def add_petals(ends,n):
        for _ in range(n):
            w=len(adj);adj.append(set(ends))
            for u in ends:adj[u].add(w)
    for i,counts in enumerate(groups):
        for j,c in enumerate(counts):add_petals([j,hubs+i],c)
    add_petals([0],b)
    return adj


def brute(adj,h):
    n=len(adj);N=[adj[v]|{v} for v in range(n)]
    order=sorted(range(n),key=lambda v:(-len(adj[v]),v))
    rank={v:i for i,v in enumerate(order)}
    finishes=[[] for _ in range(n)]
    for v in range(n):finishes[max(rank[w] for w in N[v])].append(v)
    col=[-1]*n;sig={}
    prev={};last={}
    for v in order:
        key=frozenset(adj[v]);prev[v]=last.get(key);last[key]=v
    def go(i,used):
        if i==n:return True
        v=order[i]
        lo=0 if prev[v] is None else col[prev[v]]+1
        for c in range(lo,min(h,used+1)):
            if any(col[w]==c for w in adj[v]):continue
            col[v]=c;added=[];ok=True
            for u in finishes[i]:
                s=bits(col[w] for w in N[u])
                if s in sig:
                    if N[sig[s]]!=N[u]:ok=False;break
                else:sig[s]=u;added.append(s)
            if ok and go(i+1,max(used,c+1)):return True
            for s in added:del sig[s]
            col[v]=-1
        return False
    return go(0,0)


def harmonious_brute(sizes,q):
    p=sorted(sizes,reverse=True)
    pairs=[(i,j) for i in range(q) for j in range(i+1,q)]
    incident=[[1<<k for k,e in enumerate(pairs) if c in e] for c in range(q)]
    @lru_cache(None)
    def go(i,mask):
        if i==len(p):return True
        for a in range(q):
            for combi in combinations([e for e in incident[a] if not e&mask],p[i]):
                if go(i+1,mask|sum(combi)):return True
        return False
    return go(0,0)


def partitions(n,hi):
    if not n:yield ();return
    for v in range(min(n,hi),0,-1):
        for p in partitions(n-v,v):yield (v,*p)


def main():
    hc=0
    for q in range(1,6):
        for m in range(q*(q-1)//2+2):
            for p in partitions(m,max(1,q)):
                assert harmonious(p,q)==harmonious_brute(p,q),(p,q)
                hc+=1
    print('harmonious exhaustive',hc,flush=True)
    rng=random.Random(15);dc=0
    for _ in range(5000):
        k=rng.randrange(0,13);p=[rng.randrange(3,14) for _ in range(k)]
        b=rng.randrange(0,10);q=rng.randrange(0,31)
        assert cactus_decide(p,b,q)==cactus_decide_subsets(p,b,q),(p,b,q)
        dc+=1
    print('cactus DP subset comparisons',dc,flush=True)
    cs=0
    for k in range(0,4):
        for p in combinations_with_replacement(range(3,6),k):
            for b in range(0,3):
                if sum(p)+b+k+1>17:continue
                adj=graph_from_bundles([(x,) for x in p],1,b)
                for h in range(1,min(9,len(adj))+1):
                    a=cactus_decide(p,b,h-1);v=brute(adj,h)
                    assert a==v,(p,b,h,a,v)
                    cs+=1
                    if a:break
    print('cactus graph comparisons',cs,flush=True)
    nc=0
    pairs=[(1,2),(2,1),(1,3),(2,2),(3,1)]
    for k in range(1,4):
        for arcs in combinations_with_replacement(pairs,k):
            if sum(sum(x) for x in arcs)+k+2>15:continue
            adj=graph_from_bundles(arcs,2)
            for h in range(1,min(7,len(adj))+1):
                a=necklace_decide(arcs,h);v=brute(adj,h)
                assert a==v,(arcs,h,a,v)
                nc+=1
                if a:break
    print('necklace graph comparisons',nc,flush=True)

if __name__=='__main__':main()
