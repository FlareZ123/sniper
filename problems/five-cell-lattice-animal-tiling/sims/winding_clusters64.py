#!/usr/bin/env python3
"""Exact staircase/2-cycle cover diagnostic, integer coordinates only."""
from collections import Counter
from itertools import combinations
from math import gcd
from random import Random

def add(a,b): return a[0]+b[0],a[1]+b[1]
def mul(a,b): return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def scale(g,a): return g*a[0],g*a[1]
U=((1,0),(0,1),(-1,0),(0,-1))
def rot(j,a): return mul(U[j],a)
def center(C): return sum(C)*pow(len(C),-1,5)%5

def staircase(g,b,swap):
    # Coordinates in units of d,id.  Main cycle uses +first, then b second.
    s=1 if b>=0 else -1; k=abs(b)
    cv=lambda x,y: (y%g,x%g) if swap else (x%g,y%g)
    j0,jp,jn=(1,0,2) if swap else (0,1,3)
    cyc=[]
    # At (x,b*x), take +first; the next k edges run along second axis.
    for x in range(g):
        cyc.append((cv(x,b*x),j0))
        for r in range(k): cyc.append((cv(x+1,b*x+s*r),jp if s>0 else jn))
    cycles=[cyc]
    # Cycle visits each column in a contiguous interval of k+1 rows.
    for x in range(g):
        used={b*x%g, *((b*(x-1)+s*r)%g for r in range(k))}
        rem=[(b*x+s*r)%g for r in range(1,g-k)]
        assert len(used)==k+1 and not (used&set(rem)) and len(rem)%2==0
        for i in range(0,len(rem),2):
            cycles.append([(cv(x,rem[i]),jp if s>0 else jn),(cv(x,rem[i+1]),jn if s>0 else jp)])
    return cycles

def cover(g,d,B,C,ell):
    def phi(z): return (ell[0]*z[0]+ell[1]*z[1])%5
    assert gcd(g,d[0]*d[0]+d[1]*d[1])==1
    colsB=[{phi(rot(j,z)) for z in B} for j in range(4)]
    colsC=[{phi(rot(j,z)) for z in C} for j in range(4)]
    assert all(len(a)==len(B) for a in colsB) and all(len(a)==len(C) for a in colsC)
    D=[set(range(5))-x for x in colsB]
    cc=list(map(center,colsC)); ss=list(map(center,D))
    assert len({frozenset((v-c)%5 for v in x) for x,c in zip(colsC+D,cc+ss)})==1
    V=[(phi(rot(j,d))+g*(cc[j]-ss[j]))%5 for j in range(4)]
    if g%2==0:
        cycles=[[((x,y),0),((x+1,y),2)] for y in range(g) for x in range(0,g,2)]
    else:
        swap=V[1]==0 and V[0]!=0
        u,v=(V[1],V[0]) if swap else (V[0],V[1])
        b=next(b for b in (0,-2,2,-4,4) if abs(b)<g and (u+b*v)%5==0)
        cycles=staircase(g,b,swap)
    def label(z):
        x,y=z[0]%g,z[1]%g
        return x,y,phi(((z[0]-x)//g,(z[1]-y)//g))
    def lift(v):
        return next((x,0) for x in range(5) if phi((x,0))==v) if ell[0] else next((0,y) for y in range(5) if phi((0,y))==v)
    seen=set(); vertices=set()
    A=[scale(g,z) for z in B]+[add(d,scale(g,z)) for z in C]
    for cyc in cycles:
        t=mul(d,cyc[0][0]); t0=t
        for n,(xy,j) in enumerate(cyc):
            assert xy not in vertices; vertices.add(xy)
            nxt,k=cyc[(n+1)%len(cyc)]
            assert tuple(v%g for v in add(xy,U[j]))==nxt
            assert tuple(v%g for v in t)==tuple(v%g for v in mul(d,xy))
            for z in A:
                cell=label(add(t,rot(j,z)))
                assert cell not in seen; seen.add(cell)
            t=add(t,add(rot(j,d),scale(g,lift((cc[j]-ss[k])%5))))
        assert label(t)==label(t0)
    assert len(vertices)==g*g and len(seen)==5*g*g
    return len(seen),len(cycles)

def main():
    rng=Random(64); count=Counter(); cells=0
    for g in (2,3,4,5,6,7,9,10,11,15,19,25,31,49,125):
        for rep in range(12):
            d=(rng.randrange(-10**12,10**12),rng.randrange(-10**12,10**12))
            while gcd(g,d[0]*d[0]+d[1]*d[1])!=1:
                d=(rng.randrange(-10**12,10**12),rng.randrange(-10**12,10**12))
            # Arbitrary 4-point core injective under an eigenprojection.
            ell=(1,rng.choice((2,3))); colors=rng.sample(range(5),4)
            B=[]
            for c in colors:
                y=rng.randrange(-10**8,10**8); x=c-ell[1]*y+5*rng.randrange(-10**8,10**8)
                B.append((x,y))
            C=[(rng.randrange(-10**9,10**9),rng.randrange(-10**9,10**9))]
            z,_=cover(g,d,B,C,ell); cells+=z;count['4+1']+=1
            # Matched pair on a common direction, any offset d, for g>=5 or even.
            if g>=5 or g%2==0:
                E=set(rng.sample(range(5),3)); F=sorted(set(range(5))-E)
                shift=rng.randrange(5); F=[(x+shift)%5 for x in F]
                B=[(x+5*rng.randrange(-10**9,10**9),0) for x in E]
                C=[(x+5*rng.randrange(-10**9,10**9),0) for x in F]
                z,_=cover(g,d,B,C,(1,rng.choice((1,4))));cells+=z;count['3+2']+=1
    # Exhaust every scalar residue triple and matched pair; deep odd g, collinear d.
    for B0 in combinations(range(5),3):
        D0=set(range(5))-set(B0)
        for shift in range(5):
            C0=[(x+shift)%5 for x in D0]
            for d0 in (1,2,3,4):
                for g in (5,25):
                    z,_=cover(g,(d0,0),[(x,0) for x in B0],[(x,0) for x in C0],(1,1))
                    cells+=z;count['3+2 exhaustive']+=1
    print(dict(count), 'covers',sum(count.values()),'cells',cells,'PASS')
if __name__=='__main__':main()
