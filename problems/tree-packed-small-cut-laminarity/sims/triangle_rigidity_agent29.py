"""Exact finite diagnostics for triangle atom rigidity at epsilon=1/3."""
from itertools import combinations, product
from fractions import Fraction as F

def dist(a,b): return (a^b).bit_count()
def tree(V,E):
    seen={V[0]}
    for _ in V:
        for a,b in E:
            if a in seen or b in seen: seen.update((a,b))
    return len(seen)==len(V)
def load(E): return tuple(sum(((a^b)>>i)&1 for a,b in E) for i in range(3))
def full(V):
    return all(len({((a>>i)&1, (a>>j)&1) for a in V})==4
               for i,j in combinations(range(3),2))
def check_cube():
    counts={};valid={};n_trees=0
    for n in range(4,9):
        for V in combinations(range(8),n):
            if not full(V): continue
            counts[n]=counts.get(n,0)+1
            if n>6: continue
            good=[]
            for E in combinations(list(combinations(V,2)),n-1):
                if sum(dist(a,b) for a,b in E)!=5 or not tree(V,E): continue
                if sorted(load(E))!=[1,2,2]: continue
                good.append(E);n_trees+=1
            if {load(E).index(1) for E in good}=={0,1,2}:
                valid[n]=valid.get(n,0)+1
                if n==5:
                    assert len(good)==3
                    unit={e for e in combinations(V,2) if dist(*e)==1}
                    assert len(unit)==3 and all(unit<=set(E) for E in good)
                if n==6:
                    missing=set(range(8))-set(V)
                    assert dist(*missing)==3 and len(good)==6
    assert counts=={4:2,5:8,6:16,7:8,8:1}
    assert valid=={5:8,6:4}
    return counts,valid,n_trees

def min_split(E,X,U):
    # X=None is a whole-atom cut. Otherwise split X into two nonempty parts;
    # each incident edge can attach to its matching side. One internal edge.
    return int(X is not None)+sum((a in U)!=(b in U) for a,b in E if X not in (a,b))
def masks(V):
    for k in range(len(V)+1):
        for U in combinations(V,k): yield set(U)
def check_star():
    Z,H=0,7;Q=[3,5,6];V=[Z,H]+Q
    E=[[(H,q) for q in Q]+[(Z,i)] for i in Q]
    count=0
    for X in [None]+V:
        for U in masks([v for v in V if v!=X]):
            if X==Z:
                if H in U: continue
            elif Z in U: continue
            cost=F(sum(min_split(e,X,U) for e in E),3)
            if X is None:
                expect=(H not in U and len(U)<=1) or (H in U and len(U&set(Q))>=2)
            elif X==Z:
                expect=not U
            elif X==H:
                expect=len(U)<=2
            else:
                expect=not U or U==({H}|(set(Q)-{X}))
            assert (cost<=F(5,3))==expect,(X,U,cost)
            count+=1
    return count

def check_hexagon():
    V=[1,3,2,6,4,5]
    edges=list(zip(V,V[1:]+V[:1]));classes=[[e for e in edges if e[0]^e[1]==1<<i] for i in range(3)]
    assert all(len(c)==2 for c in classes)
    packs=[[[e for e in edges if e!=omit] for omit in omits] for omits in product(*classes)]
    count=0
    for X in [None]+V:
        for U in masks([v for v in V if v!=X]):
            costs=[F(sum(min_split(E,X,U) for E in pack),3) for pack in packs]
            b=sum((a in U)!=(c in U) for a,c in edges if X not in (a,c))
            assert (min(costs)<=F(5,3))==(b<= (2 if X is None else 1)),(X,U,costs)
            if X is not None and b==1:
                assert min(costs)==F(5,3)
            count+=1
    return count

if __name__=='__main__':
    print('cube supports, feasible supports, candidate trees:',check_cube())
    print('star fourth-cut patterns:',check_star())
    print('hexagon fourth-cut patterns:',check_hexagon())
    print('PASS')
