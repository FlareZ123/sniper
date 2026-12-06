#!/usr/bin/env python3
"""Generate ordinary Lean kernel-reduction checks for all antichain operations.
The generator uses the exact antichain certificate produced by its companion.
No native_decide or externally trusted axiom is emitted.
"""
import json,sys
from pathlib import Path
from cactus_palette_automaton_agent27 import E,C,pair
from cactus_palette_antichain_agent27 import leq
here=Path(__file__).resolve().parent
raw=json.loads((here/'cactus_palette_antichain_certificate.json').read_text())
T={k:[(tuple(a),tuple(b)) for a,b in v] for k,v in raw.items()}

def mat(A):return '['+','.join(map(str,A))+']'
def state(A):return '('+mat(A[0])+','+mat(A[1])+')'
def name(k,i):return f'{k}_{i}'

def target(k,A):
    if not any(A[0]):return None
    for i,B in enumerate(T[k]):
        if A[0]==B[0] and leq(B[1],A[1]):return name(k,i)
    raise AssertionError((k,A))

def check(k,A,expr):
    w=target(k,A)
    return f'emptyE ({expr})' if w is None else f'cover ({expr}) {w}'

def tests():
    yield check('r',(E.id,C.id),'base')
    for i,R in enumerate(T['r']):
        x=name('r',i)
        yield f'(!feasible {x}.1 || feasible {x}.2)'
        yield check('b',pair('edge',R),f'pair1 edge {x}')
        yield check('t',pair('trans',R),f'pair1 trans {x}')
        for j,B in enumerate(T['b']):yield check('r',pair('combine',R,B),f'pair2 combine {x} {name("b",j)}')
    for i,B in enumerate(T['t']):yield check('p1',pair('start',B),f'pair1 start {name("t",i)}')
    for k in ('p1','p2'):
        for i,P in enumerate(T[k]):
            x=name(k,i)
            if k=='p2':yield check('b',pair('close',P),f'pair1 close {x}')
            for j,B in enumerate(T['t']):yield check('p2',pair('extend',P,B),f'pair2 extend {x} {name("t",j)}')

if __name__=='__main__':
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 0
    offset=int(sys.argv[2]) if len(sys.argv)>2 else 0
    mode=sys.argv[3] if len(sys.argv)>3 else 'kernel'
    assert mode in ('kernel','eval')
    path=here/'CactusPaletteKernelAgent27.lean'
    with path.open('w') as f:
        f.write((here/'CactusPaletteKernelAgent27_base.lean').read_text())
        f.write('\nnamespace CactusPaletteKernel\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n')
        for k,S in T.items():
            for i,A in enumerate(S):f.write(f'def {name(k,i)} : State := {state(A)}\n')
        X=list(tests());print('tests',len(X));X=X[offset:offset+limit] if limit else X[offset:]
        for i in range(0,len(X),32):
            expr='([\n  '+',\n  '.join(X[i:i+32])+'\n] : List Bool).all id'
            if mode=='kernel':f.write(f'theorem chunk_{(offset+i)//32} : {expr} = true := by decide\n')
            else:f.write(f'#eval (show IO Unit from if {expr} then pure () else throw (IO.userError \"chunk {(offset+i)//32} failed\"))\n')
        f.write('end CactusPaletteKernel\n')
    print(path, path.stat().st_size)
