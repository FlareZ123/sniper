#!/usr/bin/env python3
"""Generate the Lean integer checks for every finite Bernstein control."""
import json,math
from pathlib import Path
import verify_tetrahedral_radial35 as v
import sympy as S
D=json.loads(Path(__file__).with_name('tetrahedral_radial35_supports.json').read_text())

def lean_int(x):
 return str(x) if x>=0 else f'({x})'
def vec(xs):return '['+','.join(lean_int(x) for x in xs)+']'
head='''import Std
/-! Agent35: kernel checks of positive orbit identities for the 32 Bernstein controls.
    Integer scaling removes all division from the verification. Each certificate
    has positive integer masses, a common positive denominator, and checks all
    17 normalized monomial coefficients, multiplied by 72. -/
namespace TetrahedralRadial35
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev Dir := Int × Int × Int × Int × Int
abbrev Exps := Nat × Nat × Nat × Nat × Nat
def reps : List Exps := REPS

def pw (a : Int) (n : Nat) : Int := match n with
  | 0 => 1
  | n+1 => a * pw a n

def row12 (r s : Int) (p q : Nat) : Int :=
  if q > 0 then pw r p * pw s q + pw s p * pw r q
  else if p > 0 then 3 * (pw r p + pw s p) else 12

def ang6 (x y z : Int) (a b c : Nat) : Int :=
  pw x a * pw y b * pw z c + pw x a * pw z b * pw y c +
  pw y a * pw x b * pw z c + pw y a * pw z b * pw x c +
  pw z a * pw x b * pw y c + pw z a * pw y b * pw x c

def coeff72 (d : Dir) (e : Exps) : Int :=
  row12 d.1 d.2.1 e.1 e.2.1 *
  ang6 d.2.2.1 d.2.2.2.1 d.2.2.2.2 e.2.2.1 e.2.2.2.1 e.2.2.2.2

def check (den : Int) (xs : List (Int × Dir)) (target : List Int) : Bool :=
  den > 0 && xs.all (fun x => x.1 > 0) &&
  target == reps.map (fun e => (xs.map (fun x => x.1 * coeff72 x.2 e)).sum)
'''
reps='['+','.join('('+','.join(map(str,p[:2]+q))+')' for p,q in v.E)+']'
out=[head.replace('REPS',reps)]
idx=0
for kind,l,r,certs in D:
 for j,(t,ds) in enumerate(zip(v.controls(kind,v.F(l),v.F(r)),certs)):
  C=S.Matrix.hstack(*(v.col(d) for d in ds));w,params=C.gauss_jordan_solve(t)
  den=math.lcm(*(int(x.q) for x in list(w)+list(t*72)))
  masses=[int(x*den) for x in w];tv=[int(x*72*den) for x in t]
  assert all(x>0 for x in masses)
  xs='['+','.join('('+str(x)+',('+','.join(lean_int(y) for y in d)+'))' for x,d in zip(masses,ds))+']'
  out.append(f'-- {kind} [{l},{r}], Bernstein control {j}.\ntheorem control_{idx} : check {den} {xs} {vec(tv)} = true := by decide +kernel\n')
  idx+=1
out.append('end TetrahedralRadial35\n#print axioms TetrahedralRadial35.control_0\n#print axioms TetrahedralRadial35.control_31\n')
Path(__file__).with_name('TetrahedralRadial35.lean').write_text('\n'.join(out))
