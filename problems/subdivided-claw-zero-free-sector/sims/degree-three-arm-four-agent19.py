#!/usr/bin/env python3
"""Replay the stronger S444-free pair using the original exact certificate routines."""
import runpy
from pathlib import Path

d = runpy.run_path(str(Path(__file__).with_name('degree-three-long-arm-agent19.py')))
cells = d['CELLS']
cells['E'] = (10, ((0,9),(0,4),(1,5),(1,9),(2,6),(3,8),
                    (4,6),(4,8),(5,8),(5,6),(7,9)), 5)
cells['S'] = (7, ((4,3),(3,5),(5,6),(5,2),(6,0),(6,1)), 4)
chain,find_claw,jets,multiply,coeff = (d[k] for k in ('chain','find_claw','jets','multiply','coeff'))
t = r = 4
for tag in ('Q','E','S'):
    g=chain('Q'*(2*t)+tag+'Q'*(2*t))
    witness,count=find_claw(g,t)
    assert witness is None,(tag,witness)
    print('local S444 exclusion',tag,len(g),'vertices;',count,'candidate triples')
assert find_claw(chain('Q'*6+'E'+'Q'*6),3)[0] is not None
Q,_=jets('Q'); E,_=jets('E'); S,_=jets('S')
for _ in range(r): E=multiply(E,Q); S=multiply(S,Q)
assert coeff(E,0)==[[1,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,2]]
assert coeff(E,1)==[[0,0,0,0],[1,0,0,3],[1,0,0,3],[0,2,2,0]]
assert coeff(S,0)==[[1,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0]]
assert coeff(S,1)==[[0,0,0,0],[1,0,0,0],[1,0,0,0],[0,0,0,0]]
assert coeff(S,2)==[[13,0,0,6],[0,0,0,0],[0,0,0,0],[3,0,0,2]]
print('improved blocked E0,E1,S0,S1,S2 exact coefficient checks: PASS')
for s in (2,3):
    g=chain((('E'+'Q'*r)*s+'S'+'Q'*r)*s,cyclic=True)
    assert len(g)==s*(26*s+23)
    w,c=find_claw(g,t)
    assert w is None,w
    print('improved cyclic regression',s,len(g),'vertices;',c,'candidate triples')
print('IMPROVED PASS')
