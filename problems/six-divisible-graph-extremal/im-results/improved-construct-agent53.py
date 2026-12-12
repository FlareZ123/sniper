#!/usr/bin/env python3
"""Deterministic sparse encodings of the explicit rank-15 sequence."""
from collections import Counter
from math import ceil
from functools import lru_cache
import argparse
from pathlib import Path
from runpy import run_path
_base = run_path(str(Path(__file__).with_name("construct-agent53.py")))
Graph, seed, base_sequence, check_sequence, verify_term = (_base[n] for n in ('Graph', 'seed', 'base_sequence', 'check_sequence', 'verify_term'))

SHEAR_SIMPLE=(1,1,0,1,0,0,0,0,1,1,0,1,0,0)
SHEAR_BIP=(1,1,0,1,1,1,0,1,1,1,0,1,0,0)
SIDE_BIP=tuple(map(int,'000000001011000'))

def sequence(t,bip):
    v=SHEAR_BIP if bip else SHEAR_SIMPLE
    S=[tuple((a[i]+v[i]*a[-1])%6 for i in range(14))+(a[-1],) for a in base_sequence(False)]
    F1=tuple(int(i==12) for i in range(15));P=S.copy()
    for _ in range(4):P.remove(F1)
    seq=[((0,1),)]*5;r=1;root=0;sides=[0]
    for _ in range(t):
        seq.remove(((root,1),));ix=list(range(r,r+14));ix.insert(12,root);r+=14
        if bip:sides.extend(SIDE_BIP[i] for i in range(15) if i!=12)
        else:sides.extend([0]*14)
        seq.extend(tuple(sorted((ix[j],x) for j,x in enumerate(a) if x)) for a in P)
        root=ix[13]
    assert len(seq)==71*t+5 and r==14*t+1
    assert len(sides)==r
    return seq,sides

@lru_cache(None)
def bsize(x,y,m,n):
    # x,y: required external degrees on A,B; m,n: max multiplicities.
    if y==0 and m<=1 and x<=6:return (0,1)
    if x==0 and n<=1 and y<=6:return (1,0)
    return min(((a,b) for a in range(max(1,n),max(2,n,x+y+2))
                  for b in range(max(1,m),max(2,m,x+y+2))
                  if x<=5*b-a+1 and y<=5*a-b+1),key=lambda p:(sum(p),p))

def cyclic(labels,pts):
    rows=[[] for _ in pts]
    for i,x in enumerate(labels):rows[i%len(pts)].append(x)
    assert all(len(set(row))==len(row) for row in rows)
    return rows

def degseq(rows,total):
    d=[1]*len(rows);left=total-len(rows)
    for i,row in enumerate(rows):
        x=min(left,5-len(row));assert x>=0;d[i]+=x;left-=x
    assert left==0
    return d

def bitree(g,A,B,da,db):
    # Positive degrees on each side, summing to |A|+|B|-1.
    if len(A)==1:
        assert da==[len(B)] and db==[1]*len(B)
        for b in B:g.edge(A[0],b)
    elif len(B)==1:
        bitree(g,B,A,db,da)
    elif 1 in da:
        i=da.index(1);j=next(j for j,x in enumerate(db) if x>1)
        g.edge(A[i],B[j]);db=db.copy();db[j]-=1
        bitree(g,A[:i]+A[i+1:],B,da[:i]+da[i+1:],db)
    else:
        bitree(g,B,A,db,da)

def construct(t,bip):
    g=Graph();seed(g)
    if not bip:
        g.edge(0,1);g.edge(0,2)
    n0,e0=g.stats(True,bip);assert (n0,e0)==(37,180 if bip else 182)
    old=list(range(n0));oldA=[i for i in old if g.side[i]==0];oldB=[i for i in old if g.side[i]==1]
    S,sides=sequence(t,bip);coord=[g.vertices(1,s)[0] for s in sides];direct=set();units=Counter();gs=0
    for a in S:
        start=len(g.edges);support=[coord[j] for j,x in a for _ in range(x)]
        d=len(support);M=max(x for _,x in a);inside=[]
        if d==1:
            c=support[0];j=units[c];units[c]+=1
            g.edge(c,(oldB if g.side[c]==0 else oldA)[j] if bip else old[j])
        elif d==2 and M==1 and (not bip or g.side[support[0]]!=g.side[support[1]]) and tuple(support) not in direct:
            direct.add(tuple(support));g.edge(*support)
        elif not bip:
            s=max(1,M,ceil((d-2)/4));inside=g.vertices(s)
            rows=cyclic(support,inside)
            if s>1:
                ends=[x for x,row in zip(inside,rows) if len(row)>4]
                assert len(ends)<=2
                ends+=( [x for x in inside if x not in ends][:2-len(ends)] )
                g.path([ends[0]]+[x for x in inside if x not in ends]+[ends[1]])
            internaldeg=Counter(x for e in g.edges[start:] for x in e)
            for x,row in zip(inside,rows):
                pad=6-internaldeg[x]-len(row);assert pad>=0
                for y in row+old[:pad]:g.edge(x,y)
        else:
            sa=[x for x in support if g.side[x]==0];sb=[x for x in support if g.side[x]==1]
            ma=max(Counter(sa).values(),default=0);mb=max(Counter(sb).values(),default=0)
            na,nb=bsize(len(sa),len(sb),ma,mb);A=g.vertices(na,0);B=g.vertices(nb,1);inside=A+B
            if not na:
                for y in sa+oldA[:6-len(sa)]:g.edge(B[0],y)
            elif not nb:
                for y in sb+oldB[:6-len(sb)]:g.edge(A[0],y)
            else:
                ra=cyclic(sb,A);rb=cyclic(sa,B)
                da=degseq(ra,na+nb-1);db=degseq(rb,na+nb-1);bitree(g,A,B,da,db)
                for pts,rows,deg,oldp in [(A,ra,da,oldB),(B,rb,db,oldA)]:
                    for x,row,k in zip(pts,rows,deg):
                        p=6-k-len(row);assert p>=0
                        for y in row+oldp[:p]:g.edge(x,y)
        verify_term(g,start,coord,tuple(dict(a).get(j,0) for j in range(len(coord))),inside)
        gs+=len(inside)
    n,e=g.stats(True,bip);assert gs==(83 if bip else 62)*t,(gs,t)
    assert (n,e)==((97*t+38,486*t+185) if bip else (76*t+38,381*t+187)),(n,e)
    return g

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('kind',choices=['simple','bip']);p.add_argument('t',type=int);p.add_argument('--edges',action='store_true');args=p.parse_args()
    assert args.t>=1;check_sequence();g=construct(args.t,args.kind=='bip');n,e=g.stats(True,args.kind=='bip')
    print(f'{args.kind}: n={n}, e={e}, excess={e-5*n}')
    if args.edges:
        for a,b in g.edges:print(a,b)
