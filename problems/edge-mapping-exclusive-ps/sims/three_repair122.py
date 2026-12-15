#!/usr/bin/env python3
"""Replay all 23 A55 maximal three-site K=5 ledgers, with A122 parity.

This wrapper is intentionally a small patch to the pinned A54 corrected
projection, not a copied generator. Five cases previously retired by
separate analytic arguments are its default targets. UNSAT is accepted
only with a successful strict Lean LRAT checker.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import types

ALL = {(0,8),(1,8),(3,8),(4,8),(6,8),(8,8),(9,8),(10,8),
       (11,8),(12,8),(14,8),(20,7),(20,8),(24,7),(24,8),(25,7),
       (25,8),(28,7),(28,8),(44,7),(46,7),(60,6),(60,7)}
REPAIR = {(25,7),(44,7),(46,7),(60,6),(60,7)}

def load(reference):
    p = Path(reference) / 'three5_55_54corrected.py'
    raw = p.read_bytes()
    # Git blob identity, independent of checkout path.
    blob = hashlib.sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest()
    assert blob == '5f4e97a68e06f683b33feb73aae828df721a7fcf', blob
    source = raw.decode()
    old = '\n return q\n\ndef solve_case'
    assert source.count(old) == 1
    patch = '''
 if level>=9:
  from parity122 import impose_parity
  records={v:[(i,a,Tag(i,a,v)) for i in S for a in W if len({i,a,v})==3] for v in W}
  blues={(i,a,v):q.conj(t,-redtags.get((i,a,v),Z)) for v in W for i,a,t in records[v]}
  for v in W:
   impose_parity(q,v,W,bool(hs[v]%2) if v in S else False,odd,G,Q,R,F,Pa,records,ordinary,outward,blues)
 return q

def solve_case'''
    sys.path.insert(0,str(p.parent.resolve()))
    import sparse18
    # A18's gate library predates XOR/equivalence.
    sparse18.CNF.xor = lambda q,a,b:q.disj(q.conj(a,-b),q.conj(-a,b))
    def eq(q,a,b):
        q.add(-a,b)
        q.add(a,-b)
    sparse18.CNF.eq=eq
    mod=types.ModuleType('three_repair_pinned')
    exec(compile(source.replace(old,patch),str(p),'exec'),mod.__dict__)
    return mod

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--reference',required=True)
    ap.add_argument('--case',choices=[f'{m}:{n}' for m,n in sorted(ALL)])
    ap.add_argument('--root',default='repair122-out')
    ap.add_argument('--checker',required=True)
    ap.add_argument('--cadical',default='cadical')
    ap.add_argument('--limit',type=int,default=1200)
    args=ap.parse_args()
    mod=load(args.reference)
    ledger=mod.allcases((5,))
    assert set(ledger)=={(5,m,n) for m,n in ALL},set(ledger)
    print('Exact canonical ledger coverage:',len(ledger),flush=True)
    pairs={tuple(map(int,args.case.split(':')))} if args.case else REPAIR
    records=[]
    for m,n in sorted(pairs):
        key=(5,m,n)
        result=mod.solve_case(key,ledger[key],args.root,args.cadical,
                              args.checker,args.limit,9,False)
        print(json.dumps(result,sort_keys=True),flush=True)
        records.append(result)
    root=Path(args.root);root.mkdir(exist_ok=True,parents=True)
    (root/'manifest.json').write_text(json.dumps(records,indent=2,sort_keys=True)+'\n')
    assert all(r['status']=='LEAN_UNSAT' for r in records),records

if __name__=='__main__':main()
