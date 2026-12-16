#!/usr/bin/env python3
"""Independent literal reconstruction of A110's exact W30 path-pair gadget.
No external solver. The five-path witness is a distinct new theorem.
"""
from itertools import product, combinations
from pathlib import Path
import sys
Q=10; K=8; M=6
D=((2,4,6,8,3,5,7,9), (0,4,6,8,3,5,7,9),
   (0,4,6,8,1,5,7,9), (0,2,6,8,1,5,7,9),
   (0,2,6,8,1,3,7,9), (0,2,4,8,1,3,7,9),
   (0,2,4,8,1,3,5,9), (0,2,4,6,1,3,5,9), (0,2,4,6,1,3,5,7))
A=({2,3,4,5,6},{2,3,5,6},{2,4,6},{1,4,7},{1,7})
R=((244,205,59,229,203,155,62,118), (228,201,201,54,228,27,54,27),
   (100,137,25,22,224,70,138,49), (6,9,160,96,192,9,18,20))

def base(i,a,b):
    if i==0:return {x for x in range(K) if x!=b and (x-b)%K not in A[0]}
    if i==M-1:return {x for x in range(K) if x!=a and (a-x)%K in A[-1]}
    return {x for x in range(K) if x not in (a,b) and (a-x)%K in A[i-1] and (x-b)%K not in A[i]}

def targets(i,a,b):
    return (base(i,a,b))

def obs(i,a,b):return {b} if i==0 else {a} if i==M-1 else {a,b}
def demands(i,a,b):
    o=obs(i,a,b)
    out=[]
    for e,d in enumerate(D):
        if e in o or e+1 in o:out.append(set());continue
        aa=0 if i==0 else d.index(a);bb=0 if i==M-1 else d.index(b)
        out.append({d[x] for x in base(i,aa,bb)})
    return out

def solve_view(i,a,b):
    o=obs(i,a,b); req=demands(i,a,b)
    allowed=[{0} if h in o else set(range(Q))-o-{h} for h in range(Q)]
    valid=[set() for _ in range(Q)]
    valid[-1]=allowed[-1]
    for h in range(Q-2,-1,-1):
        valid[h]={x for x in allowed[h] if any(req[h]<={x,y} for y in valid[h+1])}
    assert valid[0]
    ans=[min(valid[0])]
    for h in range(Q-1):ans.append(min(y for y in valid[h+1] if req[h]<={ans[-1],y}))
    return tuple(ans)

def make_table():
    return tuple(tuple(solve_view(i,a,b) for a,b in ([(0,b) for b in range(Q)] if i==0 else [(a,0) for a in range(Q)] if i==M-1 else product(range(Q),repeat=2))) for i in range(M))

def check(table):
    def g(i,h,a,b):return table[i][b if i==0 else a if i==M-1 else 10*a+b][h]
    nviews=ntargets=nlegal=0
    for i,a,b in product(range(M),range(Q),range(Q)):
        o=obs(i,a,b)
        for h in range(Q):
            if h not in o:
                assert g(i,h,a,b) not in o|{h};nlegal+=1
        for e,d in enumerate(demands(i,a,b)):
            if e in o or e+1 in o:continue
            assert d<={g(i,e,a,b),g(i,e+1,a,b)}
            assert len(d)<=2
            nviews+=1;ntargets+=len(d)
    assert (nviews,ntargets,nlegal)==(3744,7056,5040)
    # Recursive enumeration generates only proper words, rather than filtering all words.
    def words(pal,n,w=()):
        if n==0:yield w;return
        for x in pal:
            if not w or x!=w[-1]:yield from words(pal,n-1,w+(x,))
    nw=0
    for e,d in enumerate(D):
        assert set(d)==set(range(Q))-{e,e+1}
        for w in words(d,M):
            assert any(g(i,h,w[i-1] if i else 0,w[i+1] if i+1<M else 0)==w[i] for i,h in product(range(M),(e,e+1)))
            nw+=1
    assert nw==1210104
    paths=[tuple((t+x)%10 for x in (0,-1,1,-2,2,-3,3,-4,4,-5)) for t in range(5)]
    assert sorted(tuple(sorted((p[i],p[i+1]))) for p in paths for i in range(9))==list(combinations(range(10),2))
    print('W30',nviews,ntargets,nlegal,nw,'PASS')
    # The new five-path has distinct matrix relations, independently checked.
    def E(i,a,b):return bool(R[i][a]>>b&1)
    def p5(i,a,b):
        if i==0:return {x for x in range(8) if x!=b and not E(0,x,b)}
        if i==4:return {x for x in range(8) if x!=a and E(3,a,x)}
        return {x for x in range(8) if x not in (a,b) and E(i-1,a,x) and not E(i,x,b)}
    assert all(len(p5(i,a,b))<=2 for i,a,b in product(range(5),range(8),range(8)))
    n=0
    for w in words(range(8),5):
        assert any(w[i] in p5(i,w[i-1] if i else 0,w[i+1] if i<4 else 0) for i in range(5))
        n+=1
    assert n==8*7**4
    print('P5',n,'PASS')
    return paths

if __name__=='__main__':
    table=make_table(); paths=check(table)
    if len(sys.argv)>1:
        # Lean data: six arrays of flattened local entries.
        text='def table : Array (Array Nat) := #[\n'
        text+=',\n'.join('  #[\n'+',\n'.join('    '+','.join(map(str,row)) for row in block)+'\n  ]' for block in table)+'\n]\n'
        Path(sys.argv[1]).write_text(text)
