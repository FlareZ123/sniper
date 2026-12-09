#!/usr/bin/env python3
"""All-order certificate: isolation <= packing for chordal omega <= 3."""
from itertools import product
from collections import Counter
from pathlib import Path
import importlib.util
spec = importlib.util.spec_from_file_location('two_tree', Path(__file__).with_name('check-2tree-agent47.py'))
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)

DATA = '''
.dd.ddddddd..d.. .b..bbb..bbb..bb
.....e.......... .....cb..ba.....
.ccccccccccccccc .....cc..cc.....
....dddd........ .....cc..bb.....
.d...d...d...d.. .....cb..cb.....
.d..dddd.ddc.dcc .b..bcb..bbb..bb
.c..cddd.dcc.dcc .....cc..cb.....
.d..dddd.ddc.ddc ....bcb..bbb....
.c..cccc.ccc.ccc .....dc..cc.....
.d..dddd.ddd.dcc .b...cb..bb...b.
.cc.ccccccc.ccc. ....ccc..ccc....
.ccccccccccc.c.. .c...cc..cc...c.
'''
A = tuple(tuple(None if c=='.' else ord(c)-ord('c') for c in line.replace(' ',''))
          for line in DATA.strip().splitlines())

def viso(l,r,side):
    a,b=map(m.flags,divmod(l,4)); c,d=map(m.flags,divmod(r,4))
    t=(a,b)[side]
    if t[:2]!=c[:2] or (d[1] and not d[2]): return None
    u=m.code(*t[:2],t[2] or c[2]); out=list(divmod(l,4));out[side]=u
    return m.idx(*out),-int(d[0])

def vpack(l,r,side):
    a,b=divmod(l,4); c,d=divmod(r,4)
    if not m.valid(a,b) or not m.valid(c,d): return None
    t=(a,b)[side]
    if (t==0)!=(c==0) or (t!=0 and t+c<3): return None
    out=(min(a,1+c),min(b,c)) if side else (min(a,c),min(b,1+c))
    return m.idx(*out),int(d==0)

def vtrans(side):
    T=[]
    for l,r in product(range(16),repeat=2):
        for off,fun in [(0,viso),(16,vpack)]:
            v=fun(l,r,side)
            if v is not None:
                k,c=v
                T.extend((off+l,off+r,j,c) for j in m.WEAK[off+k])
    return tuple(T)

OPS=(('triangle',m.SER),('parallel',m.PAR),('vertex-left',vtrans(0)),('vertex-right',vtrans(1)))

def check():
    assert len(A)==12 and all(len(a)==32 for a in A)
    assert all(v is None or m.valid(*divmod(i,4)) for a in A for i,v in enumerate(a[16:]))
    W=[(k,m.implies(a,m.base())) for k,a in enumerate(A) if m.implies(a,m.base()) is not None]
    assert W
    print('Base witnesses:',W)
    assert all(m.root_margin(a)>=0 for a in A)
    print('Root margins:',[m.root_margin(a) for a in A])
    for name,T in OPS:
        shifts=Counter(); counts=Counter()
        for i,j in product(range(len(A)),repeat=2):
            raw=m.merge(A[i],A[j],T)
            W=[(k,m.implies(a,raw)) for k,a in enumerate(A) if m.implies(a,raw) is not None]
            assert W,(name,i,j)
            shifts[W[0][1]]+=1;counts[len(W)]+=1
        print(name,len(A)**2,'ordered merges; shifts',sorted(shifts.items()),'witness counts',sorted(counts.items()))
    print('PASS: all-order chordal clique-number-three certificate')

if __name__=='__main__': check()
