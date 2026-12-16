import Std

namespace CompositeMass25

-- Scalar certificate for summing affine support-line inequalities.
-- The group-theoretic Kneser and stabilizer inputs are analytic.
theorem affine_sum (n d beta : Int) (xs : List (Int × Int))
    (h : ∀ x ∈ xs, d * x.2 >= n * x.1 + beta) :
    d * (xs.map Prod.snd).sum >= n * (xs.map Prod.fst).sum + beta * (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ y ∈ xs, d * y.2 >= n * y.1 + beta := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih hxs
    simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ,
      Int.mul_add, Int.mul_one] at *
    omega

theorem affine_sum_bonus (n d beta gamma : Int) (xs : List (Int × Int))
    (h : ∀ x ∈ xs, d * x.2 >= n * x.1 + beta)
    (hex : ∃ x ∈ xs, d * x.2 >= n * x.1 + beta + gamma) :
    d * (xs.map Prod.snd).sum >= n * (xs.map Prod.fst).sum + beta * (xs.length : Int) + gamma := by
  induction xs with
  | nil => simp at hex
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ y ∈ xs, d * y.2 >= n * y.1 + beta := by
      intro y hy
      exact h y (by simp [hy])
    obtain ⟨y, hy, hbonus⟩ := hex
    simp only [List.mem_cons] at hy
    rcases hy with heq | hy
    · subst y
      have hi := affine_sum n d beta xs hxs
      simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ,
        Int.mul_add, Int.mul_one] at *
      omega
    · have hi := ih hxs ⟨y, hy, hbonus⟩
      simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ,
        Int.mul_add, Int.mul_one] at *
      omega

theorem lower_profile (n beta B z actualB actualZ : Int)
    (hn : 0 <= n) (hb : 0 <= beta) (hB : B <= actualB) (hz : z <= actualZ) :
    n * B + beta * z <= n * actualB + beta * actualZ := by
  have h1 := Int.mul_le_mul_of_nonneg_left hB hn
  have h2 := Int.mul_le_mul_of_nonneg_left hz hb
  omega

theorem slope_end (h a ga : Int) (ha : a <= ga) (hg : ga <= h) :
    0 <= h-ga ∧ h-ga <= h-a := by omega

theorem support_intercept (n d b g : Int) (hn : 0 <= n) (hd : n <= d)
    (hb : 0 <= b) (hg : b <= g) : 0 <= d*g - n*b := by
  have h1 := Int.mul_le_mul_of_nonneg_left hg (by omega : 0 <= d)
  have h2 := Int.mul_le_mul_of_nonneg_right hd hb
  omega

theorem witness_coupling (f0 C copies f X K : Int)
    (hC : C <= X) (h0 : f0 <= X) (hK : copies*C <= K)
    (hX : X <= K) (hf : f = max (max f0 C) (copies*C)) :
    max f0 C <= X ∧ f <= K := by
  omega

#print axioms affine_sum
#print axioms affine_sum_bonus
#print axioms lower_profile
#print axioms slope_end
#print axioms support_intercept
#print axioms witness_coupling
end CompositeMass25
