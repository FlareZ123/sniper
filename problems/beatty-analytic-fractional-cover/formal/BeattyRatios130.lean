import Std

namespace BeattyRatios130

-- A finite-grid form of the circular-gap argument. The real version uses
-- exactly the same addition/ordering argument on the m successive gaps.
theorem sum_scaled_lower (xs : List Nat) (m q : Nat)
    (h : ∀ x ∈ xs, q < m * x) : xs.length * (q+1) ≤ m * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : q+1 ≤ m*x := by
      have := h x (by simp)
      omega
    have ht := ih (fun y hy => h y (by simp [hy]))
    change (xs.length+1)*(q+1) ≤ m*(x+xs.sum)
    calc
      (xs.length+1)*(q+1) = xs.length*(q+1)+(q+1) := by rw [Nat.add_mul,Nat.one_mul]
      _ ≤ m*xs.sum+m*x := Nat.add_le_add ht hx
      _ = m*(x+xs.sum) := by rw [Nat.mul_add]; omega

theorem small_gap (xs : List Nat) (m q : Nat)
    (hm : xs.length = m) (hs : xs.sum = q) (hp : 0 < m) :
    ∃ x ∈ xs, m*x ≤ q := by
  by_cases hn : ∃ x ∈ xs, m*x ≤ q
  · exact hn
  · have hh : ∀ x ∈ xs, q < m*x := by
      intro x hx
      by_cases hq : m*x ≤ q
      · exact False.elim (hn ⟨x,hx,hq⟩)
      · omega
    have h := sum_scaled_lower xs m q hh
    rw [hm,hs,Nat.mul_add, Nat.mul_one] at h
    omega

-- Coefficient checks at the only nontrivial exceptional branch case, c=1/4.
theorem exceptional_ratio (W U V : Int)
    (hU : U = -1) (hV : V = -W) (hp : 4 * (U*V) = W) : W = 0 := by
  rw [hU,hV] at hp
  simp at hp
  omega

#print axioms sum_scaled_lower
#print axioms small_gap
#print axioms exceptional_ratio

end BeattyRatios130
