import Std

/-! Supporting arithmetic for rank-separated reserve packing. The analytic
    biased Kraft and hypergeometric shift estimates are separate. -/
namespace PolylogTail24

def expand (r : Nat → Nat) (j : Nat) : Nat :=
  r j + if j = 0 then 0 else r (j-1)

def takeBits (r b : Nat → Nat) (j : Nat) : Nat := expand r j - b j

/-- An interior rank in an interval of occupied ranks survives one-bit
    removal, by the two Pascal parents. -/
theorem interior_survives (r b : Nat → Nat) (j : Nat)
    (h₁ : 0 < r j) (h₂ : 0 < r (j+1)) (hb : b (j+1) ≤ 1) :
    0 < takeBits r b (j+1) := by
  simp [takeBits, expand]
  omega

/-- If rank zero is not removed, its count is unchanged. -/
theorem zero_survives (r b : Nat → Nat) (hb : b 0 = 0) :
    takeBits r b 0 = r 0 := by
  simp [takeBits, expand, hb]

/-- Once a rank has more stock than the remaining total digit count, it
    cannot be exhausted by any future same-rank removals. -/
theorem abundant_survives (r b : Nat → Nat) (j remaining : Nat)
    (hr : remaining < r j) (hb : b j ≤ remaining) :
    remaining - b j < takeBits r b j := by
  unfold takeBits expand
  split <;> omega

/-- One-bit removal preserves upward interval support below a fixed cut:
    only the smallest positive rank may disappear. -/
theorem interval_survives (r b : Nat → Nat) (lo cut : Nat)
    (hlo : lo ≤ cut)
    (hzero : ∀ j, j < lo → r j = 0)
    (hpos : ∀ j, lo ≤ j → j < cut → 0 < r j)
    (hbit : ∀ j, b j ≤ 1) :
    ∃ m, (m = lo ∨ m = lo+1) ∧ m ≤ cut ∧
      (∀ j, j < m → takeBits r b j = 0) ∧
      (∀ j, m ≤ j → j < cut → 0 < takeBits r b j) := by
  have hz : ∀ j, j < lo → takeBits r b j = 0 := by
    intro j hj
    unfold takeBits expand
    have hr := hzero j hj
    split
    · omega
    · have hp := hzero (j-1) (by omega)
      omega
  have hi : ∀ j, lo < j → j < cut → 0 < takeBits r b j := by
    intro j hlj hj
    have hp := hpos j (by omega) hj
    have hq := hpos (j-1) (by omega) (by omega)
    have hb := hbit j
    unfold takeBits expand
    split <;> omega
  by_cases h : lo = cut
  · subst cut
    refine ⟨lo, Or.inl rfl, Nat.le_refl _, hz, ?_⟩
    omega
  · by_cases hmin : takeBits r b lo = 0
    · refine ⟨lo+1, Or.inr rfl, by omega, ?_, ?_⟩
      · intro j hj
        by_cases he : j = lo
        · simpa [he] using hmin
        · exact hz j (by omega)
      · intro j hj hcut
        exact hi j (by omega) hcut
    · refine ⟨lo, Or.inl rfl, hlo, hz, ?_⟩
      intro j hj hcut
      by_cases he : j = lo
      · subst j; omega
      · exact hi j (by omega) hcut

/-- Merging two equal dyadic denominations preserves weight and reduces
    count. -/
theorem merge_weight (a : Nat) : 2 * 2^a = 2^(a+1) := by
  rw [Nat.pow_succ, Nat.mul_comm]

/-- In a biased numerator with a-mass x and b-mass y, a binary carry
    does not increase mass if x <= 2*y (in particular p<=2/3). -/
theorem merge_low_bias (x y v : Nat) (h : x ≤ 2*y) :
    x*v ≤ 2*(y*v) := by
  have hh := Nat.mul_le_mul_right v h
  simpa [Nat.mul_assoc] using hh

/-- At fixed length, d+t extra b letters are paid for by 2^(d+t)
    copies, without changing the level weight. -/
theorem shifted_weight (a d t : Nat) (h : d+t ≤ a) :
    2^(d+t) * 2^(a-(d+t)) = 2^a := by
  rw [← Nat.pow_add]
  congr 1
  omega

/-- If n <= 2^h and the header uses r=h+d+t pair choices, it has at
    least the required number of distinct slots. -/
theorem header_capacity (n h d t : Nat) (hn : n ≤ 2^h) :
    n * 2^(d+t) ≤ 2^(h+d+t) := by
  have hh := Nat.mul_le_mul_right (2^(d+t)) hn
  rw [← Nat.pow_add] at hh
  simpa [Nat.add_assoc] using hh

/-- If the entire suffix has at most r b's, its first 2r letters have
    at least r a's. The prefix-count decomposition is explicit. -/
theorem rare_in_reserve (r a b btail : Nat)
    (hp : a+b = 2*r) (hb : b+btail ≤ r) : r ≤ a := by omega

/-- The extra final b in each balanced header makes it incompatible with
    every rare output. -/
theorem separated_ranks (r b tail : Nat) (hb : r+1 ≤ b) :
    ¬ b+tail ≤ r := by omega

/-- The one-maximal plus 2(2^d-1) second-rank descendants have exactly
    the required normalized weight and cost 2^(d+1)-1. -/
theorem marker_pay (d : Nat) :
    2 + 2*(2^d-1) = 2^(d+1) := by
  have h : 0 < 2^d := Nat.pow_pos (by decide : 0 < 2)
  rw [Nat.pow_succ]
  omega

theorem marker_cost (d : Nat) :
    1+2*(2^d-1) = 2^(d+1)-1 := by
  have h := marker_pay d
  omega

/-- Elementary Bernoulli lower bound used in the shortened-profile
    normalization: (den-num)^m >= den^m - m*num*den^(m-1).
    We formalize the equivalent version multiplied by den. -/
theorem bernoulliNat (den num m : Nat) (h : num ≤ den) :
    den^(m+1) ≤ den*(den-num)^m + m*num*den^m := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hsum : (den-num)+num = den := Nat.sub_add_cancel h
    have hmul := Nat.mul_le_mul_right (den-num) ih
    have hpow : den*(den-num)^(m+1) = (den*(den-num)^m)*(den-num) := by
      rw [Nat.pow_succ, Nat.mul_assoc]
    have h₁ : den^(m+2) = den^(m+1)*(den-num) + den^(m+1)*num := by
      rw [← Nat.mul_add, hsum, Nat.pow_succ]
    have h₂ : (m*num*den^m)*(den-num) ≤ m*num*den^(m+1) := by
      rw [Nat.pow_succ, ← Nat.mul_assoc]
      exact Nat.mul_le_mul_left _ (Nat.sub_le _ _)
    calc
      den^(m+1+1) = den^(m+1)*(den-num)+den^(m+1)*num := h₁
      _ ≤ (den*(den-num)^m+m*num*den^m)*(den-num)+den^(m+1)*num :=
        Nat.add_le_add_right hmul _
      _ = den*(den-num)^(m+1)+(m*num*den^m)*(den-num)+den^(m+1)*num := by
        rw [Nat.add_mul, hpow]
      _ ≤ den*(den-num)^(m+1)+m*num*den^(m+1)+den^(m+1)*num := by
        omega
      _ = den*(den-num)^(m+1)+(m+1)*num*den^(m+1) := by
        rw [Nat.add_mul, Nat.add_mul, Nat.one_mul]
        ac_rfl

#print axioms interior_survives
#print axioms zero_survives
#print axioms abundant_survives
#print axioms interval_survives
#print axioms merge_weight
#print axioms merge_low_bias
#print axioms shifted_weight
#print axioms header_capacity
#print axioms rare_in_reserve
#print axioms separated_ranks
#print axioms marker_pay
#print axioms marker_cost
#print axioms bernoulliNat

end PolylogTail24
