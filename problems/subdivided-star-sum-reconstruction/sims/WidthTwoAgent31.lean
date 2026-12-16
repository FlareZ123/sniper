import Std

namespace WidthTwoAgent31

-- The elementary lattice minimum, formalized independently of the
-- prime-modulus and graph-incidence arguments in the manuscript.
theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hm := Int.mul_nonneg hn hn
    grind

theorem lattice_minimum (x : Int) (e : Nat) (he : e ≤ 1)
    (hp : x % 2 = (e : Int)) : (e : Int) ≤ x*x := by
  rcases Nat.eq_zero_or_pos e with h | h
  · simp [h, square_nonneg]
  · have hh : e = 1 := by omega
    subst e
    have hn : x ≠ 0 := by omega
    rcases Int.lt_trichotomy x 0 with hneg | hz | hpos
    · have h1 : 1 ≤ -x := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ -x by omega)
      have hn2 : -x * -x = x*x := by grind
      simp only [Int.mul_one] at hm
      omega
    · contradiction
    · have h1 : 1 ≤ x := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ x by omega)
      simp only [Int.mul_one] at hm
      omega

theorem lattice_equality (x : Int) (e : Nat) (he : e ≤ 1)
    (hp : x % 2 = (e : Int)) (hs : x*x = (e : Int)) : -1 ≤ x ∧ x ≤ 1 := by
  constructor
  · by_cases hn : -1 ≤ x
    · exact hn
    · have h2 : 2 ≤ -x := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h2 (show 0 ≤ -x by omega)
      have hn2 : -x * -x = x*x := by grind
      omega
  · by_cases hn : x ≤ 1
    · exact hn
    · have h2 : 2 ≤ x := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h2 (show 0 ≤ x by omega)
      omega

-- If each summand is bounded below and the total lower bound is attained,
-- each summand attains its own lower bound.
def sqDefect (xs : List (Int × Nat)) : Int :=
  (xs.map (fun p => p.1*p.1 - (p.2 : Int))).sum

theorem defect_nonneg (xs : List (Int × Nat))
    (h : ∀ p ∈ xs, p.2 ≤ 1 ∧ p.1 % 2 = (p.2 : Int)) : 0 ≤ sqDefect xs := by
  induction xs with
  | nil => simp [sqDefect]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hn := lattice_minimum p.1 p.2 hp.1 hp.2
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [sqDefect] at ht ⊢
    omega

theorem defect_zero_pointwise (xs : List (Int × Nat))
    (h : ∀ p ∈ xs, p.2 ≤ 1 ∧ p.1 % 2 = (p.2 : Int))
    (hz : sqDefect xs = 0) : ∀ p ∈ xs, p.1*p.1 = (p.2 : Int) := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hn := lattice_minimum p.1 p.2 hp.1 hp.2
    have hh : ∀ q ∈ ps, q.2 ≤ 1 ∧ q.1 % 2 = (q.2 : Int) :=
      fun q hq => h q (by simp [hq])
    have ht := defect_nonneg ps hh
    have hsplit : sqDefect (p::ps) = p.1*p.1 - (p.2 : Int) + sqDefect ps := by simp [sqDefect]
    rw [hsplit] at hz
    have h1 : p.1*p.1 = (p.2 : Int) := by omega
    have h2 : sqDefect ps = 0 := by omega
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with hq | hq
    · simpa [hq] using h1
    · exact ih hh h2 q hq

-- Equal normalized magnitudes imply pointwise zero cross products.
theorem cross_zero (d e a b : Int) (ha : d = a+b) (hb : e = a-b)
    (hs : d*d = e*e) : a*b = 0 := by
  grind

#print axioms lattice_minimum
#print axioms lattice_equality
#print axioms defect_zero_pointwise
#print axioms cross_zero
end WidthTwoAgent31
