#!/usr/bin/env python3
"""Finite degree certificate for the uniform cube multiscale expansion.
Run after cube_lattices_agent99.cpp full; no new enumeration is needed.
The analytic Schur-resolvent and graph interpolation argument is in the proof.
"""
from collections import defaultdict
from itertools import combinations
from math import gcd
import sys

def load(path):
    out=defaultdict(lambda:[0]*10)
    for line in open(path):
        r,div,k,co,*data=map(int,line.split())
        assert len(data)==4*k and 0<=r<=9
        rows=tuple(tuple(data[4*i:4*i+4]) for i in range(k))
        out[div,rows][9-r]+=co
    return {key:p for key,p in out.items() if any(p)}

def degree(p):return max(i for i,c in enumerate(p) if c)
def e(rows,k):
    rr=[row[k:k+2] for row in rows]
    g=gcd(*(z for row in rr for z in row))
    d=gcd(*(x[0]*y[1]-x[1]*y[0] for x,y in combinations(rr,2)))
    if not g:return 2
    if not d:return 1+int(g!=1)
    assert d%g==0
    return int(g!=1)+int(d//g!=1)

def pair(*rows): return (-1,rows)
# Each value gives (degree, leading coefficient). The names agree with proof.
leading={
 'J':(pair(),9,1),
 'b1':(pair((0,1,0,0)),8,1),'1d':(pair((0,0,0,1)),8,1),
 'B':(pair((0,1,0,-1)),7,-3),'BB':(pair((0,1,0,0),(0,0,0,1)),7,1),
 'U':(pair((1,1,-1,-1)),7,-2),
 'u1':(pair((1,1,0,0)),6,2),'1v':(pair((0,0,1,1)),6,2),
 'M':(pair((1,0,-1,-1),(0,1,0,0)),6,-2),
 'Mt':(pair((1,1,-1,0),(0,0,0,1)),6,-2),
 'A':(pair((1,0,-1,0)),6,6),
 'I':(pair((1,0,-1,0),(0,1,0,-1)),6,-4),
 'BU':(pair((0,1,-1,-1)),5,-2),'UB':(pair((1,1,0,-1)),5,-2),
 'B0U0':(pair((0,1,0,0),(0,0,1,1)),5,4),
 'U0B0':(pair((1,1,0,0),(0,0,0,1)),5,4),
 'U0U0':(pair((1,1,0,0),(0,0,1,1)),5,4),
 'AI0d':(pair((1,0,-1,0),(0,0,0,1)),5,6),
 'AI0b':(pair((1,0,-1,0),(0,1,0,0)),5,6),
 'I0':(pair((1,0,-1,0),(0,1,0,0),(0,0,0,1)),5,-10),
 'L':(pair((2,1,-2,-1)),5,-1),
 'parity':((10,()),4,-2),
 'parityb':((2,()),3,1),'parityd':((8,()),3,1),
}

def main(path):
    D=load(path)
    keys=set()
    for name,(key,deg,lc) in leading.items():
        assert key not in keys;keys.add(key)
        assert degree(D[key])==deg and D[key][deg]==lc,(name,D[key])
    residual=[];vanish=0
    for (div,rows),p in D.items():
        if (div,rows) in keys:continue
        if (1,0,0,0) in rows or (0,0,1,0) in rows:
            vanish+=1;continue
        # Factor t_2<=h for div>=0. Row/column bounds from Smith ranks.
        exponent2=2*degree(p)+e(rows,0)+e(rows,2)+2*int(div>=0)
        assert exponent2<=11,(div,rows,p,exponent2)
        residual.append((exponent2,sum(abs(c) for c in p)))
    print('PASS',len(D),'aggregated patterns;',len(keys),'explicit leading terms;',vanish,'vanishing terms;',len(residual),'remainder terms')
    print('max twice residual exponent',max(x for x,c in residual),'absolute norm constant',sum(c for x,c in residual))
    # Transpose equality of the retained asymmetric pairs is needed.
    for x,y in [('b1','1d'),('u1','1v'),('M','Mt'),('BU','UB'),('B0U0','U0B0'),('AI0d','AI0b'),('parityb','parityd')]:
        assert D[leading[x][0]]==D[leading[y][0]],(x,y)
    # Multiplicity certificate for six centers: (scale exponent, multiplier).
    # For h sufficiently large, absorb same/lower-scale constant factors
    # into h^(1/1000). Higher-scale factors have total product <=2.
    scales=[6,6,8,8,8,12]
    # Exponent units 1/1000, own radius exponent -250, each other
    # factor bounded by h^(1000*positive scale difference+1).
    mult=[8,8,200,200,200,120000]
    # Large multiplicity appears in ALL other factors only if using a
    # uniform bound. For smaller |z| than a root's scale, those factors
    # are <=1+O(h^-2) and the product is uniformly <=2 for h large.
    # Thus account only same and lower scale roots; absorb a fixed constant.
    for j,s in enumerate(scales):
        exponent=-250*mult[j]+sum((1000*(s-t)+1)*mult[k] for k,t in enumerate(scales) if k!=j and t<=s)
        assert exponent<=-1000,(j,exponent)
    print('PASS filter degree',sum(mult),'multiplicities',mult)

if __name__=='__main__':main(sys.argv[1])
