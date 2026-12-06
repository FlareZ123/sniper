"""Finite strategy certificate for subcubic cacti, Agent 41.
No external packages. Each Boolean game call quantifies over both orientations.
The periodic transfer proof in the manuscript turns the finite checks into an
all-length cycle strategy; this script does not enumerate bounded-size cacti.
"""
from itertools import product
P = tuple((p,a) for p,a in product(range(10),range(4)) if p!=a)
TAGS = (1,2,3)

def play(s, edges, done, finish):
    if any(s[u] == s[v] for u,v in done): return False
    if not edges: return finish(s)
    for i,(u,v) in enumerate(edges):
        rem=edges[:i]+edges[i+1:]
        for t in TAGS:
            x=list(s); x[u]+=t
            y=list(s); y[v]+=t
            if play(tuple(x),rem,done+((u,v),),finish) and play(tuple(y),rem,done+((u,v),),finish):
                return True
    return False

def terminal(p,a,q,b):
    return play((p,a,b,q,0,0),((1,2),(1,4),(2,5)),((0,1),(2,3)),lambda s:True)

def forward(p,a,good):
    return play((p,a,0,0),((1,2),(1,3)),((0,1),),lambda s:(s[1],s[2]) in good)

W=[]
W.append({(q,b):frozenset((p,a) for p,a in P if terminal(p,a,q,b)) for q,b in P})
for j in range(1,5):
    W.append({qb:frozenset((p,a) for p,a in P if forward(p,a,W[-1][qb])) for qb in P})
assert W[2]==W[4]
assert all(W[1][qb] <= W[3][qb] for qb in P)
print('36 boundary pairs; transfer W_2 = W_4 for all 1296 entries; W_1 subset W_3')
for j in range(1,4):
    for p,a in P:
        def finish(s):
            R,x,y=s[1:4]
            return (R,x) in W[j][R,y]
        if not play((p,a,0,0),((1,2),(1,3)),((0,1),),finish):
            assert j>=1
            def extra(s):
                R,x,y,z=s[1:5]
                return (x,z) in W[j-1][R,y]
            assert play((p,a,0,0,0,0),((1,2),(1,3),(2,4),(2,5)),((0,1),),extra),(j,p,a)
            print('root + first forward macro',j+3,p,a)
    print('root success: cycle length',j+3,'all 36 input states')
for p,a in P:
    assert play((p,a,0,0,0,0),((1,2),(1,3),(2,3),(2,4),(3,5)),((0,1),),lambda s:True),(p,a)
print('rooted triangle: all 36 input states')
print('W populations:',[sum(map(len,w.values())) for w in W])
