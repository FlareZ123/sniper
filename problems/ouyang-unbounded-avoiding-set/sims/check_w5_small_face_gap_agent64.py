#!/usr/bin/env python3
"""Independent stdlib checks of A64's small-honeycomb and rectangle lemmas.

The mathematical proof is analytic. This script checks the small profiles
and scalar tetrahedron/rectangle reductions exhaustively without a solver.
"""
from collections import Counter
from itertools import combinations

LABELS=((0,0),(1,0),(0,1))
DIRS=tuple((a[0]-b[0],a[1]-b[1]) for a in LABELS for b in LABELS if a!=b)
PAIR_MASKS=(3,5,6)
EXPECTED_CLASSES=(1,3,11,44,186,814,3652,16689,77359)

def normalize(points):
    x,y=min(points)
    return tuple(sorted((a-x,b-y) for a,b in points))

def honeycomb():
    sets={((0,0),)}
    first_all_private=Counter()
    for n,expected in enumerate(EXPECTED_CLASSES,1):
        assert len(sets)==expected,(n,len(sets),expected)
        counts=Counter()
        for F in sets:
            rights={}
            for x,y in F:
                for i,(a,b) in enumerate(LABELS):
                    r=x-a,y-b
                    rights[r]=rights.get(r,0)|(1<<i)
            supp=tuple(sum(mask==m for mask in rights.values()) for m in PAIR_MASKS)
            e2=sum(supp)
            e3=sum(mask==7 for mask in rights.values())
            if n<=e2+e3 or e2>5 or e3>4:
                continue
            private=[sum(rights[x-a,y-b]==(1<<i)
                         for i,(a,b) in enumerate(LABELS)) for x,y in F]
            if max(private)>1:
                continue
            p=sum(private)
            counts[e2,e3,p,supp]+=1
            assert (e2,e3)!=(3,4),F
            assert (e2,e3)!=(4,3),F
            assert (e2,e3)!=(5,3),F
            if (e2,e3)==(5,2):
                assert n==p==8
                assert sorted(supp)==[1,1,3],(F,supp)
                mask=PAIR_MASKS[supp.index(3)]
                ell={3:lambda q:q[1],5:lambda q:q[0],
                     6:lambda q:-q[0]-q[1]}[mask]
                top=max(map(ell,F))-min(map(ell,LABELS))
                on_face=sum(m==mask and ell(r)==top for r,m in rights.items())
                assert on_face==2,(F,mask,on_face)
                first_all_private[supp]+=1
        print("honeycomb",n,len(sets),sorted(counts.items()),flush=True)
        if n<len(EXPECTED_CLASSES):
            nxt=set()
            for F in sets:
                old=set(F)
                boundary={(x+a,y+b) for x,y in F for a,b in DIRS}-old
                for q in boundary:
                    nxt.add(normalize((*F,q)))
            sets=nxt
    assert first_all_private==Counter({(3,1,1):1,(1,3,1):1,(1,1,3):1})
    print("PASS exact small profiles and concentrated support geometry",flush=True)

def compositions(total,k):
    if k==1:
        yield (total,)
    else:
        for i in range(total+1):
            for tail in compositions(total-i,k-1):
                yield (i,*tail)

def tetrahedra():
    pairs=list(combinations(range(4),2))
    triangles=list(combinations(range(4),3))
    contains=[[j for j,e in enumerate(pairs) if set(e)<=set(t)] for t in triangles]
    tested=0
    for A in range(9):
        for B in range(9-A):
            for C in range(9-A-B):
                L=2*A+3*B+4*C
                if A+B<4 or C<A or L<21 or L in (22,23):
                    continue
                for x in compositions(A,6):
                    ts=[sum(x[j] for j in js) for js in contains]
                    for y in compositions(B,4):
                        tested+=1
                        if any(ts[i]+2*y[i]<2 for i in range(4)):
                            continue
                        if any(y[i]==0 and ts[i]==2 and
                               not any(x[j]==2 for j in contains[i]) for i in range(4)):
                            continue
                        minimal=[i for i in range(4) if
                                 (ts[i]==0 and 1<=y[i]<=2) or
                                 (y[i]==1 and (ts[i]<=1 or
                                  (ts[i]==2 and all(x[j]<2 for j in contains[i]))))]
                        glued=set()
                        for i,j in combinations(minimal,2):
                            e=next(iter(set(contains[i])&set(contains[j])))
                            if x[e]==0:
                                glued.update((i,j))
                        if C<A+len(glued):
                            continue
                        if any(y[i]==y[j]==0 and ts[i]==ts[j]==2 and
                               x[next(iter(set(contains[i])&set(contains[j]))) ]==2
                               for i,j in combinations(range(4),2)):
                            continue
                        if A==0 and len(minimal)==4:
                            # Four intersecting minimal triangles imply |F|<=20.
                            # Positivity requires |F|>=24+A+B+C.
                            assert 24+A+B+C>20
                            continue
                        raise AssertionError(("forbidden tetrahedron",A,B,C,x,y))
    print("PASS local tetrahedron sum >= 9; scalar profiles checked",tested,flush=True)

def rectangles():
    rects=[(3*i+k,3*i+l,3*j+k,3*j+l)
           for i,j in combinations(range(3),2)
           for k,l in combinations(range(3),2)]
    minima=[]
    tested=0
    for X in range(10):
        low=1000
        for x in compositions(X,9):
            tested+=1
            total=81+3*X
            for I in rects:
                a,b,c,d=(x[i] for i in I)
                h=sum(v>=2 for v in (max(a,b),max(c,d),max(a,c),max(b,d)))
                total-=min(a+b+c+d,(5+h)//2)
            assert total>=73,(X,x,total)
            low=min(low,total)
        minima.append(low)
    assert minima==[81,80,79,78,77,76,75,74,73,75],minima
    print("PASS exact 3x3 rectangle lower bound",tested,"vectors; minima",minima)
    print("For X >= 10 use 81+3*X-9*4 >= 73.")

if __name__=="__main__":
    honeycomb()
    tetrahedra()
    rectangles()
