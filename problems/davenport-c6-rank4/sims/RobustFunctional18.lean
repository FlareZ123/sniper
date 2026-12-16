import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RobustFunctional18
variable {R : Type} [CommRing R]

-- Common-third transport, before passing to cubic contractions.
theorem commonThird (J t u v : R) :
  (J*(u+v))*(t+v)=(J*(t+v))*(u+v) := by grind

-- Compare the pure-cube coefficients after the x-coordinate changes by l*y.
theorem cubeExpansion (x y l b : R) :
  b*(x+l*y)^3=b*x^3+3*b*l*x^2*y+3*b*l^2*x*y^2+b*l^3*y^3 := by grind

-- The quadratic coefficient in the centered near-socle formula is -10A,
-- and the contribution from a list of r x-nonzero factors is 2Ar.
theorem momentRearrange (A r : R) (h : 2*A*r= -10*A) :
  2*A*(r+5)=0 := by grind

theorem positions (m r : Nat) (h : m=r+2) :
  2*m+6=2*(r+5) := by omega

theorem allowedCount (p r : Nat) (hp : 5<=p) (hl : p<=r+3)
    (hu : r+9<=4*p) (hm : (r+5)%p=0) :
    r+5=2*p ∨ r+5=3*p := by
  have hdiv := Nat.mod_add_div (r+5) p
  rw [hm, Nat.zero_add] at hdiv
  have hd : (r+5)/p<=3 := by
    apply Nat.le_of_lt_succ
    exact (Nat.div_lt_iff_lt_mul (by omega : 0<p)).2 (by omega)
  have he : 2<=(r+5)/p := by
    by_cases h : 2<=(r+5)/p
    · exact h
    have hsmall := Nat.le_one_iff_eq_zero_or_eq_one.mp (Nat.le_of_lt_succ (Nat.lt_of_not_ge h))
    rcases hsmall with hz|ho
    · rw [hz, Nat.mul_zero] at hdiv; omega
    · rw [ho, Nat.mul_one] at hdiv; omega
  have hcases : (r+5)/p=2 ∨ (r+5)/p=3 := by
    generalize (r+5)/p = d at hd he ⊢
    omega
  rcases hcases with h|h <;> rw [h, Nat.mul_comm] at hdiv <;> omega

-- Binary column word weights and a good cross triple in every six-word complement.
def dot (a b : Nat) : Nat := ((List.range 4).filter (fun i => a.testBit i && b.testBit i)).length % 2

def types : List Nat := (List.range 12).map (·+4)

def supp (a : Nat) : List Nat := types.filter (fun b => dot a b=1)

def goodCrossInComplement (a : Nat) : Bool :=
  (List.range 4).any fun i => (List.range 4).any fun j =>
    dot a (4+i)==0 && dot a (8+j)==0 && dot a (Nat.xor (4+i) (8+j))==0

theorem sixWordGeometry : (List.range 16).all (fun a =>
    if (supp a).length==6 then
      ((supp a).filter (fun b => b/4=1)).length==2 &&
      ((supp a).filter (fun b => b/4=2)).length==2 &&
      ((supp a).filter (fun b => b/4=3)).length==2 && goodCrossInComplement a
    else true)=true := by decide

-- The three prior normalizations all have zero projections in the marked row.
theorem priorPatterns :
  ([[1,0,0,1,5,6,6,5,21,5,20,21],
    [1,0,0,1,5,6,6,5,6,5,5,21],
    [1,0,0,1,5,6,21,5,6,5,20,21]] : List (List Nat)).all
      (fun a => ((a.drop 1).take 3).contains 0)=true := by decide

#print axioms commonThird
#print axioms cubeExpansion
#print axioms momentRearrange
#print axioms positions
#print axioms allowedCount
#print axioms sixWordGeometry
#print axioms priorPatterns
end RobustFunctional18
