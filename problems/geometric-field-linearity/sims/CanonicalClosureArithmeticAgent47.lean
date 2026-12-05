import Std

/-! Arithmetic core of the all-q minimum-point closure theorem.
    Geometry/cardinality hypotheses are explicit; this is not a formalization
    of the De Beule--Van de Voorde bound or of finite-field vector spaces. -/
namespace CanonicalClosure

/-- The extension count is `boost + new = rankPower`. A genuinely new point
forces `old + new >= rankPower+1` by the weight-one size bound. -/
theorem extension_gap (rankPower old boost new : Nat)
    (hcount : boost + new = rankPower)
    (hnew : new = 0 ∨ rankPower + 1 ≤ old + new) :
    boost = rankPower ∨ boost < old := by
  omega

/-- If selected old fibres contribute at least the old support size, then the
extension has no new directions. -/
theorem selected_forces_no_new (rankPower old boost selected new : Nat)
    (hcount : boost + new = rankPower)
    (hnew : new = 0 ∨ rankPower + 1 ≤ old + new)
    (hselected : selected ≤ boost) (hthreshold : old ≤ selected) :
    new = 0 := by
  omega

/-- `a=q^w`, `b=q^(k-w)`, `n=|L|`, `m=#minimum-weight points`.
The cardinality lower bound and nonzero-vector count force `a*m >= n`.
The exponent and field assumptions are not needed in this abstract lemma. -/
theorem minimum_count_threshold (q a b n m : Nat)
    (hq : 2 ≤ q) (ha : 2 ≤ a) (hm : m ≤ n) (hn : b + 1 ≤ n)
    (hcount : (a - 1) * n + a * (q - 1) * (n - m) + 1 ≤ a * b) :
    n ≤ a * m := by
  by_cases h : n ≤ a * m
  · exact h
  have hlt : a * m < n := by omega
  have hs₁ : a * (n - m) + a * m = a * n := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hm]
  have hs₂ : (a - 1) * n + n = a * n := by
    calc
      (a - 1) * n + n = (a - 1) * n + 1 * n := by simp
      _ = ((a - 1) + 1) * n := by rw [Nat.add_mul]
      _ = a * n := by rw [Nat.sub_add_cancel (by omega : 1 ≤ a)]
  have hboost : (a - 1) * n < a * (n - m) := by omega
  have hqmul : a ≤ a * (q - 1) := by
    calc
      a = a * 1 := by simp
      _ ≤ a * (q - 1) := Nat.mul_le_mul_left a (by omega)
  have hlarge : a * (n - m) ≤ a * (q - 1) * (n - m) :=
    Nat.mul_le_mul_right (n - m) hqmul
  have hnmul : n ≤ (a - 1) * n := by
    calc
      n = 1 * n := by simp
      _ ≤ (a - 1) * n := Nat.mul_le_mul_right n (by omega)
  have hab : a * b ≤ a * n := Nat.mul_le_mul_left a (by omega)
  omega

/-- Joint arithmetic form of the minimum-fibre extension theorem. -/
theorem all_minimum_forces_no_new
    (q a b n m rankPower boost new : Nat)
    (hq : 2 ≤ q) (ha : 2 ≤ a) (hm : m ≤ n) (hn : b + 1 ≤ n)
    (hcount : (a - 1) * n + a * (q - 1) * (n - m) + 1 ≤ a * b)
    (hext : boost + new = rankPower)
    (hsize : new = 0 ∨ rankPower + 1 ≤ n + new)
    (hboost : a * m ≤ boost) : new = 0 := by
  exact selected_forces_no_new rankPower n boost (a*m) new hext hsize hboost
    (minimum_count_threshold q a b n m hq ha hm hn hcount)

#print axioms extension_gap
#print axioms selected_forces_no_new
#print axioms minimum_count_threshold
#print axioms all_minimum_forces_no_new
end CanonicalClosure
