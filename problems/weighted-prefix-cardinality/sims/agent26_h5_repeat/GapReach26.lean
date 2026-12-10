
import Std
set_option autoImplicit false
set_option linter.unusedVariables false

namespace GapReach26

/-- Finite integer linear form, with no overflow assumptions. -/
def dot : List (Int × Int) → Int
  | [] => 0
  | (a,x)::xs => a*x + dot xs

theorem weightedRow (a b k : Int) (h : a ≤ b) (hk : 0 ≤ k) :
    k*a ≤ k*b := Int.mul_le_mul_of_nonneg_left h hk

theorem boxTerm (r l h x : Int) (hl : l ≤ x) (hh : x ≤ h) :
    r*x ≤ max (r*l) (r*h) := by
  by_cases hr : 0 ≤ r
  · have h1 := Int.mul_le_mul_of_nonneg_left hh hr
    omega
  · have hn : r ≤ 0 := by omega
    have h1 := Int.mul_le_mul_of_nonpos_left hn hl
    omega

def boxTerms : List (Int × Int × Int × Int) → Int
  | [] => 0
  | (r,l,h,x)::xs => r*x + boxTerms xs
def boxMax : List (Int × Int × Int × Int) → Int
  | [] => 0
  | (r,l,h,_)::xs => max (r*l) (r*h) + boxMax xs

theorem boxBound (xs : List (Int × Int × Int × Int))
    (ok : ∀ t ∈ xs, t.2.1 ≤ t.2.2.2 ∧ t.2.2.2 ≤ t.2.2.1) :
    boxTerms xs ≤ boxMax xs := by
  induction xs with
  | nil => simp [boxTerms, boxMax]
  | cons t ts ih =>
    obtain ⟨r,l,h,x⟩ := t
    have H := ok (r,l,h,x) (by simp)
    have H1 := boxTerm r l h x H.1 H.2
    have H2 := ih (fun t ht => ok t (by simp [ht]))
    simp only [boxTerms,boxMax]
    omega

/-- If the sum of multiplied capacity rows is bounded, any reduced
cost upper bound below the target excludes the selection. -/
theorem dualExclude (score capacity contribution reduced upper target : Int)
    (id : score = contribution + reduced)
    (hc : contribution ≤ capacity)
    (hr : reduced ≤ upper)
    (hu : capacity + upper < target) : score < target := by omega

theorem positiveFix (r best others target x : Int)
    (hr : 0 < r) (hx : x = 0 ∨ x = 1)
    (hscore : target ≤ others + r*x)
    (hother : others ≤ best-r)
    (hgap : best-target < r) : x = 1 := by
  rcases hx with h|h
  · simp [h] at hscore
    omega
  · exact h

theorem negativeFix (r best others target x : Int)
    (hr : r < 0) (hx : x = 0 ∨ x = 1)
    (hscore : target ≤ others + r*x)
    (hother : others ≤ best)
    (hgap : best-target < -r) : x = 0 := by
  rcases hx with h|h
  · exact h
  · simp [h] at hscore
    omega

/-- Signed grouped path inequalities for a clique containing at most
one selected member. g is its Boolean count. -/
theorem groupedReach (g z : Int) (hg : g = 0 ∨ g = 1)
    (hz : 0 ≤ z) (h : g = 1 → z = 1) : g ≤ z := by
  rcases hg with h0|h1
  · omega
  · have := h h1
    omega

theorem groupedKill (g z : Int) (hg : g = 0 ∨ g = 1)
    (hz : z ≤ 1) (h : g = 1 → z = 0) : g+z ≤ 1 := by
  rcases hg with h0|h1
  · omega
  · have := h h1
    omega

theorem groupedTransition (g s t : Int) (hg : g = 0 ∨ g = 1)
    (hs : s ≤ 1) (ht : 0 ≤ t) (h : g=1 → s≤t) : g+s-t≤1 := by
  rcases hg with h0|h1
  · omega
  · have := h h1
    omega

/-- Exact floor coarsening: multiplying each selected exact row
coefficient by a common denominator and rounding down is safe. -/
theorem floorRow (a b q : Nat) (hq : 0 < q)
    (h : a*q ≤ b) : a ≤ b/q := by
  exact (Nat.le_div_iff_mul_le hq).2 h

end GapReach26
#print axioms GapReach26.weightedRow
#print axioms GapReach26.boxBound
#print axioms GapReach26.dualExclude
#print axioms GapReach26.positiveFix
#print axioms GapReach26.negativeFix
#print axioms GapReach26.groupedReach
#print axioms GapReach26.groupedKill
#print axioms GapReach26.groupedTransition
#print axioms GapReach26.floorRow
