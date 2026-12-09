#!/usr/bin/env python3
"""Exact finite checks of Agent28's thin planar and positive gluing constructions."""
from itertools import product

def matching(F, v, L=2):
    R=set(F); count=0
    for p in sorted(F,key=lambda p:sum(a*b for a,b in zip(p,v))):
        if p not in R: continue
        tile={tuple(a+j*b for a,b in zip(p,v)) for j in range(L)}
        assert len(tile)==L and tile<=R,(p,v,L)
        R.difference_update(tile);count+=1
    assert not R and count*L==len(F)

def thin(L,b):
    assert 1<=b<L and L%b==0
    q=L//b
    cols=[(0,L)]
    for j in range(1,q): cols.extend([(j*b-L,2*L)]*2)
    cols.extend([(0,2*L),(L,L)])
    assert len(cols)==2*q+1
    A={(x,y) for x,(a,n) in enumerate(cols) for y in range(a,a+n)}
    assert len(A)==4*L*L//b
    for v,n in [((1,0),2),((1,b),2),((0,1),L)]:matching(A,v,n)
    return A

def check_glue(A,L,b,c):
    B={(x,y,z) for x,t in A for i,j in product((0,1),repeat=2) for y,z in [(t+j*c,i+j)]}
    assert len(B)==4*len(A)
    for v,n in [((1,0,0),2),((0,1,0),L),((0,0,1),2),((1,b,0),2),((0,c,1),2)]:matching(B,v,n)

def main():
    n=0
    for L in range(2,31):
        for b in range(1,L):
            if L%b==0:
                A=thin(L,b)
                for c in (2*L,2*L+1,3*L+2):check_glue(A,L,b,c);n+=1
        for b in (L,L+1,2*L):
            A={(i+j,t+j*b) for i,j in product((0,1),repeat=2) for t in range(L)}
            assert len(A)==4*L
            for c in (b+L,b+L+1,2*b+L):check_glue(A,L,b,c);n+=1
    print(f"{n} exact rank-three AP witnesses and all thin seeds PASS")
if __name__=="__main__":main()
