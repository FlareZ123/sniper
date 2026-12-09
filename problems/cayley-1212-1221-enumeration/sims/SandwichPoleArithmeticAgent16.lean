import Std

/- Arithmetic portion only; interval-cover and witness geometry is in the manuscript. -/
namespace SandwichPoleArithmetic

theorem sum_le_three (xs : List Int) (h : ∀ x ∈ xs, x ≤ 3) :
    xs.sum ≤ 3 * (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ 3 := h a (by simp)
    have ht : ∀ x ∈ xs, x ≤ 3 := by
      intro x hx
      exact h x (by simp [hx])
    have hs := ih ht
    simp only [List.sum_cons, List.length_cons]
    omega

theorem cover_bound (a b c last F C : Int) (xs : List Int)
    (ha : a ≤ 1) (hb : b ≤ 2) (hc : c ≤ 3)
    (deficit : a < 1 ∨ b < 2 ∨ c < 3)
    (hx : ∀ x ∈ xs, x ≤ 3) (hlast : last ≤ F)
    (tel : C = a + b + c + xs.sum + last - F) :
    C ≤ 3 * ((xs.length : Int) + 4) - 7 := by
  have hs := sum_le_three xs hx
  rcases deficit with h | h | h <;> omega

theorem weighted_bound (k m C F M g q : Int)
    (hm : 2 ≤ m) (hC : C ≤ q) (hF : 1 ≤ F)
    (hM : M ≤ (m - 2) * C + k - F)
    (hg : g ≤ 2 * k - 1 + M) :
    g ≤ 3 * k - 2 + (m - 2) * q := by
  have hp : (m - 2) * C ≤ (m - 2) * q :=
    Int.mul_le_mul_of_nonneg_left hC (by omega)
  omega

theorem primitive_bound (k m C F M e len q : Int)
    (hm : 2 ≤ m) (hC : C ≤ q) (hF : 1 ≤ F)
    (hM : M ≤ (m - 1) * C - e)
    (hCE : C - e ≤ k - F)
    (hl : len ≤ 2 * k - 1 + 2 * M + e) :
    len ≤ 3 * k - 2 + (2 * m - 3) * q := by
  have hIdent : (2 * m - 3) * C = 2 * ((m - 1) * C) - C := by
    simp only [Int.sub_mul, Int.mul_assoc, Int.mul_sub, Int.one_mul]
    omega
  have hp : (2 * m - 3) * C ≤ (2 * m - 3) * q :=
    Int.mul_le_mul_of_nonneg_left hC (by omega)
  omega

#print axioms primitive_bound
#print axioms cover_bound
#print axioms weighted_bound
end SandwichPoleArithmetic
