#!/usr/bin/env python3
"""Generate a pure-kernel Lean certificate file from independently verified tokens.
The Lean checker accepts plain upper-bound/monotonicity/branch certificates;
use certgen107 with matching disabled (last argument 0).
"""
import argparse,json
from pathlib import Path
DATA={13:(4440,9,0,[2,3,6,7]),14:(8168,11,1,[2,3,6,7,11]),15:(18210,11,1,[2,3,6,7,11]),16:(36300,11,1,[2,3,6,7,11])}
def iid(n,i,l):return (l-2)*(n-1)-(l-2)*(l-3)//2+i
a=argparse.ArgumentParser();a.add_argument('n',type=int);a.add_argument('certs');a.add_argument('output');args=a.parse_args();n=args.n
h,rw,sw,L=DATA[n];cs=json.loads(Path(args.certs).read_text());s=['import HeightCore107','open Height107','set_option maxHeartbeats 0','set_option maxRecDepth 200000','set_option Elab.async false']
for r in range(n+1):
 for sg in range(2):
  name=f'check_{n}_{r}_{sg}';xs=cs.get(f'{n},{r},{sg}',[0]);assert 1000 not in xs
  s.append(f'def cert_{n}_{r}_{sg} : List Nat := {xs}')
  s.append(f'theorem {name} : check {n} {r} {str(bool(sg)).lower()} {h} cert_{n}_{r}_{sg} = true := by decide +kernel')
  s.append(f'theorem bound_{n}_{r}_{sg} (a : Nat) : ev a (coeffPoly {n} {r} {str(bool(sg)).lower()}) ≤ {h} := check_sound _ _ _ _ _ {name} _')
s.append(f'theorem all_bound_{n} (r : Nat) (negative : Bool) (hr : r ≤ {n}) (a : Nat) : ev a (coeffPoly {n} r negative) ≤ {h} := by')
s.append('  have hc : '+' ∨ '.join(f'r = {k}' for k in range(n+1))+' := by omega')
s.append('  rcases hc with '+' | '.join(['rfl']*(n+1)))
for r in range(n+1):
 s.append(f'  · cases negative\n    · exact bound_{n}_{r}_0 a\n    · exact bound_{n}_{r}_1 a')
s.append(f'theorem direct_bound_{n} (a r : Nat) (hr : r ≤ {n}) : -{h} ≤ directCoeff {n} a {n} 0 {n} r ∧ directCoeff {n} a {n} 0 {n} r ≤ {h} := by')
s.append(f'  have hp := all_bound_{n} r false hr a\n  have hm := all_bound_{n} r true hr a\n  rw [ev_coeffPoly] at hp hm\n  simp at hp hm\n  omega')
mask=sum(1<<iid(n,i,l) for l in L for i in range(n-l+1));sg='true' if sw else 'false'
s.append(f'theorem witness_{n} : directCoeff {n} {mask} {n} 0 {n} {rw} = {(-1)**sw*h} := by decide +kernel')
s.append(f'#print axioms direct_bound_{n}\n#print axioms witness_{n}')
Path(args.output).write_text('\n'.join(s)+'\n')
