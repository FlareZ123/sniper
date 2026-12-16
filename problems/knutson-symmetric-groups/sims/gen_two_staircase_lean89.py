import staircase as s
from math import lcm, gcd
import sympy as sp
lines=['import Std','namespace TwoStaircase89','', 'def horner (x : Nat) : List Nat → Nat', '  | [] => 0', '  | a :: as => a + x * horner x as','', 'theorem horner_pos (x a : Nat) (as : List Nat) (h : 0 < a) :','    0 < horner x (a :: as) := by','  simp only [horner]','  omega','', 'def checked (xs : List Int) : Bool :=', '  match xs with','  | [] => false','  | a :: as => decide (0 < a) && as.all (fun c => decide (0 ≤ c))','', 'theorem checked_pos (xs : List Int) (h : checked xs = true) :', '    ∀ x : Nat, 0 < horner x (xs.map Int.toNat) := by','  cases xs with','  | nil => simp [checked] at h','  | cons a as =>','    simp [checked] at h','    intro x','    simp only [List.map_cons]','    apply horner_pos','    omega','', 'def certificates : List (List Int) := [']
cs=[]
for a,b,t in [(5,1,6),(5,2,7),(6,1,7),(6,2,9)]:
 k=sum(s.stair(a))+sum(s.stair(b))
 for r in range(2,k+1,2):
  n,d=s.expr(a,b,r)
  for p in (n,d):
   q=sp.Poly(p.as_expr().subs(s.z,s.z+2*t+1),s.z);co=list(reversed(q.all_coeffs()));scale=lcm(*[int(c.q) for c in co]);v=[int(c*scale) for c in co];sign=1 if v[0]>0 else -1;v=[sign*c for c in v]; g=gcd(*v);v=[c//g for c in v];assert v[0]>0 and min(v)>=0;cs.append(v)
lines += ['  ['+', '.join(map(str,v))+']'+(',' if i<len(cs)-1 else '') for i,v in enumerate(cs)]
lines+= [']','', 'theorem all_certificates : certificates.all checked = true := by decide', '', 'theorem all_positive (xs : List Int) (h : xs ∈ certificates) (x : Nat) :', '    0 < horner x (xs.map Int.toNat) := by', '  have hc : checked xs = true := (List.all_eq_true.mp all_certificates) xs h', '  exact checked_pos xs hc x', '', 'end TwoStaircase89', '#print axioms TwoStaircase89.horner_pos', '#print axioms TwoStaircase89.checked_pos', '#print axioms TwoStaircase89.all_certificates', '#print axioms TwoStaircase89.all_positive']
open('TwoStaircase89.lean','w').write('\n'.join(lines)+'\n')
