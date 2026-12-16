"""Local stability plus first-corona obstruction for Chebyshev radius 3.
Requires cheb3_weighted_certificate.py next to this file (standard library only).
"""
import cheb3_weighted_certificate as c
from cheb3_weighted_certificate import F,O,d,T,box,covers,add
from itertools import product

EPS=F(1,30)
SHAPE={(0,0),(1,1),(2,2),(3,4),(4,3)}
LOW={(0,0),(2,2)}

def orientations(C):
    return {frozenset((sx*p[sw],sy*p[1-sw]) for p in C)
            for sw in (0,1) for sx,sy in product((-1,1),repeat=2)}

def region(C):
    return {add(z,p) for z in C for p in T}


def low_stability():
    expected={}
    for u in LOW:
        C={(z[0]-u[0],z[1]-u[1]) for z in SHAPE}
        for P in orientations(C):expected[P]=None
    eq=set();gap=None
    def inspect(C,w,total):
        nonlocal gap
        if total==c.THRESH:
            assert frozenset(C) in expected
            eq.add(frozenset(C))
        else:
            g=total-c.THRESH
            gap=g if gap is None else min(gap,g)
    pats,nodes=c.witnesses();n,least=c.verify(pats,inspect)
    assert eq==set(expected) and len(eq)==8 and gap==F(9,10)
    print('low stability: equality types',len(eq),'other gap',gap)
    w=c.weights(SHAPE)
    assert w[(0,0)]==w[(2,2)]==4
    assert w[(1,1)]==F(17,3)
    assert w[(3,4)]==w[(4,3)]==F(14,3)
    assert len(region(SHAPE))==102


def neutral_stability():
    # All centers whose translates intersect T(0) lie at distance <=6.
    # Witnesses for inner holes automatically lie at distance <=5.
    c.CUT=278
    c.Z=sorted(box(6)-{O})
    c.I=[tuple(i for i,p in enumerate(T) if covers(z,p)) for z in c.Z]
    c.W=[sum(1<<j for j,p in enumerate(c.H) if covers(z,p)) for z in c.Z]
    c.L=[[j for j in range(len(c.Z)) if c.W[j]>>i&1] for i in range(len(c.H))]
    c.VAL=[c.SCALE*b//(1+b) for b in range(len(c.Z)+1)]
    t=c.THRESH;top=t+EPS;pats,nodes=c.witnesses();done=set();minhigh=None
    for pat in sorted(pats):
        b=[sum(pat>>j&1 for j in range(len(c.Z)) if i in c.I[j]) for i in range(len(T))]
        val=sum(F(x,x+1) for x in b)
        if val>=top:continue
        cand=[j for j in range(len(c.Z)) if c.I[j] and not pat>>j&1]
        def dfs(mask,pos,val):
            nonlocal minhigh
            if val>=top:return
            if val>=t:
                if mask in done:return
                done.add(mask)
                C={O}|{c.Z[j] for j in range(len(c.Z)) if mask>>j&1}
                w=c.weights(C)
                assert val==w[O]
                high=max((w[z] for z in C-{O} if d(z,O)<=2),default=F(0))
                assert high>=top,(val,C,w)
                minhigh=high if minhigh is None else min(minhigh,high)
                # Supersets preserve existence of this high neighbor.
                return
            for k in range(pos,len(cand)):
                j=cand[k]
                dv=sum(F(1,(b[p]+1)*(b[p]+2)) for p in c.I[j])
                if val+dv>=top:continue
                for p in c.I[j]:b[p]+=1
                dfs(mask|(1<<j),k+1,val+dv)
                for p in c.I[j]:b[p]-=1
        dfs(pat,0,val)
    assert len(done)==48 and minhigh==F(59,5)
    print('neutral stability: configurations',len(done),'minimum high neighbor',minhigh)


def corona(include_bar=False):
    # A finite set of all possible tiles covering a point of the radius-one
    # corona and disjoint from the central tile. Exact disjoint-cover DFS.
    U=region(SHAPE)
    H=sorted({add(p,q) for p in U for q in box(1)}-U)
    shapes=orientations(SHAPE)
    if include_bar:shapes |= orientations({(j,j) for j in range(5)})
    shapes=[(Q,region(Q)) for Q in sorted(shapes,key=lambda q:sorted(q))]
    D={}
    for h in H:
        for Q,V in shapes:
            for v in V:
                a=(h[0]-v[0],h[1]-v[1])
                W={add(a,w) for w in V}
                if U&W:continue
                D[tuple(sorted(add(a,q) for q in Q))]=W
    Q=sorted(D);coords=sorted(set.union(*D.values())|U)
    ci={p:i for i,p in enumerate(coords)};hi={p:i for i,p in enumerate(H)}
    def mask(P,idx):return sum(1<<idx[p] for p in P if p in idx)
    M=[mask(D[q],ci) for q in Q];F=[mask(D[q],hi) for q in Q]
    L=[[j for j in range(len(Q)) if F[j]>>i&1] for i in range(len(H))]
    full=(1<<len(H))-1;seen=set();nodes=0
    def dfs(h,m):
        nonlocal nodes
        nodes+=1
        if h==full:return True
        if (h,m) in seen:return False
        seen.add((h,m));opts=None;bits=full^h
        while bits:
            b=bits&-bits;bits-=b;i=b.bit_length()-1
            ls=[j for j in L[i] if not M[j]&m]
            if not ls:return False
            if opts is None or len(ls)<len(opts):opts=ls
        return any(dfs(h|F[j],m|M[j]) for j in opts)
    assert not dfs(0,0)
    assert len(H)==48 and len(D)==(528 if include_bar else 352)
    print('corona: include bar',include_bar,'holes',len(H),'placements',len(D),'DFS nodes',nodes,'impossible')

if __name__=='__main__':
    low_stability()
    neutral_stability()
    corona(False)
    corona(True)
    print('PASS: quantitative non-tiling stability')
