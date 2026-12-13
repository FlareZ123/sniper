#!/usr/bin/env python3
"""Independent exact nine-row strip, quadrant and positive-witness replay."""
from itertools import product
D=((1,0),(-1,0),(0,1),(0,-1))
def nbr(x): return [(x[0]+a,x[1]+b) for a,b in D]
def sq(S): return {p for p in S if {(p[0]+i,p[1]+j) for i,j in product((0,1),repeat=2)}<=S}
def legal(S,h,o,P):
    B=sq(S); A=[]
    for x in nbr(h):
        for y in nbr(x):
            if x in S or y in S: continue
            C=sq(S|{x,y})-B; q=(x[0]==y[0])
            if P and any(all(a[0]==b[0] or a[1]==b[1] for b in P) for a in C): continue
            if not C and o==q: continue
            A.append((x,y,q,C))
    return [p for p in A if p[3]] or A
def first(x,y): return ({x,y},y,x[0]==y[0],set())
def step(st,m):
    S,h,o,P=st
    x,y=m
    choices=[(a,b,q,C) for a,b,q,C in legal(*st) if (a,b)==m]
    assert len(choices)==1,(st,m,legal(*st))
    _,_,q,C=choices[0]
    return S|{x,y},y,q,C
def restricted(st,pred): return {(x,y) for x,y,_,_ in legal(*st) if pred(x) and pred(y)}
quad=lambda x:x[0]>=0 and x[1]>=0
strip=lambda x:0<=x[0]<4 and x[1]>=0
st=first((0,0),(0,1))
for m in [((1,1),(1,0)),((2,0),(3,0)),((3,1),(2,1))]:
    assert restricted(st,quad)=={m}
    st=step(st,m)
rows={
 'R':{((2,2),(1,2)):'U',((2,2),(3,2)):'L'},
 'U':{((1,3),(1,4)):'U2'},
 'U2':{((2,4),(2,3)):'U3',((0,4),(0,3)):None},
 'U3':{((3,3),(3,4)):None,((3,3),(3,2)):None},
 'L':{((3,3),(3,4)):'L2'},
 'L2':{((2,4),(2,3)):'L3'},
 'L3':{((1,3),(1,2)):'LL',((1,3),(1,4)):'LR'},
 'LL':{((0,2),(0,3)):None},
 'LR':{((1,5),(0,5)):None}}
states={'R':st}
for name,opts in rows.items():
    assert restricted(states[name],strip)==set(opts),(name,restricted(states[name],strip))
    for m,child in opts.items():
        if child: states[child]=step(states[name],m)
print('Quadrant opening and all nine half-strip rows agree.')
st=first((0,0),(1,0))
for m in [((1,1),(0,1)),((0,2),(0,3)),((1,3),(1,2))]: st=step(st,m)
assert st[0]==set(product(range(2),range(4)))
print('Positive 2x4 witness and prefixes pass.')
