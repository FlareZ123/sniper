"""Exact diagnostics for the universal root-directed shelling theorem.

No numerical LP or hull predicates. Known Santos coarse lifting provides a
nonregular K4,4 triangulation, whose certificate is checked by integer sums.
Every refinement of its 14 coarse cells is extended by relative pulling to
an SEP boundary and joined with a four-edge path-ear, giving 2-connected
G and genuine visible height layers 3 and 5. All shellings are independently
checked via the earlier-ridge/earlier-face criterion.
"""
from collections import defaultdict, Counter, deque
from functools import lru_cache
from itertools import product, combinations
from heapq import heappush, heappop
from math import comb
import sys

def bits(x):
    while x:
        y=x&-x;yield y;x^=y

def bitindices(x):
    return (b.bit_length()-1 for b in bits(x))

def tree_path(s,m,n,e):
    a,b=divmod(e,n);b+=m; adj=[[] for _ in range(m+n)]
    for k in bitindices(s):
        i,j=divmod(k,n);j+=m
        adj[i].append((j,k,1));adj[j].append((i,k,-1))
    seen={a};stack=[(a,[])]
    while stack:
        v,path=stack.pop()
        if v==b:return path
        for w,k,d in adj[v]:
            if w not in seen:seen.add(w);stack.append((w,path+[(k,d)]))
    raise ValueError('not tree')

def connected_forest(N,E):
    parent=list(range(N))
    def root(a):
        while parent[a]!=a:a=parent[a]
        return a
    for a,b in E:
        a=root(a);b=root(b)
        if a==b:return False
        parent[a]=b
    return True

def coarse_refinements():
    m=n=4
    w=[int(i!=j) for i in range(m) for j in range(n)]
    cells={}
    for inds in combinations(range(m*n),m+n-1):
        if not connected_forest(m+n,((i//n,m+i%n) for i in inds)):continue
        s=sum(1<<i for i in inds);tight=s
        for e in range(m*n):
            if s>>e&1:continue
            diff=w[e]-sum(w[k]*d for k,d in tree_path(s,m,n,e))
            if diff<0:break
            if diff==0:tight|=1<<e
        else:cells.setdefault(tight,set()).add(s)
    assert Counter((c.bit_count(),len(S)) for c,S in cells.items())=={(7,1):8,(8,4):6}
    fixed=set();choices=[]
    for c,S in cells.items():
        if len(S)==1:fixed|=S;continue
        # Unique 4-cycle of the cell; remove one of its two positive or negative edges.
        cycle=0
        for e in range(16):
            if c>>e&1 and c^(1<<e) in S:cycle|=1<<e
        assert cycle.bit_count()==4
        e=min(bitindices(cycle));a,b=divmod(e,n)
        plus=sum(1<<k for k in bitindices(cycle) if k//n==a and k%n==b or k//n!=a and k%n!=b)
        minus=cycle^plus
        assert plus.bit_count()==minus.bit_count()==2
        choices.append(({c^b for b in bits(plus)},{c^b for b in bits(minus)}))
    for j in range(64):
        T=fixed.union(*(pair[j>>i&1] for i,pair in enumerate(choices)))
        assert len(T)==comb(6,3)
        yield T

NONREGULAR={33839,33965,34021,34033,34347,36009,36017,36145,36393,36641,38001,38193,42531,42785,46369,50215,50277,54369,58403,62497}
# Signed coefficient vectors written sparsely, index row*4+col, zero-based.
CERT=[((2,13),(1,14)),((3,6),(2,7)),((7,8),(4,11)),((9,12),(8,13)),((4,14),(6,12)),((1,11),(3,9))]

def verify_nonregular(T):
    rows=set()
    for s in T:
        for e in range(16):
            if s>>e&1:continue
            row=[0]*16;row[e]=1
            for k,d in tree_path(s,4,4,e):row[k]-=d
            rows.add(tuple(row))
    total=[0]*16
    for pos,neg in CERT:
        row=tuple(int(i in pos)-int(i in neg) for i in range(16))
        assert row in rows
        for i,x in enumerate(row):total[i]+=x
    assert not any(total)

def compatible(T,U):
    # Directed circulation test: opposing noncommon tree roots form an alternating cycle iff
    # the simplices intersect beyond their common vertices. Common-edge two-cycles ignored.
    # Exact per-noncommon-edge reachability through the remaining directed union.
    adj=[[] for _ in range(8)]
    for e in bitindices(T):adj[e//4].append(e%4+4)
    for e in bitindices(U):adj[e%4+4].append(e//4)
    for e in bitindices(T^U):
        a,b=e//4,e%4+4
        if U>>e&1:a,b=b,a
        seen={b};stack=[b]
        while stack:
            for v in adj[stack.pop()]:
                if v not in seen:seen.add(v);stack.append(v)
        if a in seen:return False
    return True

# For K4,4 all tight facet graphs are spanning and bipartite; potentials have
# edge increments +/-1 by parity. Enumerate potentials using a fixed tree.
ROOTS=[(a,4+b) for a in range(4) for b in range(4)]+[(4+b,a) for a in range(4) for b in range(4)]

def base_facets():
    # Set p[0]=0, all B potentials +/-1; other A via B0.
    out={}
    for B in product((-1,1),repeat=4):
        for inc in product((-1,1),repeat=3):
            p=(0,)+tuple(B[0]+x for x in inc)+B
            if any(abs(p[a]-p[b])!=1 for a in range(4) for b in range(4,8)):continue
            F=sum(1<<e for e,(a,b) in enumerate(ROOTS) if p[a]-p[b]==1)
            out[F]=p[0]-p[4]
    return out

def extend(T,facets):
    F0=(1<<16)-1
    assert F0 in facets
    @lru_cache(None)
    def tri(F):
        if not F:return frozenset([0])
        if F&F0==F:
            rest={s&F for s in T};return frozenset(s for s in rest if not any(s!=u and s&u==s for u in rest))
        e=min(bits(F&~F0))
        faces={F&G for G in facets if F&G!=F}
        fs=[s for s in faces if not s&e and not any(s!=u and s&u==s for u in faces)]
        assert fs
        return frozenset(e|s for f in fs for s in tri(f))
    return {f:tri(f) for f in facets}

# Add i=9 at distance 2 from A0 via 8, j=11 at distance 2 from B0 via 10.
# H is K4,4 plus two length-two pendant paths; G=H+ij is 2-connected.
# Signed bridge roots ordered along i->A0->B0->j.
EAR=[(9,8),(8,0),(4,10),(10,11)]
ALLROOTS=ROOTS+EAR+[(b,a) for a,b in EAR]
N=12;ROOT=11;D=N-1

def visible_fan(facets,tri):
    heights={}
    for F,p in facets.items():
        for signs in product((-1,1),repeat=4):
            h=p+sum(signs)
            if h<=1:continue
            E=sum(1<<(32+k+(0 if s==1 else 4)) for k,s in enumerate(signs))
            for S in tri[F]:
                C=S|E
                assert C.bit_count()==D and connected_forest(N,(ALLROOTS[e] for e in bitindices(C)))
                assert C not in heights
                heights[C]=h
    return heights

def near_component(F):
    adj=[[] for _ in range(N)]
    for e in bitindices(F):
        a,b=ALLROOTS[e];adj[a].append(b);adj[b].append(a)
    seen={ROOT};stack=[ROOT]
    while stack:
        for u in adj[stack.pop()]:
            if u not in seen:seen.add(u);stack.append(u)
    return seen

def verify_shell(heights):
    trees=sorted(heights); M=len(trees);ridge=defaultdict(list)
    for j,S in enumerate(trees):
        for e in bits(S):ridge[S^e].append((j,e.bit_length()-1))
    outgoing=[[] for _ in trees];incoming=[[] for _ in trees];negative=[0]*M
    boundary=0
    for F,L in ridge.items():
        assert 1<=len(L)<=2
        C=near_component(F)
        signs=[]
        for j,e in L:
            a,b=ALLROOTS[e];assert (a in C)!=(b in C)
            signs.append(a in C) # q-coordinate negative iff tail near root
        if len(L)==1:
            boundary+=1;assert not signs[0],('outward boundary',F,L)
        else:
            assert signs[0]!=signs[1]
            k=0 if signs[0] else 1
            j,e=L[k];i,_=L[1-k]
            assert heights[trees[j]]<=heights[trees[i]]
            outgoing[j].append(i);incoming[i].append(j);negative[j]|=1<<e
    outdegree=list(map(len,outgoing));heap=[]
    for i,k in enumerate(outdegree):
        if k==0:heappush(heap,(-heights[trees[i]],i))
    order=[]
    while heap:
        _,i=heappop(heap);order.append(i)
        for j in incoming[i]:
            outdegree[j]-=1
            if outdegree[j]==0:heappush(heap,(-heights[trees[j]],j))
    assert len(order)==M
    assert all(heights[trees[i]]>=heights[trees[j]] for i,j in zip(order,order[1:]))
    # A simplex's earlier-ridge complement is its restriction face R.  If R
    # were contained in any earlier simplex, purity would fail. Check this
    # directly using bitsets of all earlier simplices incident to each ray.
    incidence=[0]*len(ALLROOTS);earlier=0;counts=Counter()
    for k,j in enumerate(order):
        S=trees[j];R=negative[j]
        contained=earlier
        for e in bitindices(R):contained&=incidence[e]
        assert not contained,('shelling violation',k,S,R)
        assert k==0 or R
        counts[heights[S],R.bit_count()]+=1
        for e in bitindices(S):incidence[e]|=1<<k
        earlier|=1<<k
    # Half-open opposite perturbation q' = v-eps*z has single positive at i;
    # compare the exact relative symmetry exponent d-p as a consistency test.
    for (p,r),c in counts.items():assert counts[p,D-p-r]==c
    return M,len(ridge)-boundary,boundary,counts

def main():
    F=base_facets();assert len(F)==30
    seen_nonregular=False;summary=[0,0,0];count=0
    for T in coarse_refinements():
        assert all(compatible(s,t) for s,t in combinations(T,2))
        if T==NONREGULAR:verify_nonregular(T);seen_nonregular=True
        tri=extend(T,F)
        result=verify_shell(visible_fan(F,tri))
        for i in range(3):summary[i]+=result[i]
        count+=1
        if T==NONREGULAR:print('NONREGULAR exact witness; shelling',result,flush=True)
    assert seen_nonregular
    print('PASS',count,'refinements; simplices/internal ridges/boundary ridges',summary,flush=True)
if __name__=='__main__':main()
