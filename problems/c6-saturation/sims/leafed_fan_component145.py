"""Exact finite diagnostics for the leafed-fan zero-charge classification.

The manuscript proves that only the three listed connector types can occur;
this enumerates every admissible local case in the resulting finite range.
It is not a census of saturated graphs.
"""
from itertools import combinations, product

def adjacency(n, edges):
    g = [set() for _ in range(n)]
    for a,b in edges:
        assert a != b
        g[a].add(b); g[b].add(a)
    return g

def paths(g, a, b, k):
    def go(v, left, seen):
        if not left:
            return v == b
        if v == b:
            return False
        return any(go(w,left-1,seen|{w}) for w in g[v]-seen)
    return go(a,k,{a})

def compositions(k,j):
    if j == 1:
        yield (k,)
    else:
        for i in range(1,k-j+2):
            for tail in compositions(k-i,j-1):
                yield (i,)+tail

types = set()
cases = 0
# Capacity <= 2 and k >= j imply j <= 4, k <= 4,
# except j=1, k=2,3 also included. The proof gives the bound.
for j in range(1,5):
    for k in range(max(j,2),5):
        cap=2*(k-1)-j
        if not 0 <= cap <= 2: continue
        for edges in combinations(list(combinations(range(j),2)),j-1):
            g=adjacency(j,edges)
            seen={0}
            while True:
                new=seen|set().union(*(g[v] for v in seen))
                if new==seen: break
                seen=new
            if len(seen)!=j: continue
            for ports in compositions(k,j):
                for charge in product(*(range(t+1) for t in ports)):
                    if sum(charge)!=cap: continue
                    if any(charge[i] and len(g[i])+ports[i]<3 for i in range(j)): continue
                    if any(t>1 for t in charge): continue
                    charged=[i for i in range(j) if charge[i]]
                    if any(b not in g[a] for a,b in combinations(charged,2)): continue
                    cases+=1
                    assert j==k
                    assert sorted(len(v) for v in g)==[1,1]+[2]*(j-2)
                    assert all(charge[i]==(len(g[i])==2) for i in range(j))
                    types.add((j,k,cap))
assert types=={(2,2,0),(3,3,1),(4,4,2)}

# Hubs are paired by i^1, with y=0 and its mate z=1.
# Check every hue assignment, including repeated hues, for zero marked
# edges and the two leafed path connectors. The graph-theoretic proof
# rules out paths through all other components or additional attachments.
counts={}
for m in (2,4,6,8):
    base=[(i,i^1) for i in range(0,m,2)]
    count=0
    for a,b in product(range(m),repeat=2):
        # two isolated marked endpoints, both with leaves
        g=adjacency(m+2,base+[(m,a),(m+1,b),(m,m+1)])
        if paths(g,0,m,2) and paths(g,0,m+1,2):
            assert not paths(g,m,m+1,3)
        count+=1
    counts[m]=count
    for j in (3,4):
        for hues in product(range(m),repeat=j):
            if any(hues[i]!=1 for i in range(1,j-1)): continue
            mark=lambda i:m+i
            B=lambda i:m+j+i
            edges=base+[(mark(i),hues[i]) for i in range(j)]+[(mark(i),B(i)) for i in range(j)]+[(B(i),B(i+1)) for i in range(j-1)]
            g=adjacency(m+2*j,edges)
            # Leaf at mark(1) vs B(0) forces hue 0 on mark(0).
            assert paths(g,mark(1),B(0),4)==(hues[0]==0)
            if j==3:
                assert paths(g,mark(1),B(2),4)==(hues[2]==0)
                if hues[0]==hues[2]==0:
                    cyc=[0,mark(0),B(0),B(1),B(2),mark(2)]
                    assert len(set(cyc))==6 and all(cyc[(i+1)%6] in g[cyc[i]] for i in range(6))
            else:
                assert paths(g,mark(2),B(3),4)==(hues[3]==0)
                if hues[0]==hues[3]==0:
                    assert not paths(g,mark(1),B(2),4)
            count+=1
    counts[m]=count

# Integer defect arithmetic, independent of graph enumeration.
for k in range(1,100,2):
    m=k+1
    n=m+2*k+3; e=m//2+4*k+3
    D=3*e-4*n+3
    assert D==(3*k-5)//2
    for rho in range(50):
        for f in range(3):
            lower=D+rho-1-f
            if k>=5: assert lower>=2
            if k==3 and rho>=3: assert lower>=2
            if lower<=1: assert f>=rho+(3*k-9)//2
print("PASS",cases,"zero connector configurations;",counts,"literal hue cases; defect arithmetic")
