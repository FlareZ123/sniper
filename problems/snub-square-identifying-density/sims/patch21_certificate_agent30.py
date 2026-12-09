#!/usr/bin/env python3
"""Exact 21-vertex overlap-potential lower bound; Python standard library only."""
from base64 import b64decode
from zlib import decompress
from struct import iter_unpack
from pathlib import Path
from fractions import Fraction
from full_overlap_gluing_agent30 import (SCALE, SHIFTS, DATA, g, reflect, ball, closed)

SHIFTS21 = [(-1,0),(-1,-1),(-1,1),(1,1),(-2,0),(-2,-1),(-1,2),
            (-2,-2),(-2,2),(-3,-1),(-3,0),(-3,1),(-1,3),(1,3)]

def projector(points, idx, n):
    k=n//2; a=[0]*k; b=[0]*(n-k)
    for i,u in enumerate(points):
        j=idx[u]
        if j<k:a[j]=1<<i
        else:b[j-k]=1<<i
    def tab(weights):
        out=[0]*(1<<len(weights))
        for p in range(1,len(out)):
            bit=p&-p;out[p]=out[p^bit]|weights[bit.bit_length()-1]
        return out
    return tab(a),tab(b)

def pairs(patterns,n):
    k=n//2; return [(p&((1<<k)-1),p>>k) for p in patterns]

def adjust(vs,parts,charge,shifts,encoded,count):
    S=set(vs);idx={v:i for i,v in enumerate(vs)};n=len(vs)
    rows=list(iter_unpack('<BHi',decompress(b64decode(encoded))))
    assert len(rows)==count and len({(j,p) for j,p,z in rows})==count
    assert all(j<len(shifts) and z for j,p,z in rows)
    for j,t in enumerate(shifts):
        a=tuple(u for u in vs if g(t,u) in S);b=tuple(g(t,u) for u in a)
        tab=[0]*(1<<len(a))
        for k,p,z in rows:
            if k==j:assert p<len(tab);tab[p]=z
        if not any(tab):continue
        for h in (lambda u:u,reflect):
            al,ah=projector(tuple(map(h,a)),idx,n);bl,bh=projector(tuple(map(h,b)),idx,n)
            charge=[q-tab[al[l]|ah[r]]+tab[bl[l]|bh[r]] for (l,r),q in zip(parts,charge)]
    return charge

def verify():
    oldvs=sorted(ball((0,0),2));assert len(oldvs)==17
    oldparts=pairs(range(1<<17),17);root=1<<oldvs.index((0,0))
    old=adjust(oldvs,oldparts,[22*SCALE*bool(p&root) for p in range(1<<17)],SHIFTS,DATA,612)
    S={(x,y) for x in range(-2,3) for y in range(-2,3) if abs(x)+abs(y)<4}
    vs=sorted(S);idx={v:i for i,v in enumerate(vs)};assert len(vs)==21 and set(oldvs)<=S
    def mask(A):return sum(1<<idx[u] for u in A)
    cs=set();centers=set().union(*(ball(v,2) for v in S))
    for v in centers:
        a=closed(v)
        if a<=S:cs.add(a)
        for w in ball(v,2)-{v}:
            b=a^closed(w)
            if b<=S:assert b;cs.add(b)
    cm=[mask(c) for c in cs if not any(d<c for d in cs)];assert len(cm)==29
    rl,rh=projector(tuple(map(reflect,vs)),idx,21);patterns=[];total=0
    for p in range(1<<21):
        if not all(p&m for m in cm):continue
        total+=1
        if p<=(rl[p&1023]|rh[p>>10]):patterns.append(p)
    assert (total,len(patterns))==(1531964,766987)
    parts=pairs(patterns,21);al,ah=projector(oldvs,idx,21)
    charge=[old[al[l]|ah[r]] for l,r in parts]
    data=Path(__file__).with_suffix('.b64').read_text().strip()
    charge=adjust(vs,parts,charge,SHIFTS21,data,1059)
    m=min(charge);assert (m,charge.count(m))==(70179996,1)
    lower=Fraction(m,22*SCALE);assert lower==Fraction(17544999,55000000)
    print('21 vertices:',total,'feasible assignments;',len(patterns),'reflection representatives')
    print('Exact charge minimum:',m,'density >=',lower,float(lower))

if __name__=='__main__':verify()
