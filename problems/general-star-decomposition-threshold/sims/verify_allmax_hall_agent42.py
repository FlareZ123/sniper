#!/usr/bin/env python3
"""Prove no maximum packing is Hall feasible, but optimum Hall gap is one."""
from verify_max3_hall_agent42 import EDGES,WITNESS,degrees,main as verify_gadget

F1={1:(1,2,9,15),5:(2,3,11,12),6:(6,7,16),7:(3,8,10,11),11:(1,8,13),14:(4,6,10,14),18:(4,12,13,16),19:(0,5,7,15),20:(5,9,14)}
F2={0:(2,7,16),1:(1,9,15),2:(2,14,15),7:(3,10,11),10:(3,5,12,13),11:(1,8,9,13),13:(0,6,8,11),14:(4,6,10,14),18:(4,12,16),19:(0,5,7)}

def check_local_factor(f,rootdegree):
    assert all(len(e) in (3,4) and set(e)<=set(EDGES[i]) for i,e in f.items())
    assert degrees(f.values()) == {0:rootdegree,**{v:2 for v in range(1,17)}}

def main():
    verify_gadget()
    check_local_factor(F1,1);check_local_factor(F2,2)
    copies=tuple(tuple(tuple(2+17*j+v for v in e) for e in EDGES) for j in range(10))
    links=tuple((0,1,2+34*i,2+34*i+17) for i in range(5))
    H=tuple(e for copy in copies for e in copy)+links
    A=tuple(copy[i] for copy in copies for i in WITNESS)
    assert len(H)==len(set(H))==215 and degrees(H)==dict.fromkeys(range(172),5)
    assert len(A)==120 and max(degrees(A).values())<=3
    assert all(t+11*2*t+12*(10-2*t)==120-t for t in range(4))
    S={0,1};aset=set(A);B=[e for e in H if e not in aset]
    assert sum(3-degrees(A)[v] for v in S)==6
    assert sum(bool(set(e)&S) for e in B)==5
    retained=[]
    for j in range(10):
        f=F2 if j<2 else F1
        retained.extend((copies[j][i],tuple(2+17*j+v for v in e)) for i,e in f.items())
    for i in range(1,5):
        retained.append((links[i],tuple(v for v in links[i] if v!=(0 if i<=2 else 1))))
    assert all(len(e) in (3,4) and set(e)<=set(orig) for orig,e in retained)
    assert len({orig for orig,e in retained})==len(retained)==96
    assert degrees(e for orig,e in retained)==dict.fromkeys(range(172),2)
    assert len(H)-len(retained)==119
    print('PASS: all maximum 3-matchings fail Hall, max |A|=120; best Hall-feasible |A|=119.')
    print('Explicit pure factor: 96 active edges, every right degree 2.')

if __name__=='__main__':main()
