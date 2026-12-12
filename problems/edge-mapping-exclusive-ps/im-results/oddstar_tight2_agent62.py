#!/usr/bin/env python3
"""Necessary local CNF for k=2 q=8 heavy recipient with zero slack.
Indices 0..7 residual at hub, 8..8+5g-1 full K5 groups; hub last.
Bad b is the unique k1 center whose two distinct incoming sources are
path endpoints a,c. Unknown ambient vertices are relaxed. g=1 or 3.
"""
from itertools import combinations
from oddstar_tight3_agent62 import CNF
from pathlib import Path
import sys

def cases(g,bt):
    n=8+5*g;b=0 if bt=='R' else 8
    colors={i:('R' if i<8 else (i-8)//5) for i in range(n)}
    # Symmetry of residual leaves, the remaining K5s, and leaf permutations.
    seen=set()
    for a,c in combinations([i for i in range(n) if i!=b],2):
        def ty(i):
            if i<8:return 'R'
            if b>=8 and colors[i]==colors[b]:return 'B'
            return 'G'
        k=tuple(sorted((ty(a),ty(c))))+(colors[a]==colors[c],)
        if k not in seen:seen.add(k);yield (a,c)

def make(g,bt,a,c,ew=True,heavy=True,strong=True,relax=False):
    n=8+5*g;h=n;b=0 if bt=='R' else 8
    V=range(n+1);L=range(n);Good=[i for i in L if i!=b];R0=list(range(8));ends={a,c};C=CNF()
    assert b not in ends and len(ends)==2
    U=lambda i:C.v('unsat',i)
    T=lambda i:C.v('tight',i)
    N=lambda i,j:C.v('edge',*sorted((i,j)))
    F=lambda i,j,w:C.v('hit',*sorted((i,j)),w)
    R=lambda i,j:C.v('res',i,j)
    G=lambda i,j,k:C.v('group',i,*sorted((j,k)))
    P=lambda i,j:C.v('pair',*sorted((i,j)))
    A=lambda i,k,j:C.v('charged',i,k,j)
    S=lambda i,k,j:C.v('cross',i,k,j)
    B=lambda i,j:C.v('unit',i,j)
    J=lambda i,k,j:C.v('internal',i,k,j)
    # Exact retained conflict graph labels at hub; discarded groups have no paired edges here.
    C.add(U(h));C.add(U(b));C.add(R(b,h));C.add(R(b,a));C.add(R(b,c))
    for i in L:
        C.add(N(h,i));C.add(R(h,i) if i<8 else -R(h,i))
        if i!=b:C.add(-R(i,h))
        if (i<8 and not relax) or i==b:C.add(T(i))
        elif not relax:
            C.add(-T(i),R(b,i));C.add(T(i),-R(b,i))
        else:C.add(-T(i))
    for i,j in combinations(L,2):
        same=i>=8 and j>=8 and (i-8)//5==(j-8)//5
        C.add(G(h,i,j) if same else -G(h,i,j))
        f=F(h,i,j);z=F(h,j,i)
        if same:C.add(f,z);C.add(-f,-z)
        else:
            if i>=8:C.add(-f)
            if j>=8:C.add(-z)
    # All actual independent triples in the residual graph would violate alpha <= 2.
    for Q in combinations(R0,3):C.add(*(F(h,i,j) for i in Q for j in Q if i!=j))
    # Every residual source has two ambient slots, at least 12 total remain internal.
    rs=[F(h,i,j) for i in R0 for j in R0 if i!=j]
    C.atmost([-x for x in rs],len(rs)-12,key=('hub-internal',))
    # No extra K5 inside residual set.
    for Q in combinations(R0,5):
        miss=[]
        for i,j in combinations(Q,2):
            x=C.v('nonconf',i,j);C.iffand(x,[-F(h,i,j),-F(h,j,i)]);miss.append(x)
        C.add(*miss)
    # Exact unique bad neighbor and its two incoming sources; all other hub inbound charges zero.
    for i in L:
        if i==b:continue
        C.add(F(b,i,h) if i in ends else -F(b,i,h)) if i in ends else C.add(-R(b,i),-F(b,i,h))
    # Paired graph on retained good vertices. Its only degree-one vertices are a,c.
    for i in Good:
        ps=[P(i,j) for j in Good if j!=i]
        deg=1 if i in ends else 2
        C.atmost(ps,deg,key=('pairdeg',i))
        if deg==1:C.add(*ps)
        else:
            C.add(*ps)
            for k in range(len(ps)):C.add(*ps[:k],*ps[k+1:])
        for j in L:
            if i==j:continue
            gvar=G(i,h,j);hit=F(h,i,j)
            if j==b:
                if i in ends:C.add(gvar);C.add(-hit)
                else:C.add(-gvar,hit);C.add(gvar,-hit)
            else:
                p=P(i,j);C.add(-p,gvar);C.add(-hit,gvar);C.add(-gvar,p,hit);C.add(-p,-hit)
    for i,j in combinations(Good,2):
        p=P(i,j);C.add(-p,-F(h,i,j));C.add(-p,-F(h,j,i));C.add(-p,F(i,j,h));C.add(-p,N(i,j))
    if strong:
        # Every residual target at the k2,q8 hub has nonzero internal indegree.
        for j in R0:C.add(*(F(h,i,j) for i in R0 if i!=j))
        # At x=0, step-two paired paths carry exactly one conflict arc and its flag.
        for j in Good:
            others=[i for i in Good if i!=j]
            for i,k in combinations(others,2):
                p,q=P(i,j),P(j,k);f,z=F(h,i,k),F(h,k,i)
                C.add(-p,-q,f,z);C.add(-p,-q,-f,-z)
                C.add(-p,-q,-f,F(i,j,k));C.add(-p,-q,-z,F(k,j,i))
        # No 4-cycle: two distinct vertices have at most one common paired neighbor.
        for i,k in combinations(Good,2):
            cs=[]
            for j in Good:
                if j in (i,k):continue
                x=C.v('common',i,k,j);C.iffand(x,[P(i,j),P(j,k)]);cs.append(x)
            C.atmost(cs,1,key=('common',i,k))
        # The K4 at b makes the endpoints conflict, unless they pair directly.
        C.add(F(h,a,c),F(h,c,a),P(a,c))
        if bt=='B':
            # The fourth residual w of b is hit by v, hence is in the known B group.
            xs=[]
            for w in range(8,13):
                if w in {b,a,c}:continue
                x=C.v('fourth',w);C.iffand(x,[R(b,w),F(h,b,w)]);xs.append(x)
            C.add(*xs)
    # Any known inbound hit to hub from residual source outside b is forbidden.
    for i in Good:
        for j in L:
            if i!=j:C.add(-R(i,j),-F(i,j,h))
    # Generic necessary image and K5 conditions at all known centers.
    for i,j in combinations(V,2):
        xs=[F(i,j,w) for w in V if w not in (i,j)]
        C.atmost(xs,2,key=('image',i,j))
        for x in xs:C.add(-x,N(i,j))
    for i in L:
        O=[j for j in V if j!=i]
        for j in O:
            C.add(-R(i,j),N(i,j));C.add(-R(i,j),U(i))
        C.atmost([R(i,j) for j in O],4,guard=(T(i),),key=('q',i))
        for j,k in combinations(O,2):
            gvar=G(i,j,k);x=F(i,j,k);y=F(i,k,j)
            C.add(-gvar,N(i,j));C.add(-gvar,N(i,k));C.add(-gvar,-R(i,j));C.add(-gvar,-R(i,k))
            C.add(-gvar,x,y);C.add(-gvar,-x,-y)
            C.add(-x,R(i,j),gvar);C.add(-y,R(i,k),gvar)
            C.add(-T(i),-R(i,j),-R(i,k),x,y)
        for j,k,l in combinations(O,3):
            x,y,z=G(i,j,k),G(i,j,l),G(i,k,l)
            C.add(-x,-y,z);C.add(-x,-z,y);C.add(-y,-z,x)
        for j in O:C.atmost([G(i,j,k) for k in O if k!=j],4,key=('groupsize',i,j))
        cross=[]
        for k in O:
            for j in O:
                if j==k:continue
                x=S(i,k,j);C.iffand(x,[R(i,k),F(i,k,j),-R(i,j)]);cross.append(x)
        C.atmost(cross,2,guard=(T(i),),key=('crosscount',i))
    # Tight charge caps at all retained residual leaves at hub or b, and at b.
    for j in ([] if relax else L):
        terms=[]
        for i in V:
            if i==j:continue
            qs=[]
            for k in V:
                if k in (i,j):continue
                x=A(i,k,j);r=R(i,k);f=F(i,k,j);w=R(k,i)
                C.add(-x,r);C.add(-x,f);C.add(-x,U(j),-w)
                C.add(x,-r,-f,-U(j));C.add(x,-r,-f,w)
                qs.append(x)
            u=B(i,j);C.add(-R(i,j),*qs,u);terms+=qs+[u]
        if not relax:C.atmost(terms,2,(T(j),U(j)),key=('D',j));C.atmost(terms,4,(T(j),-U(j)),key=('c',j))
    # The heavy-recipient lemma: at a deficit-one center i, a tight deficit-one
    # residual target j with D_j=2 cannot receive two internal incoming arcs.
    if heavy and not relax:
        for i in L:
            for j in L:
                if i==j:continue
                xs=[]
                for k in V:
                    if k in (i,j):continue
                    x=J(i,k,j);C.iffand(x,[R(i,k),F(i,k,j)]);xs.append(x)
                C.atmost(xs,1,guard=(T(i),U(i),T(j),U(j),R(i,j)),key=('heavy',i,j))
    # At zero unused-budget slack at the hub and b, an untagged residual-source
    # hit to a saturated target must be its only incoming internal hit.
    if ew and not relax:
        for i in (h,b):
            for j in L:
                if i==j:continue
                untag=[];allhit=[]
                for k in V:
                    if k in (i,j):continue
                    x=C.v('untag',i,k,j);C.iffand(x,[R(i,k),F(i,k,j),R(k,i)]);untag.append(x)
                    y=C.v('hitres',i,k,j);C.iffand(y,[R(i,k),F(i,k,j)]);allhit.append(y)
                    C.add(U(j),-x,R(i,j))
                for x in untag:C.atmost(allhit,1,guard=(-U(j),x),key=('ew',i,j,x))
    return C

if __name__=='__main__':
    g=int(sys.argv[1]);bt=sys.argv[2]
    if len(sys.argv)==3:print(list(cases(g,bt)));sys.exit()
    a,c=map(int,sys.argv[3:5]);path=sys.argv[5]
    C=make(g,bt,a,c,relax=(len(sys.argv)>6 and sys.argv[6]=='relax'));C.write(path)
    print(g,bt,a,c,'vars',len(C.names),'clauses',len(C.cl),flush=True)
    if len(sys.argv)>6 and sys.argv[6]=='names':Path(path+'.names').write_text('\n'.join(f'{v} {k!r}' for k,v in C.names.items()))
