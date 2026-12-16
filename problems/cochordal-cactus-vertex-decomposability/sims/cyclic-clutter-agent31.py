#!/usr/bin/env python3
from itertools import combinations

def mask(xs): return sum(1 << x for x in xs)
def bits(m): return [i for i in range(m.bit_length()) if m >> i & 1]
def conn(s, adj):
    if not s: return False
    reached = frontier = s & -s
    while frontier:
        v = (frontier & -frontier).bit_length()-1
        frontier ^= 1 << v
        new = adj[v] & s & ~reached
        frontier |= new
        reached |= new
    return reached == s

def replay(w,r):
    layers=[]
    for a in w: layers.append(list(range(sum(map(len,layers)),sum(map(len,layers))+a)))
    n=sum(w); l=len(w); full=(1<<n)-1
    H=[0]*n
    for i,layer in enumerate(layers):
        u=mask(layers[i-1]+layer+layers[(i+1)%l])
        for v in layer:H[v]=u^(1<<v)
    G=[full^(1<<v)^H[v] for v in range(n)]
    cs={mask(t) for t in combinations(range(n),r) if not conn(mask(t),G)}
    init=len(cs); deletes=0
    def remove(e):
        nonlocal deletes
        ext=[v for v in bits(full^e) if e|(1<<v) in cs]
        if not ext: return
        N=bits(e)+ext
        assert all(mask(t) in cs for t in combinations(N,r)), (w,r,bits(e),N)
        for v in ext: cs.remove(e|(1<<v))
        deletes+=1
    # Decreasing unique nontrivial component, then lexicographic extension.
    for s in range(r-1,1,-1):
        for S in combinations(range(n),s):
            c=mask(S)
            if not conn(c,G): continue
            anti=full^c
            for v in S:anti&=~G[v]
            for T in combinations(bits(anti),r-1-s):remove(c|mask(T))
    assert cs=={mask(t) for t in combinations(range(n),r) if all((G[v]&mask(t))==0 for v in t)}
    # Remove mixed cliques by the row-major cross pair order.
    for i,A in enumerate(layers):
        B=layers[(i+1)%l]
        for j,a in enumerate(A):
            for k,b in enumerate(B):
                for T in combinations(sorted(A[j+1:]+B[k+1:]),r-3):remove((1<<a)|(1<<b)|mask(T))
    assert cs=={mask(t) for A in layers for t in combinations(A,r)}
    for A in layers:
        for T in combinations(A,r-1):remove(mask(T))
    assert not cs
    # Independent shedding check by component exploration in each open H-neighborhood.
    no_reducer=True
    for v in range(n):
        S=H[v]
        if not any(conn(mask(t),G) for t in combinations(bits(S),r)):
            no_reducer=False;break
    assert no_reducer==all(w[i-1]+w[(i+1)%l]>=r for i in range(l))
    print('PASS',w,'r',r,'n',n,'initial circuits',init,'simplicial deletions',deletes,'no reducer',no_reducer)

if __name__=='__main__':
    for r in range(3,6):
        lo=r//2; hi=(r+1)//2
        replay([lo,lo,hi,hi,hi],r)
        replay([1,1,r-1,r-1,1,r-1,r-1],r)
    # Large layers and an initially reducible layer are both included.
    replay([4,1,3,1,1],3)
    replay([5,2,1,3,2,1],4)
