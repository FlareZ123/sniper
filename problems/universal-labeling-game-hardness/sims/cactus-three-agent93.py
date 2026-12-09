"""Exact three-label local certificates for effective-degree cactus subclasses.
No external packages. Every move is existential, its two orientations universal.
Graph-level assembly and the unbounded cycle transfer are proved separately.
"""
from functools import lru_cache
from itertools import combinations, product

MAX = 12
ALL = (1 << (MAX + 1)) - 1
TAGS = (3, 2, 1)
B0 = frozenset((p,a) for p in range(MAX+1) for a in range(4) if p != a)
T0 = frozenset((p,a,b) for p in range(MAX+1)
               for a,b in combinations(range(7),2) if p not in (a,b))
EDGES = ((), ((0,1),), ((0,1),(0,2),(1,2)))

def tkey(p,a,b):
    return (p,min(a,b),max(a,b))

def game(A,P,edges,n,finish):
    """Only vertex 0 has external processed neighbors (fixed sums P)."""
    full = (1 << len(edges)) - 1
    @lru_cache(None)
    def play(s,mask):
        if s[0] in P: return False
        if any((mask >> i & 1) and s[u] == s[v]
               for i,(u,v) in enumerate(edges)): return False
        if mask == full: return finish(s)
        for i,(u,v) in enumerate(edges):
            if mask >> i & 1: continue
            for t in TAGS:
                x,y = list(s),list(s)
                x[u] += t; y[v] += t
                nm = mask | 1 << i
                if play(tuple(x),nm) and play(tuple(y),nm): return True
        return False
    ans = play((A,) + (0,)*(n-1),0)
    play.cache_clear()
    return ans

def evaluator(B,T):
    @lru_cache(None)
    def win(a,P,c,target=ALL):
        def finish(s):
            if not (target >> s[0] & 1): return False
            if c==1: return (s[0],s[1]) in B
            if c==2: return tkey(*s) in T
            return True
        return game(a,P,EDGES[c],c+1,finish)
    @lru_cache(None)
    def ymask(p,a,c):
        return sum(1 << q for q in range(MAX+1) if q not in (p,a)
                   and win(a,tuple(sorted((p,q))),c))
    def pair(p,a,b,c,d):
        return (win(a,tuple(sorted((p,b))),c,ymask(p,b,d)) or
                win(b,tuple(sorted((p,a))),d,ymask(p,a,c)))
    return win,pair

def low_triangle_certificate():
    B,T = B0,T0
    sizes=[]
    while True:
        win,pair = evaluator(B,T)
        BB = frozenset((p,a) for p,a in B if
                       all(win(a,(p,),c) for c in range(3)))
        TT = frozenset((p,a,b) for p,a,b in T if
                       all(pair(p,a,b,c,d) for c,d in product(range(3),repeat=2)))
        sizes.append((len(BB),len(TT)))
        if (B,T)==(BB,TT): break
        B,T=BB,TT
    assert B==B0 and len(T)==223
    assert win(0,(),1) and win(0,(),2)
    print('low triangle fixed point:',sizes,'root bridge and triangle PASS')

def isolated_triangle_certificate():
    # Full triangle, one fresh bridge at its entry vertex, two at each other vertex.
    edges=EDGES[2]+((0,3),(1,4),(1,5),(2,6),(2,7))
    for p,a in sorted(B0):
        assert game(a,(p,),edges,8,lambda s: True),(p,a)
    print('isolated triangle macro:',len(B0),'bridge-entry states PASS')

if __name__=='__main__':
    low_triangle_certificate()
    isolated_triangle_certificate()
