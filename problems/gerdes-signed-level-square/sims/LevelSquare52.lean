import Std
open Lean.Grind Std
namespace LevelSquare52

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

def height (x y : R) : R := x * (1 - x*x - y*y)

def normSq (x y : R) : R := x*x + y*y

-- The square is parameterized by orthogonal half-side vectors (p,q), (-q,p).
def diskSquare (x y p q : R) : Prop :=
  normSq (x+p-q) (y+q+p) ≤ 1 ∧
  normSq (x+p+q) (y+q-p) ≤ 1 ∧
  normSq (x-p-q) (y-q+p) ≤ 1 ∧
  normSq (x-p+q) (y-q-p) ≤ 1

def levelSquare (x y p q : R) : Prop :=
  height (x+p-q) (y+q+p) = height (x+p+q) (y+q-p) ∧
  height (x+p-q) (y+q+p) = height (x-p-q) (y-q+p) ∧
  height (x+p-q) (y+q+p) = height (x-p+q) (y-q-p)

-- Independent of any analysis or floating-point approximations.
theorem level_coefficients (x y p q : R) (h : levelSquare x y p q) :
  p * (1-3*x*x-y*y-2*(p*p+q*q)) - 2*x*y*q = 0 ∧
  -q * (1-3*x*x-y*y-2*(p*p+q*q)) - 2*x*y*p = 0 ∧
  2*x*p*q + y*(q*q-p*p) = 0 := by
  rcases h with ⟨h1,h2,h3⟩
  unfold height at h1 h2 h3
  constructor
  · grind
  constructor <;> grind

theorem center_conditions (x y p q : R) (ht : 0 < p*p+q*q)
    (h : levelSquare x y p q) :
  1-3*x*x-y*y-2*(p*p+q*q) = 0 ∧ x*y = 0 ∧
  2*x*p*q + y*(q*q-p*p) = 0 := by
  obtain ⟨h1,h2,h3⟩ := level_coefficients x y p q h
  have ht0 : p*p+q*q ≠ 0 := by grind
  constructor
  · grind
  constructor
  · grind
  · exact h3

theorem center_nonzero (x y p q : R) (ht : 0 < p*p+q*q) (hfit : 2*(p*p+q*q) < 1)
    (hd : diskSquare x y p q) (hl : levelSquare x y p q) : x ≠ 0 := by
  obtain ⟨hc,_,_⟩ := center_conditions x y p q ht hl
  obtain ⟨h1,h2,h3,h4⟩ := hd
  unfold normSq at h1 h2 h3 h4
  intro hx
  subst x
  have hy : y ≠ 0 := by
    intro hy
    have he : 2*(p*p+q*q) = 1 := by grind
    grind
  have hpy : p*y = 0 := by grind
  have hqy : q*y = 0 := by grind
  have hp : p = 0 := by grind
  have hq : q = 0 := by grind
  grind

theorem axis_bound (x t : R) (hx : x ≠ 0)
    (hp : (x+t)*(x+t)+t*t ≤ 1) (hm : (x-t)*(x-t)+t*t ≤ 1)
    (hc : 3*x*x+2*t*t=1) : 5*t*t ≤ 1 := by
  have ha : 0 ≤ x*(x-t) := by grind
  have hb : 0 ≤ x*(x+t) := by grind
  have hsq : 0 ≤ (x-t)*(x+t) := by
    rcases OrderedRing.mul_nonneg_iff.mp ha with ⟨hxa,hta⟩ | ⟨hxa,hta⟩ <;>
      rcases OrderedRing.mul_nonneg_iff.mp hb with ⟨hxb,htb⟩ | ⟨hxb,htb⟩
    · exact OrderedRing.mul_nonneg hta htb
    · grind
    · grind
    · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos hta htb
  have ht : t*t ≤ x*x := by grind
  grind

theorem no_large_level_square (x y p q : R)
    (hlarge : 1 < 5*(p*p+q*q)) (hfit : 2*(p*p+q*q) < 1)
    (hd : diskSquare x y p q) (hl : levelSquare x y p q) : False := by
  have ht : 0 < p*p+q*q := by grind
  have hx := center_nonzero x y p q ht hfit hd hl
  obtain ⟨hc,hy0,hprod⟩ := center_conditions x y p q ht hl
  have hy : y = 0 := by grind
  subst y
  have hpq : p*q = 0 := by grind
  obtain ⟨h1,h2,h3,h4⟩ := hd
  unfold normSq at h1 h2 h3 h4
  have hor : p = 0 ∨ q = 0 := by grind
  rcases hor with hp | hq
  · subst p
    have hb := axis_bound x q hx (by grind) (by grind) (by grind)
    have he : 1 < 5*q*q := by grind
    grind
  · subst q
    have hb := axis_bound x p hx (by grind) (by grind) (by grind)
    have he : 1 < 5*p*p := by grind
    grind

theorem axis_converse (x t : R) (hc : 3*x*x+2*t*t=1) (ht : t*t ≤ x*x) :
    diskSquare x 0 t 0 ∧ levelSquare x 0 t 0 := by
  have hs : 0 ≤ (x-t)*(x-t) := by
    simpa [Semiring.pow_two] using (OrderedRing.sq_nonneg (a := x-t))
  have hs' : 0 ≤ (x+t)*(x+t) := by
    simpa [Semiring.pow_two] using (OrderedRing.sq_nonneg (a := x+t))
  constructor
  · unfold diskSquare normSq
    constructor
    · grind
    constructor
    · grind
    constructor <;> grind
  · unfold levelSquare height
    constructor
    · grind
    constructor <;> grind

theorem boundary_zero (x y : R) (h : normSq x y = 1) : height x y = 0 := by
  unfold normSq at h
  unfold height
  grind

theorem unit_side_no_level_square (x y p q : R) (hside : 4*(p*p+q*q)=1)
    (hd : diskSquare x y p q) (hl : levelSquare x y p q) : False :=
  no_large_level_square x y p q (by grind) (by grind) hd hl

#print axioms axis_converse
#print axioms boundary_zero
#print axioms unit_side_no_level_square
#print axioms no_large_level_square
#print axioms axis_bound
#print axioms center_nonzero
#print axioms level_coefficients
#print axioms center_conditions
end LevelSquare52
