import Std
open Lean.Grind

namespace ConeFourAllRims78
variable {R : Type} [CommRing R]

-- Polynomial identities in the cubic quotient, no cancellation of 2.
theorem move (u v t : R) (hu : u^3=0) (_hv : v^3=0)
    (he : u^2+u*v+v^2=0) :
    (u^2-t^2)*(v+t)+(u+t)*(v^2-t^2) =
      -t*(u+t)*(v+t)-t^3 := by
  have h := congrArg (fun x : R => u*x) he
  grind

theorem collision (u v t : R) (hu : u^3=0) (_hv : v^3=0)
    (he : u^2+u*v+v^2=0) :
    (u^2-t^2)*(v^2-t^2) = u*v*t^2+t^4 := by
  have h := congrArg (fun x : R => u*v*x) he
  grind

-- Coefficientwise identities after multiplication by the exterior polynomial.
theorem move_coeff (u v c0 c1 c2 c3 : R)
    (h : u^2+u*v+v^2=0) (hm : u^2*v+u*v^2=0) :
    
    (u^2*v+u*v^2)*c1+(u^2+v^2)*c0 = -u*v*c0 ∧
    (u^2*v+u*v^2)*c2+(u^2+v^2)*c1-(u+v)*c0 =
        -(u*v*c1+(u+v)*c0) ∧
    -((u^2*v+u*v^2)*c3+(u^2+v^2)*c2-(u+v)*c1-2*c0) =
        c0+(u*v*c2+(u+v)*c1+c0) := by grind

theorem collision_coeff (u v c0 c1 c2 c3 : R)
    (h : u^2+u*v+v^2=0) (hm : u^2*v^2=0) :
    (u^2*v^2)*c1=0 ∧
    (u^2*v^2)*c2-(u^2+v^2)*c0=u*v*c0 ∧
    -(u^2*v^2*c3-(u^2+v^2)*c1)=(u+v)*c0-((u+v)*c0+u*v*c1) := by grind

-- In a two-token class f0 = C0+2g; the tree potential yields
-- all the normalized move and collision residuals without any division.
theorem move_pos (f0 P Q E g C0 b : R) (hf : f0=C0+2*g)
    (hm : 2*f0+P+Q=E+g) :
    b+2*C0+P+Q-E=b-3*g := by grind

theorem move_neg (f0 P Q E g C0 b : R) (hf : f0=C0+2*g)
    (hm : -2*f0+P+Q+2*g=E+g) :
    -b-2*C0+P+Q-E=-(b-3*g) := by grind

theorem move_opp (P Q E g : R) (hm : P+Q+g=E+g) :
    P+Q-E=0 := by grind

theorem coll_pos (f0 P C C0 g : R) (hf : f0=C0+2*g)
    (hc : f0+P=C+2*g) : C0+P-C=0 := by grind

theorem coll_neg (f0 P C C0 g b : R) (hf : f0=C0+2*g)
    (hc : -f0+P+g=C+2*g) : -b-C0+P-C=-(b-3*g) := by grind

-- For a collision-free odd class, every non-tree residual agrees with
-- the first odd relation up to sign, when the move defect is constant.
theorem odd_pos (f0 P Q E j : R) (hm : 2*f0+P+Q=E+j) :
    P+Q-E=j-2*f0 := by grind

theorem odd_neg (f0 P Q E j : R) (hm : -2*f0+P+Q+2*j=E+j) :
    P+Q-E=-(j-2*f0) := by grind

theorem odd_split (e L : R) : 2*e+4*L=2*(e+2*L) := by grind

-- Odd closed walks make a constant-sum function constant on its component.
-- No division by 2 is involved, including in the case of 2-torsion.
inductive AltWalk (adj : Nat → Nat → Prop) : Nat → Nat → Bool → Prop
  | nil (u) : AltWalk adj u u false
  | step {u v w p} : AltWalk adj u v p → adj v w → AltWalk adj u w (!p)

theorem walk_sum {adj : Nat → Nat → Prop} (f : Nat → R) (c : R)
    (h : ∀ u v, adj u v → f u+f v=c) {u v p} (w : AltWalk adj u v p) :
    f v = if p then c-f u else f u := by
  induction w with
  | nil => simp
  | @step v w p path edge ih =>
    have he := h v w edge
    cases p <;> simp only [Bool.not_false, Bool.not_true, Bool.false_eq_true, ite_false, ite_true] at ih ⊢ <;> grind

theorem odd_constant {adj : Nat → Nat → Prop} (f : Nat → R) (c : R)
    (h : ∀ u v, adj u v → f u+f v=c) {u v}
    (loop : AltWalk adj u u true) {p} (path : AltWalk adj u v p) :
    f v=f u ∧ 2*f u=c := by
  have hl := walk_sum f c h loop
  have hp := walk_sum f c h path
  simp only [ite_true] at hl
  cases p <;> simp only [Bool.false_eq_true, ite_false, ite_true] at hp <;> grind

end ConeFourAllRims78

#print axioms ConeFourAllRims78.move
#print axioms ConeFourAllRims78.collision
#print axioms ConeFourAllRims78.move_coeff
#print axioms ConeFourAllRims78.collision_coeff
#print axioms ConeFourAllRims78.move_pos
#print axioms ConeFourAllRims78.move_neg
#print axioms ConeFourAllRims78.move_opp
#print axioms ConeFourAllRims78.coll_pos
#print axioms ConeFourAllRims78.coll_neg
#print axioms ConeFourAllRims78.odd_pos
#print axioms ConeFourAllRims78.odd_neg
#print axioms ConeFourAllRims78.odd_split
#print axioms ConeFourAllRims78.walk_sum
#print axioms ConeFourAllRims78.odd_constant
