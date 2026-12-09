from collections import Counter
from random import Random
from itertools import combinations

rng = Random(20261203)
checked = adjacent = nonadjacent = 0
for trial in range(96):
    n = rng.randrange(3, 8)
    edges = [(i, rng.randrange(i), rng.randrange(1, 5)) for i in range(1, n)]
    adj = [[] for _ in range(n)]
    for i, (u, v, w) in enumerate(edges):
        adj[u].append((v, i)); adj[v].append((u, i))
    weights = [w for _, _, w in edges]
    path = {}
    for u in range(n):
        stack = [(u, -1, 0)]
        while stack:
            v, par, bits = stack.pop(); path[u, v] = bits
            for w, i in adj[v]:
                if w != par: stack.append((w, v, bits | (1 << i)))
    def length(bits): return sum(w for i,w in enumerate(weights) if bits >> i & 1)
    def d(u,v): return length(path[u,v])
    marks = [rng.randrange(1, 3) if len(adj[v])==1 else rng.randrange(0, 3) for v in range(n)]
    labels = [v for v in range(n) for _ in range(marks[v])]
    def poly(root, allowed, base=0):
        out = Counter()
        for mask in range(1 << len(allowed)):
            bits=base
            for i,v in enumerate(allowed):
                if mask >> i & 1: bits |= path[root,v]
            out[mask.bit_count(),length(bits)-length(base)] += 1
        return out
    def shift(poly, a): return Counter({(k,b+a):v for (k,b),v in poly.items()})
    def twice(poly): return Counter({k:2*v for k,v in poly.items()})
    for u,v in combinations([i for i in range(n) if marks[i]],2):
        a=d(u,v); s=[(d(u,x)-d(v,x)+a)//2 for x in labels]
        r=[d(u,x)-sx for x,sx in zip(labels,s)]
        deficit=sum(rx*rx+(rx+a)**2-d(u,x)**2-d(v,x)**2 for x,rx in zip(labels,r))
        assert deficit==2*sum(sx*(a-sx) for sx in s)
        checked+=1
        if len([i for i in range(n) if path[u,i] | path[i,v] == path[u,v]]) == 2:
            adjacent+=1; assert deficit==0
            # Independently enumerate subset hulls on both sides and on the whole path.
            A=poly(u,[x for x,sx in zip(labels,s) if sx==0]); B=poly(v,[x for x,sx in zip(labels,s) if sx==a]); P=poly(u,labels,path[u,v]); H=poly(u,labels)+poly(v,labels)
            assert H+shift(A+B,a)==twice(shift(P,a))+A+B
            prod=Counter()
            for (j,b),x in A.items():
                for (k,c),y in B.items(): prod[j+k,b+c]+=x*y
            assert P==prod
        else:
            nonadjacent+=1
            # No unmarked degree-two core vertices in the theorem; exclude such paths here.
            if all(marks[i] or len(adj[i])!=2 for i in range(n)): assert deficit>0
print(f'96 random integer-weight marked cores; {checked} pair identities; {adjacent} adjacent exact polynomial/product identities; {nonadjacent} longer paths; PASS')
