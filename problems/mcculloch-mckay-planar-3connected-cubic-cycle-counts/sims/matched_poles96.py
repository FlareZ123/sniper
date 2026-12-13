"""Exact recurrence and independent small-graph checks, standard library only."""
from itertools import permutations
from collections import defaultdict

V = None

def tri(p, q, r, perm=(0, 1, 2)):
    return (p, q, r, perm)

T = tri(V, V, V)
F = tri(V, V, T, (1, 2, 0))
S = tri(V, T, F, (0, 2, 1))
U0 = tri(V, V, S)
U1 = tri(V, V, tri(T, T, T))

def state(tree):
    if tree is None:
        return (1, 1, 1, 0)
    p, q, r, perm = tree
    a,b,c,d = state(p)
    e,f,g,h = state(q)
    u,v,w,t = state(r)
    raw = (a*e+b*w*f, b*u+a*g*v, f*v+e*u*c)
    return tuple(raw[i] for i in perm)+(d+h+t+c*g*w,)

def macro(p, bit):
    return tri(tri(p, T, T) if bit else tri(p, V, F), V, V)

# Construct literal graphs using three labeled stubs. The three stubs of a
# trivial pole coincide at its single vertex; the edges never do.
PAIRS = ((0,1),(0,2),(1,2))

def graph(tree):
    adj = defaultdict(set)
    def build(t):
        if t is None:
            v = len(adj)
            adj[v] = set()
            return (v,v,v)
        p,q,r,perm = t
        a,b,c = map(build,(p,q,r))
        for i,j in ((a[1],b[1]),(a[2],c[1]),(b[2],c[2])):
            assert i!=j and j not in adj[i]
            adj[i].add(j); adj[j].add(i)
        ends = (a[0],b[0],c[0])
        for pp in permutations(range(3)):
            if all(tuple(sorted((pp[i],pp[j])))==PAIRS[k]
                   for (i,j),k in zip(PAIRS,perm)):
                return tuple(ends[i] for i in pp)
        assert False
    ports = build(tree)
    return dict(adj), ports

def path_count(adj, source, target):
    def walk(v,seen):
        if v==target:
            return 1
        return sum(walk(w,seen|{w}) for w in adj[v]-seen)
    return walk(source,{source})

def cycles(adj):
    # Each simple unoriented cycle is counted twice at its minimum vertex.
    def walk(v,start,seen):
        count = int(len(seen)>=3 and start in adj[v])
        return count+sum(walk(w,start,seen|{w}) for w in adj[v]-seen if w>start)
    count=sum(walk(v,v,{v}) for v in adj)
    assert count%2==0
    return count//2

def independently_check(tree):
    adj,ports=graph(tree)
    assert state(tree)==tuple(path_count(adj,ports[i],ports[j]) for i,j in PAIRS)+(cycles(adj),)
    # Closure is simple, cubic and remains connected after two deletions.
    # Trivial pole has a multigraph closure, so skip it.
    if tree is None: return
    root=len(adj); adj[root]=set(ports)
    assert len(ports)==len(set(ports))==3
    for p in ports: adj[p].add(root)
    assert all(len(ns)==3 for ns in adj.values())
    from itertools import combinations
    for r in range(3):
        for gone in combinations(adj,r):
            keep=set(adj)-set(gone); seen={next(iter(keep))}; todo=list(seen)
            while todo:
                new=(adj[todo.pop()]&keep)-seen; seen|=new; todo+=list(new)
            assert seen==keep
    assert cycles(adj)==sum(state(tree))

assert state(T)==(2,2,2,1)
assert state(F)==(4,4,3,3)
assert state(U0)==(13,24,24,22)
assert state(U1)==(13,24,24,23)
for tree in (V,T,F,S,U0,U1,macro(T,0),macro(T,1)):
    independently_check(tree)

# The digit interval condition is checked with exact integers. For n <= 6
# independently enumerate the sums; for larger n the proved induction suffices.
w,L=1,7
sums=set(range(8))
for n in range(100):
    assert w<=L+1
    if n<6:
        sums={x+j*w for x in sums for j in range(5)}
        assert sums==set(range(L+4*w+1))
    L+=4*w; w=4*w+8

# Exact endpoints for a fixed 6-prism core, using path signatures only.
# Vertices 0..5 and 6..11 form cycles; rungs join i to i+6.
adj={i:{(i//6)*6+(i+1)%6,(i//6)*6+(i-1)%6,(i+6)%12} for i in range(12)}
chains={1:0,5:0,6:0,2:3}
fillers=set(adj)-set(chains)-{0}
assert len(fillers)==7
# Count by directed DFS, choosing every cycle's smallest vertex as root.
def core_cycles():
    def walk(path):
        v=path[-1]; start=path[0]
        if len(path)>=3 and start in adj[v] and path[1]<v: yield path
        for w in adj[v]-set(path):
            if w>start: yield from walk(path+[w])
    for i in adj: yield from walk([i])
C=list(core_cycles())
assert len(C)==cycles(adj)

def endpoint(n):
    a,b,d,L=2,2,1,7
    for _ in range(n):
        L+=4*(b-1); d+=7*b+7; a*=12; b=4*b+5
    base=4*d+7*22
    for cy in C:
        lift=1; large=0
        for j,i in enumerate(cy):
            prev,nxt=cy[j-1],cy[(j+1)%len(cy)]
            if i in chains:
                if chains[i] in (prev,nxt): lift*=a; large+=1
                else: lift*=b
            elif i in fillers:
                ports=sorted(adj[i]); pair=tuple(sorted((ports.index(prev),ports.index(nxt))))
                lift*=(13,24,24)[PAIRS.index(pair)]
        assert large<=3
        base+=lift
    return base,base+L

if __name__=='__main__':
    print('PASS literal graph/path/cycle certificates; digit intervals; prism cycle lift')
    for n in range(7):
        lo,hi=endpoint(n)
        print(n,lo,hi,hi-lo)
