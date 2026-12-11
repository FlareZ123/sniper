import Std

/-! Finite state transitions and fiber arithmetic for the 10g-cell
    skew-period tiling of a three-point arithmetic core and parallel pair. -/
namespace ArithmeticTriplePair84

def bit (b : Bool) : Fin 5 := if b then 3 else 0
def inc (b : Bool) : Fin 5 := if b then 4 else 1
-- b=true represents state 3, false state 0.
def x (p : Fin 5) (d : Bool) : Fin 5 := p + inc d
def z (p : Fin 5) (d : Bool) : Fin 5 := p + bit d
def zNext (p : Fin 5) (d e : Bool) : Fin 5 := x p d + bit e
-- Even-row orientation is positive iff the next state is 3.
def pEven (p : Fin 5) (d e : Bool) : Fin 5 := x p d - (if e then 0 else 4)
-- Odd-row orientation is positive iff the current state is 0.
def pOdd (p : Fin 5) (d : Bool) : Fin 5 := z p d + (if d then 3 else 2)

def samePair (a b c d : Fin 5) : Prop := (a=c ∧ b=d) ∨ (a=d ∧ b=c)

theorem even_complement : ∀ (p : Fin 5) (d e : Bool),
    samePair (z p d) (zNext p d e) (pEven p d e+3) (pEven p d e+4) := by unfold samePair; decide

theorem odd_complement : ∀ (p : Fin 5) (d : Bool),
    samePair p (x p d) (pOdd p d+3) (pOdd p d+4) := by unfold samePair; decide

-- The three consecutive core residues and the complementary pair partition F5.
theorem fiber_exact : ∀ (p q : Fin 5),
    ((q=p ∨ q=p+1 ∨ q=p+2) ↔ ¬ (q=p+3 ∨ q=p+4)) := by decide

-- Four candidate counts 0,1,2,3 and 4 suffice for any winding class.
theorem winding_five : ∀ (a b : Fin 5), ∃ m : Fin 5, a - 2*m = b := by decide

theorem winding_int (a b : Int) (ha : 4 ≤ a) : ∃ m : Int, 0 ≤ m ∧ m ≤ a ∧ (a-2*m+b)%5=0 := by
  let m := (3*(a+b))%5
  refine ⟨m,?_,?_,?_⟩ <;> dsimp [m] <;> omega

-- Integer coordinate reduction at the skew-period seam; alpha is the fiber step.
theorem negative_even_seam (t b alpha : Int) :
    (t+2*alpha-b+(b+2*alpha) = t+4*alpha) ∧
    (t+2*alpha+(b+2*alpha) = t+b+4*alpha) := by omega

theorem positive_odd_seam (t b alpha : Int) :
    (t-(b+2*alpha) = t-b-2*alpha) ∧
    (t+b-(b+2*alpha) = t-2*alpha) := by omega

#print axioms even_complement
#print axioms odd_complement
#print axioms fiber_exact
#print axioms winding_five
#print axioms winding_int
#print axioms negative_even_seam
#print axioms positive_odd_seam
end ArithmeticTriplePair84
