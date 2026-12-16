import Std
open Lean.Grind Std
namespace ShufflePositiveAgent48

section Quadratic
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
set_option maxHeartbeats 600000

-- Algebraic Cauchy-Schwarz: positivity of every real linear combination
-- implies nonnegative 2-by-2 Gram determinant, with no measure hypothesis.
theorem quadratic_cauchy_schwarz (a b c : R)
    (ha : 0 ≤ a) (hc : 0 ≤ c)
    (h : ∀ t : R, 0 ≤ a + 2*b*t + c*t*t) : b*b ≤ a*c := by
  by_cases hz : c = 0
  · subst c
    by_cases hb : b = 0
    · grind
    · have hbinv := Field.mul_inv_cancel hb
      have hh := h (-(a+1)*b⁻¹)
      have he : 2*b*(-(a+1)*b⁻¹) = (-2*(a+1))*(b*b⁻¹) := by grind
      rw [he,hbinv] at hh
      grind
  · have hcinv := Field.mul_inv_cancel hz
    have hh := h (-b*c⁻¹)
    have hp := OrderedRing.mul_nonneg hc hh
    have ht : c * (-b*c⁻¹) = -b*(c*c⁻¹) := by grind
    have he (t : R) : c*(a + 2*b*t + c*t*t) = c*a + 2*b*(c*t) + (c*t)*(c*t) := by grind
    rw [he,ht,hcinv] at hp
    grind

end Quadratic

section Coproduct
variable {R : Type} [Ring R]
-- Primitive squares produce exactly the two commuting cross terms.
theorem primitive_square_expand (l r : R) (h : l*r = r*l) :
    (l+r)*(l+r) = l*l + r*r + l*r + l*r := by
  rw [Semiring.right_distrib, Semiring.left_distrib, Semiring.left_distrib, ← h]
  grind [Semiring.add_assoc, Semiring.add_comm]
end Coproduct

-- Repeated shuffles are counted with multiplicity, not deduplicated.
def shuffles {α : Type} : List α → List α → List (List α)
  | [], ys => [ys]
  | xs, [] => [xs]
  | x :: xs, y :: ys =>
    (shuffles xs (y :: ys)).map (x :: ·) ++
      (shuffles (x :: xs) ys).map (y :: ·)
termination_by xs ys => xs.length + ys.length

theorem shuffle_length {α : Type} (xs ys : List α) (w : List α)
    (h : w ∈ shuffles xs ys) : w.length = xs.length + ys.length := by
  induction xs, ys using shuffles.induct generalizing w with
  | case1 ys => simpa [shuffles] using congrArg List.length (by simpa [shuffles] using h : w = ys)
  | case2 xs hn =>
    cases xs with
    | nil => contradiction
    | cons x xs => simp [shuffles] at h; simp [h]
  | case3 x xs y ys ih1 ih2 =>
    simp [shuffles] at h
    rcases h with ⟨z,hz,rfl⟩ | ⟨z,hz,rfl⟩
    · have hh := ih1 z hz
      simp at *
      omega
    · have hh := ih2 z hz
      simp at *
      omega

-- Every interleaving is encoded by a binary choice sequence; the coarse
-- power bound suffices for convergence on the shuffle exponential class.
theorem shuffle_count_bound {α : Type} (xs ys : List α) :
    (shuffles xs ys).length ≤ 2^(xs.length + ys.length) := by
  induction xs, ys using shuffles.induct with
  | case1 ys => simp [shuffles]; exact Nat.one_le_pow _ _ (by decide)
  | case2 x xs => simp [shuffles]; exact Nat.one_le_pow _ _ (by decide)
  | case3 x xs y ys ih1 ih2 =>
    simp only [shuffles, List.length_append, List.length_map, List.length_cons] at *
    have e1 : xs.length + (ys.length + 1) = xs.length + ys.length + 1 := by omega
    have e2 : xs.length + 1 + ys.length = xs.length + ys.length + 1 := by omega
    have e3 : xs.length + 1 + (ys.length + 1) = xs.length + ys.length + 1 + 1 := by omega
    rw [e1] at ih1
    rw [e2] at ih2
    rw [e3, Nat.pow_succ]
    omega

-- Exact low-degree negative witness: A=-(xy-yx)^2. In degree four,
-- exp(A) equals A, since all nonconstant terms of A have length four.
def negativeCommutator4 (w : List Bool) : Int :=
  if w = [false,true,false,true] ∨ w = [true,false,true,false] then -1
  else if w = [false,true,true,false] ∨ w = [true,false,false,true] then 1
  else 0

def expectedShuffle (f : List Bool → Int) (xs ys : List Bool) : Int :=
  ((shuffles xs ys).map f).sum

theorem negative_commutator_witness :
    expectedShuffle negativeCommutator4 [false,true] [false,true] = -2 := by simp [expectedShuffle, shuffles, negativeCommutator4]

#print axioms quadratic_cauchy_schwarz
#print axioms primitive_square_expand
#print axioms shuffle_length
#print axioms shuffle_count_bound
#print axioms negative_commutator_witness
end ShufflePositiveAgent48
