#!/usr/bin/env python3
"""Exact all-support extension of boundary_alpha4_agent31.py.
Checks only small finite combinatorial tables and four integer inequalities.
No external graph census, LP solver, or floating point arithmetic.
"""
from boundary_alpha4_agent31 import *
from itertools import product

# Five remaining isomorphism types of extendible 4-regular triangle-free
# twelve-position graphs, after the alpha-four types T18,T20.
OTHER=(
 (30,2433,2433,3585,3585,1920,1920,102,102,120,120,30),
 (30,1217,2817,3329,3585,3264,802,802,204,212,58,60),
 (30,833,3201,3329,3585,1856,2210,836,170,178,60,92),
 (30,449,2689,3329,3585,2496,1570,1062,554,340,216,60),
 (30,449,449,3585,3585,1728,2086,2086,1542,312,312,216),
)

def data(A):
    I=[x for x in FOUR if independent(A,x)]
    tight=[x for x in SIX if all((x&a).bit_count()==2 for a in A)]
    req={I.index(a) for a in A}
    # (i, partners): any present type i must have some present partner,
    # to supply a common neighbor of its vertex and a support position.
    imp=[];pos=[]
    for i,S in enumerate(I):
        for j in range(12):
            if not (S>>j&1 or S&A[j]):
                imp.append((i,{k for k,R in enumerate(I) if not(S&R) and R>>j&1},j))
    # Common neighbors of nonadjacent support positions without a common
    # neighbor in the support; plus necessary breakers of tight six-sets.
    for i,j in combinations(range(12),2):
        if not(A[i]>>j&1 or A[i]&A[j]):
            pos.append(({k for k,S in enumerate(I) if S>>i&1 and S>>j&1},('saturation',i,j)))
    for C in tight:
        pos.append(({k for k,S in enumerate(I) if (C&S).bit_count()>=3},('D2',C)))
    return I,req,imp,pos

def propagate(A):
    I,req,imp,pos=data(A);active=set(range(len(I)))
    while True:
        old=(active.copy(),req.copy())
        for i,s,j in imp:
            t=s&active
            if not t:active.discard(i)
            elif i in req and len(t)==1:req|=t
        for s,j in pos:
            t=s&active
            if len(t)==1:req|=t
        if old==(active,req):break
    bad=(req-active) or [j for s,j in pos if not s&active]
    return I,active,req,bad

def main():
    reps=(T18,T20)+OTHER;cnt=Counter();total=0
    for A in graphs():
        I=[x for x in FOUR if independent(A,x)]
        if not all(A[i]>>j&1 or any(x>>i&1 and x>>j&1 for x in I) for i in range(12) for j in range(i)):continue
        total+=1
        # Number of four-sets prunes isomorphism tests; each class distinct.
        ids=[j for j,T in enumerate(reps) if len(I)==sum(independent(T,x) for x in FOUR) and iso(A,T)]
        assert len(ids)==1,(A,ids)
        cnt[ids[0]]+=1
    assert total==255 and len(cnt)==7
    print('all seven support classes, counts',dict(sorted(cnt.items())))
    # The alpha-four classes are classified by the previous exact checker.
    for j in (0,2,3):
        I,active,req,bad=propagate(OTHER[j]);assert bad
        print('other',j+1,'excluded by saturation/D2 propagation:',len(active),'possible types; contradiction',bad)
    # In class 2, the following six-position sequence (four support positions
    # plus arbitrary vertices of types 0 and 16) sees at most two at every
    # possible ambient type. Repetitions are permitted in D2.
    I,active,req,bad=propagate(OTHER[1]);assert not bad and {0,16}<=req
    C=sum(1<<j for j in (0,1,5,11))
    assert all((I[k]&C).bit_count()+int(not(I[k]&I[0]))+int(not(I[k]&I[16]))<=2 for k in active)
    print('other 2 excluded by six-position upper witness',hex(C),[0,16])
    # Class 5: exact saturation implications and integer inequalities.
    A=OTHER[4];I,req,imp,pos=data(A);assert len(I)==25
    assert ({0},('saturation',0,5)) in pos
    # A,B,C,D,E,F,G,H, the eight optional matched pairs of types.
    pairs=((2,13),(3,12),(4,21),(5,20),(8,23),(9,22),(14,17),(15,16))
    for i,j in pairs:
        assert any(k==i and s=={j} for k,s,l in imp)
        assert any(k==j and s=={i} for k,s,l in imp)
    # For every choice of one pair in each of four categories, a tight
    # support six-set requires a breaker from those four pairs. Here the
    # breaker sets have exactly the first type of A,B,C,D,E,F,G,H except H
    # (uses 16 rather than 15), consistent with the displayed pair order.
    first=(2,3,4,5,8,9,14,16)
    tight_clauses={frozenset(s) for s,label in pos if label[0]=='D2'}
    for v in product((0,1),repeat=4):
        clause=frozenset(first[2*i+v[i]] for i in range(4))
        assert clause in tight_clauses
    # Four exact inequalities: assume a forced edge between the types of
    # one optional pair. |D(0)|>=r and |D(i) union D(j)|>=2r. The three
    # support positions Y have total degree 3r. Pointwise count domination
    # forces all strict types to be absent, including the other pair in
    # the corresponding category. Coefficients are small integers.
    certs=(
      (1,(2,3,7),0),
      (3,(1,4,10),2),
      (5,(2,7,9),4),
      (6,(4,6,10),7),
    )
    for k,Y,l in certs:
        i,j=pairs[k];assert not(I[i]&I[j]);assert any(x==i and s=={j} for x,s,h in imp)
        C=sum(1<<x for x in Y)
        L=[(S&C).bit_count()-int(not(S&I[0]))-int(not(S&I[i]) or not(S&I[j])) for S in I]
        assert min(L)>=0 and any(L[t]>0 for t in pairs[l])
        print('other 5 certificate',pairs[k],Y,'excludes pair',pairs[l], 'strict',[i for i,v in enumerate(L) if v])
    print('PASS: all alpha>=5 tight support cases excluded under D2')
    # Isomorphism classification of the weights and chromatic information.
    I=[x for x in FOUR if independent(T20,x)]
    A=disjoint_graph([I[i] for i in EXPECTED]);assert len(set(A))==16
    assert Counter(zip(U,V))=={(1,0):8,(1,-1):4,(0,1):4}
    p=(0,14,15,11,12,10,6,9,8,7,5,3,4,13,1,2)
    assert sorted(p)==list(range(16))
    assert all((A[i]>>j&1)==(A[p[i]]>>p[j]&1) for i in range(16) for j in range(16))
    assert all(U[p[i]]==U[i]+V[i] and V[p[i]]==-V[i] for i in range(16))
    maximal=[];maxweight=[]
    for C in range(1,1<<16):
        if not independent(A,C):continue
        if any(not(A[i]&C) for i in range(16) if not(C>>i&1)):continue
        maximal.append(C)
        u=sum(U[i] for i in bits(C));v=sum(V[i] for i in bits(C))
        assert (u,v) in {(4,0),(4,-1),(3,1),(3,0)}
        if (u,v)==(4,0):maxweight.append(C)
    assert len(maximal)==28 and maxweight
    assert not any((s|t|u)==65535 and not(s&t or s&u or t&u) for s,t,u in combinations(maxweight,3))
    colors=(0,2,0,2,0,1,1,1,1,2,2,1,0,0,3,0)
    assert all(colors[i]!=colors[j] for i in range(16) for j in bits(A[i]))
    print('PASS: floor(a/2) isomorphism classes at order 12a; independence 4a; chromatic 4')
    print('Run boundary_alpha4_agent31.py for the unique remaining weighted core.')

if __name__=='__main__':main()
