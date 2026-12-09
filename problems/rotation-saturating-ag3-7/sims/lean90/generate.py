#!/usr/bin/env python3
"""Generate packed finite certificates and Lean kernel-checking obligations.
No correctness trust in this script: every generated table is checked against
literal field arithmetic and every sorted profile against the fiber bound.
"""
from itertools import product, combinations_with_replacement
from math import comb
from pathlib import Path
from collections import Counter
import sys
if hasattr(sys, 'set_int_max_str_digits'):
    sys.set_int_max_str_digits(0)

F = range(7)
P = list(product(F, repeat=2))
def rot(p):
    return (2*p[0] % 7, 4*p[1] % 7)
O = [[(0,0)]] + [(p, rot(p), rot(rot(p))) for p in P[1:] if p == min(p, rot(p), rot(rot(p)))]
Q = [o[0] for o in O]
def lerp(p,r,t):
    return tuple(((1-t)*a+t*b)%7 for a,b in zip(p,r))
T = [[[sum(any(p != r and lerp(p,r,t)==q for p in oi for r in oj) for t in range(2,7)) for oj in O] for oi in O] for q in Q]
H = [[int(q in o or T[qi][i][i]>0) for i,o in enumerate(O)] for qi,q in enumerate(Q)]
B = [sum(x << (3*(17*i+j)) for i,row in enumerate(M) for j,x in enumerate(row)) for M in T]
HB = sum(x << (17*q+i) for q,row in enumerate(H) for i,x in enumerate(row))
def cap(q,f,ids):
    ts = [0]*f + [i+1 for i in ids]
    return sum(H[q][i] for i in ts) + sum(T[q][i][j] for x,i in enumerate(ts) for j in ts[x+1:])
def valid(q,f,ids):
    return f==1 if q==0 else q-1 not in ids
cert = {}
for f,k in [(7,2),(4,3),(1,4)]:
    n = comb(15+k,k)
    C = [None]*n
    hist = Counter()
    for ids in combinations_with_replacement(range(16),k):
        rank = sum(comb(i+j,j+1) for j,i in enumerate(ids))
        assert C[rank] is None
        opts = [q for q in range(17) if valid(q,f,ids) and cap(q,f,ids)<7]
        assert opts, (f,ids)
        q = min(opts,key=lambda q:cap(q,f,ids))
        C[rank] = q
        hist[cap(q,f,ids)] += 1
    assert None not in C
    cert[k] = sum(x << (5*j) for j,x in enumerate(C))
    print(f,k,n,'cap histogram',sorted(hist.items()))
header = '''import RotationFiber
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RotationSaturation

abbrev J := Fin 17
def decodeTy (i : J) : Ty := Fin.cases none some i
def qOf (i : J) : P := match decodeTy i with | none => zeroP | some j => rep j
'''
s = header + 'def pairTable : Array Nat := #[\n' + ',\n'.join('  '+str(x) for x in B) + '\n]\n'
s += f'def hitTable : Nat := {HB}\n'
s += ''.join(f'def cert{k} : Nat := {v}\n' for k,v in cert.items())
s += '''
def pairFast (q i j : J) : Nat := (pairTable.getD q.val 0 >>> (3*(17*i.val+j.val)))%8
def hitFast (q i : J) : Nat := (hitTable >>> (17*q.val+i.val))%2

'''
for q in range(17):
    s += f'theorem pairFast_{q} : ∀ i j : J, pairFast {q} i j = (pairTs (qOf {q}) (decodeTy i) (decodeTy j)).length := by decide +kernel\n'
s += '\ntheorem allJ : ∀ q : J, ' + ' ∨ '.join('q = '+str(q) for q in range(17)) + ' := by decide\n'
s += '''theorem pairFast_correct (q i j : J) : pairFast q i j = (pairTs (qOf q) (decodeTy i) (decodeTy j)).length := by
  rcases allJ q with ''' + '|'.join(f'h{q}' for q in range(17)) + ' <;> subst q\n'
s += ''.join(f'  · exact pairFast_{q} i j\n' for q in range(17))
s += '''
theorem hitFast_correct : ∀ q i : J, hitFast q i = if hit (qOf q) (decodeTy i) then 1 else 0 := by decide

end RotationSaturation
'''
Path('RotationTables.lean').write_text(s)

header='import RotationProfileCore\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace RotationSaturation\n'
for a in range(16):
    s=header
    for k,f,vs in [(2,7,['b']),(3,4,['b','c']),(4,1,['b','c','d'])]:
        vsstr=' '.join(vs); args=' '.join([str(a)]+vs); lis=','.join([str(a)]+vs); bounds=' → '.join(f'{x} ≤ {y}' for x,y in zip([str(a)]+vs,vs))
        s+=f'theorem check{k}_{a} : ∀ {vsstr} : I, {bounds} → fastGood {f} [{lis}] (pick cert{k} (rank{k} {args})) = true := by decide +kernel\n'
    Path(f'RotationCheck{a}.lean').write_text(s+'end RotationSaturation\n')
s='\n'.join(f'import RotationCheck{a}' for a in range(16))+'\nnamespace RotationSaturation\n'
s+='theorem allI : ∀ a : I, '+ ' ∨ '.join('a = '+str(q) for q in range(16))+' := by decide\n'
for k,f,vs in [(2,7,['b']),(3,4,['b','c']),(4,1,['b','c','d'])]:
    vsstr=' '.join(vs); args=' '.join(['a']+vs); lis=','.join(['a']+vs); bounds=' → '.join(f'{x} ≤ {y}' for x,y in zip(['a']+vs,vs))
    s+=f'\ntheorem check{k} (a {vsstr} : I) : {bounds} → fastGood {f} [{lis}] (pick cert{k} (rank{k} {args})) = true := by\n  rcases allI a with '+'|'.join(f'h{x}' for x in range(16))+' <;> subst a\n'
    s+='\n'.join(f'  · exact check{k}_{x} {vsstr}' for x in range(16))+'\n\n'
Path('RotationProfileCert.lean').write_text(s+'end RotationSaturation\n')
