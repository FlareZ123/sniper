#!/usr/bin/env python3
"""Exact scalar certificate for odd high core h=35 of WOWII 384b.
Uses the exact hypergeometric functions from check_rank_anchor39.py.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from check_rank_anchor39 import C, deg, p2, ptypes, loss

H=35
TARGET=18
RANKS=tuple(range(2,H+2))
UP={C(a,2):a+1 for a in range(3,10)}


def profile(up,skip=None):
    return {t:max(deg(t),up.get(t,0)) for t in RANKS if t!=skip}


def safe_anchor(a,up,s,r):
    n=H-a-1;ds=sorted(profile(up,C(a,2)).values())[:n]
    L={d:max(loss(n,r,a,s,d,q,d-1) for q in range(min(a,d)+1)) for d in range(3,max(ds)+1)}
    assert all(L[d]>=L[d+1] for d in range(3,max(ds)))
    v=F(1+s+r)+min(ptypes(n,r,a,s))-sum(L[d] for d in ds)-TARGET
    assert v>0,(a,v)
    print('safe anchor',a,'margin',v)


def k5():
    a=4;n=H-a-1;rA=19;rB=17;w=F(1,5);ds=profile({10:6},6)
    L={d:max((1-w)*loss(n,rA,a,a-2,d,q,d-1)+w*loss(n,rB,a,a,d,q,d-1) for q in range(min(a,d)+1)) for d in set(ds.values())}
    p=min((1-w)*x+w*y for x,y in zip(ptypes(n,rA,a,a-2),ptypes(n,rB,a,a)))
    E={t:F(C(n-(max(deg(t,a),ds[t])-a),rB-(max(deg(t,a),ds[t])-a)),C(n,rB)) for t in ds if t>6}
    tot=sum(L[d] for d in ds.values());worst=None;ct=0
    for cl in combinations(range(7,H+2),a):
        v=(1-w)*(a-1+rA)+w*(a+rB-min(F(1),sum(E[t] for t in cl)))+p-tot+sum(L[ds[t]] for t in cl)-TARGET
        assert v>0,(cl,v)
        worst=v if worst is None else min(worst,v);ct+=1
    print('K5 rank quadruples',ct,'margin',worst)


def min2(A,B):
    return min(x+y for i,x in A[:2] for j,y in B[:2] if i!=j)


def min3(A,B,C_):
    return min(x+y+z for i,x in A[:3] for j,y in B[:3] for k,z in C_[:3] if len({i,j,k})==3)


def k4(shift=False):
    a=3;n=H-4;rA=20;rB=19;w=F(31,100)
    up=UP if shift else {6:5,10:6};skip=2 if shift else 3;delta=int(shift)
    ds={t:max(deg(t+delta),up.get(t,0)) for t in RANKS if t!=skip}
    P=[(1-w)*x+w*y for x,y in zip(ptypes(n,rA,a,1),ptypes(n,rB,a,3))]
    @lru_cache(None)
    def L(t,g=0,v=0):
        d=max(ds[t],deg(t+delta,0,g,v));return max((1-w)*loss(n,rA,a,1,d-g,q,d-1)+w*loss(n,rB,a,3,d-g,q,d-1) for q in range(min(a,d-g)+1))
    U=(1,1);Pet=(2,1);Leaf=(1,0);PetLeaf=(3,1)
    roles=(U,Pet,Leaf,PetLeaf)
    G={role:{t:L(t)-L(t,*role) for t in ds} for role in roles}
    E={t:F(C(n-(max(deg(t+delta,a),ds[t])-a),rB-(max(deg(t+delta,a),ds[t])-a)),C(n,rB)) for t in ds if t>skip}
    worst=None;ct=0
    for cl in combinations(range(skip+1,H+2),a):
        out=[t for t in ds if t not in cl];ev=sum(E[t] for t in cl)
        base=(1-w)*(2+rA)+w*(3+rB-min(F(1),ev))-sum(L(t) for t in out)-TARGET
        def cg(S):return w*(min(F(1),ev)-min(F(1),ev-sum(E[t] for t in S)))
        O={role:sorted(((t,G[role][t]) for t in out),key=lambda p:p[1]) for role in roles}
        # (u availability type, gain without leaf, gain with leaf).
        # Two high endpoints of u are both exterior, one in each stratum, or both clique.
        g=min2(O[U],O[U]);gL=min(min3(O[U],O[U],O[Leaf]),min2(O[Pet],O[U]),g+min(cg([t]) for t in cl))
        cases=[(0,g,gL)]
        for t in cl:
            g=O[U][0][1]+cg([t]);gL=min(min2(O[U],O[Leaf])+cg([t]),O[Pet][0][1]+cg([t]),g)
            cases.append((1,g,gL))
        for t,j in combinations(cl,2):
            g=cg([t,j]);cases.append((2,g,g))
        # One high endpoint of u: the low triangle is a petal, guaranteeing two low neighbours.
        g=O[Pet][0][1];gL=min(min2(O[Pet],O[Leaf]),O[PetLeaf][0][1],g+min(cg([t]) for t in cl))
        cases.append((3,g,gL))
        for t in cl:
            g=cg([t]);cases.append((4,g,g))
        for ty,g,gL in cases:
            for v in (base+P[ty]+g+min(P),base+P[ty]+gL):
                assert v>0,(cl,ty,v)
                worst=v if worst is None else min(worst,v);ct+=1
    print('K4 rank/support cases',shift,ct,'margin',worst)


def uniform(up,restrict=False):
    ds=profile(up);s=22
    @lru_cache(None)
    def L(t,g=0,v=0):
        d=max(ds[t],deg(t,0,g,v));return loss(H,s,0,0,d-g,0,d-1)
    base=F(s)-sum(L(t) for t in RANKS)-TARGET
    pairs=[(x,y) for x,y in combinations(RANKS,2) if not restrict or x==2]
    u=min(L(x)+L(y)-L(x,1,1)-L(y,1,1) for x,y in pairs)
    a=base+2*p2(H,s)+u
    assert a>0,(restrict,a)
    print('uniform count-zero degree two',restrict,'margin',a)
    if not restrict:
        pet=min(L(t)-L(t,2,1) for t in RANKS);b=base+F(H-s,H)+pet
        assert b>0,b
        print('uniform petal margin',b)


def low_pair(up,restrict=False):
    n=H-2;rA=21;rB=19;w=F(1,2);ds=profile(up)
    @lru_cache(None)
    def L(d,g=0):return max((1-w)*loss(n,rA,2,0,d-g,q,d-1)+w*loss(n,rB,2,2,d-g,q,d-1) for q in range(min(2,d-g)+1))
    def E(t):
        d=max(ds[t],deg(t,0,1,1));return F(C(n-(d-2),rB-(d-2)),C(n,rB))
    G={t:L(ds[t])-L(max(ds[t],deg(t,0,1,0)),1) for t in RANKS}
    worst=None;ct=0
    for x,y in combinations(RANKS,2):
        if restrict and x!=2:continue
        out=[t for t in RANKS if t not in (x,y)]
        base=(1-w)*(rA+1)+w*(rB+2)-sum(L(ds[t]) for t in out)-TARGET
        for v in (base-w*min(F(1),E(x)+E(y))+min(G[t] for t in out),base-w*E(x),base-w*E(y)):
            assert v>0,(restrict,x,y,v)
            worst=v if worst is None else min(worst,v);ct+=1
    print('low triangle + leaf cases',restrict,ct,'margin',worst)


def diamond():
    n=H-4;ds=profile(UP,2)
    # Eligible neighbours a,b,c correspond to mask bits 1,2,4. The saturated vertex x is excluded
    # from exterior neighbourhoods. In masks 1,2,4, x is also selected; mask 7 omits x.
    schemes=((1,20,F(19,100)),(4,20,F(19,100)),(2,20,F(26,100)),(7,18,F(36,100)))
    assert sum(w for _,_,w in schemes)==1
    @lru_cache(None)
    def extloss(r,d,m,s):
        q=m.bit_count();i=(m&s).bit_count();e=d-q
        return F(r,n)*sum((F(C(e,j)*C(n-1-e,r-1-j),C(n-1,r-1)) for j in range(max(0,d-1-i),min(e,r-1)+1)),F(0))
    @lru_cache(None)
    def L(d):return max(sum(w*extloss(r,d,m,s) for s,r,w in schemes) for m in range(8) if m.bit_count()<=d)
    # The saturated diamond forces at least d-2 missing neighbour pairs for each eligible vertex.
    def D(t):
        d=3
        while C(d,2)-(d-2)<t:d+=1
        return max(d,ds[t])
    def E(t,b,r):
        e=D(t)-(3 if b else 2);return F(C(n-e,r-e),C(n,r))
    # The low triangle's two neighbours cannot be a and c (they are nonadjacent).
    # x is not a low neighbour's endpoint, because its three neighbours are high.
    types=((0,2),(1,1),(2,1),(4,1),(3,0),(6,0),(0,1),(1,0),(2,0),(4,0))
    def p(mask,ex):
        return sum(w*(0 if mask&s else p2(n,r) if ex==2 else F(n-r,n) if ex==1 else 1) for s,r,w in schemes)
    P=min(p(*ty) for ty in types)
    base=sum(w*(r+(3 if s==7 else 2)) for s,r,w in schemes)-sum(L(d) for d in ds.values())+P-TARGET
    worst=None;ct=0
    for a,c in combinations(ds,2):
        for b in ds:
            if b in (a,c):continue
            v=base+sum(L(ds[t]) for t in (a,b,c))
            v-=F(19,100)*(E(a,False,20)+E(c,False,20))
            v-=F(36,100)*min(F(1),E(a,False,18)+E(b,True,18)+E(c,False,18))
            assert v>0,(a,b,c,v)
            worst=v if worst is None else min(worst,v);ct+=1
    print('diamond high-neighbour rank triples',ct,'margin',worst)


if __name__=='__main__':
    safe_anchor(5,{},3,18)
    k5()
    k4()
    safe_anchor(6,{3:4,6:5,10:6},4,18)
    safe_anchor(7,{3:4,6:5,10:6,15:7},4,17)
    safe_anchor(8,{3:4,6:5,10:6,15:7,21:8},5,17)
    # Rank 36 cannot have degree 9: then all nine neighbours would have >=36 triangles,
    # contradicting its position as largest distinct triangle count.
    uniform({**UP,2:4})
    low_pair({**UP,2:4})
    # If rank 2 has degree 3, its neighbour graph is a 3-vertex path.
    # If either end of the path is low, choose that end as u, with high rank 2 as one endpoint.
    uniform(UP,True)
    low_pair(UP,True)
    k4(True)
    diamond()
    print('PASS all odd h=35 branches')
