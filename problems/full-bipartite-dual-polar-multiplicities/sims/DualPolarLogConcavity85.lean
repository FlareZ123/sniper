import Std

/-! Core-only Lean, 4.36.0-rc2. Scalar proof for strict log-concavity of the
normalized dual-polar multiplicity sums. No geometric assumptions in these lemmas. -/
namespace DualPolar85

private theorem nn {a : Rat} (h : 0 < a) : 0 ≤ a := Rat.le_of_lt h
private theorem pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a*b := Rat.mul_pos ha hb
private theorem mle {a b c d : Rat} (hab : a ≤ b) (hcd : c ≤ d) (ha : 0 ≤ a) (hd : 0 ≤ d) : a*c ≤ b*d :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hcd ha) (Rat.mul_le_mul_of_nonneg_right hab hd)
private theorem divle {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c*b := by
  rw [← Rat.not_lt, ← Rat.not_lt, Rat.lt_div_iff hb]
private theorem lediv {a b c : Rat} (hc : 0 < c) : a ≤ b/c ↔ a*c ≤ b := by
  rw [← Rat.not_lt, ← Rat.not_lt, Rat.div_lt_iff hc]
private theorem divpos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a/b := by
  rw [Rat.div_def]; exact pos ha (Rat.inv_pos.mpr hb)
private theorem divnn {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a/b := by
  rw [Rat.div_def]; exact Rat.mul_nonneg ha (nn (Rat.inv_pos.mpr hb))
private theorem divMono {a b c d : Rat} (ha : 0 ≤ a) (hab : a ≤ b) (hd : 0 < d) (hdc : d ≤ c) : a/c ≤ b/d := by
  have hc : 0 < c := by grind
  apply (divle hc).2
  have h := Rat.mul_le_mul_of_nonneg_left hdc (divnn (Rat.le_trans ha hab) hd)
  have he : b/d*d = b := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  exact Rat.le_trans hab (by rw [he] at h; exact h)
private theorem pdec {x : Rat} (hx : 0 ≤ x) (h1 : x ≤ 1) (m n : Nat) (hmn : m ≤ n) : x^n ≤ x^m := by
  induction n with
  | zero =>
    have he : m = 0 := by omega
    rw [he]
    exact Rat.le_refl
  | succ n ih =>
    by_cases h : m = n+1
    · simp [h]
    · have hmn' : m ≤ n := by omega
      have hh := Rat.mul_le_mul_of_nonneg_left h1 (Rat.pow_nonneg (n := n) hx)
      rw [Rat.pow_succ]
      exact Rat.le_trans (by simpa using hh) (ih hmn')
private theorem pmono {x y : Rat} (hx : 0 ≤ x) (hxy : x ≤ y) (n : Nat) : x^n ≤ y^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact mle ih hxy (Rat.pow_nonneg hx) (Rat.le_trans hx hxy)
private theorem denompos {Q : Rat} (hQ : 0 < Q) (hQ1 : Q < 1) (n : Nat) : 0 < 1-Q^(n+1) := by
  have hh := pdec (nn hQ) (Rat.le_of_lt hQ1) 1 (n+1) (by omega)
  simp at hh
  grind

-- A is the factorial-normalized one-sided q-binomial weight.
def A (Q s : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => A Q s n * s * Q^n / (1-Q^(n+1))
-- B is the factorial-normalized F recurrence (not the alternating sum).
def B (Q s : Rat) : Nat → Rat
  | 0 => 1
  | 1 => (1-s)/(1-Q)
  | n+2 => ((1-s)*B Q s (n+1) + s*B Q s n)/(1-Q^(n+2))

theorem Apos {Q s : Rat} (hQ : 0 < Q) (hQ1 : Q < 1) (hs : 0 < s) (n : Nat) : 0 < A Q s n := by
  induction n with
  | zero => simp [A]; grind
  | succ n ih =>
    exact divpos (pos (pos ih hs) (Rat.pow_pos hQ)) (denompos hQ hQ1 n)

theorem Bpos {Q s : Rat} (hQ : 0 < Q) (hQ1 : Q < 1) (hs : 0 < s) (hs1 : s < 1) : ∀ n : Nat, 0 < B Q s n
  | 0 => by simp [B]; grind
  | 1 => by exact divpos (by grind) (by grind)
  | n+2 => by
    have h1 := pos (show 0 < 1-s by grind) (Bpos hQ hQ1 hs hs1 (n+1))
    have h2 := pos hs (Bpos hQ hQ1 hs hs1 n)
    exact divpos (by grind) (denompos hQ hQ1 (n+1))

-- An all-index lower bound B(n+2) >= 3/4 B(n), valid in both regimes.
theorem Bstep {Q s : Rat} (hQ : 0 < Q) (hQ1 : Q < 1) (hs : 0 < s) (hs2 : s ≤ 1/2) (n : Nat) :
    (3/4 : Rat)*B Q s n ≤ B Q s (n+2) := by
  have hs1 : s < 1 := by grind
  have hb (j : Nat) := Bpos hQ hQ1 hs hs1 j
  have hfirst (j : Nat) : (1-s)*B Q s j ≤ B Q s (j+1) := by
    cases j with
    | zero =>
      simp only [B]
      apply (lediv (show 0 < 1-Q by grind)).2
      have hh := Rat.mul_nonneg (show 0 ≤ 1-s by grind) (nn hQ)
      grind
    | succ j =>
      rw [B]
      apply (lediv (denompos hQ hQ1 (j+1))).2
      have hn := Rat.mul_nonneg (show 0 ≤ (1-s)*B Q s (j+1) from Rat.mul_nonneg (by grind) (nn (hb _))) (Rat.pow_nonneg (n := j+2) (nn hQ))
      have hn2 := Rat.mul_nonneg (nn hs) (nn (hb j))
      grind
  rw [B]
  apply (lediv (denompos hQ hQ1 (n+1))).2
  have h := Rat.mul_le_mul_of_nonneg_left (hfirst n) (show 0 ≤ 1-s by grind)
  have hsq := Rat.mul_nonneg (show 0 ≤ 1/2-s by grind) (show 0 ≤ 1/2-s by grind)
  have hscalar : (3/4 : Rat) ≤ (1-s)*(1-s)+s := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hscalar (nn (hb n))
  have hp := Rat.mul_nonneg (show 0 ≤ (3/4 : Rat)*B Q s n from Rat.mul_nonneg (by grind) (nn (hb n))) (Rat.pow_nonneg (n := n+2) (nn hQ))
  grind


private theorem Brecur {Q s : Rat} (hQ : 0 < Q) (hQ1 : Q < 1) (n : Nat) :
    B Q s (n+2)*(1-Q^(n+2)) = (1-s)*B Q s (n+1)+s*B Q s n := by
  rw [B, Rat.div_mul_cancel (Rat.ne_of_gt (denompos hQ hQ1 (n+1)))]
private theorem Bbase {Q s : Rat} (hQ1 : Q < 1) : B Q s 1*(1-Q) = 1-s := by
  rw [B, Rat.div_mul_cancel (Rat.ne_of_gt (show 0 < 1-Q by grind))]

-- Monotonicity and the sharp upper one-step inequality for s <= Q.
theorem Bmono {Q s : Rat} (hQ : 0 < Q) (hQ1 : Q < 1) (hs : 0 < s) (hsQ : s ≤ Q) (n : Nat) :
    B Q s n ≤ B Q s (n+1) ∧ B Q s (n+1)*(1-Q^(n+1)) ≤ B Q s n := by
  have hs1 : s < 1 := by grind
  have hb (j : Nat) := Bpos hQ hQ1 hs hs1 j
  induction n with
  | zero =>
    have he := Bbase (s := s) hQ1
    have hl : B Q s 0 = 1 := rfl
    rw [hl, show 0+1=1 by rfl, Rat.pow_one]
    constructor
    · apply Rat.le_of_mul_le_mul_right _ (show 0 < 1-Q by grind)
      grind
    · grind
  | succ n ih =>
    have he := Brecur (s := s) hQ hQ1 n
    have hprod := Rat.mul_le_mul_of_nonneg_left ih.2 (nn hs)
    have hsq := Rat.mul_le_mul_of_nonneg_right hsQ (Rat.pow_nonneg (n := n+1) (nn hQ))
    have hsq2 := Rat.mul_le_mul_of_nonneg_right hsq (nn (hb (n+1)))
    have hpow : Q^(n+2) = Q^(n+1)*Q := Rat.pow_succ Q (n+1)
    have hu := Rat.mul_le_mul_of_nonneg_left ih.1 (nn hs)
    constructor
    · apply Rat.le_of_mul_le_mul_right _ (denompos hQ hQ1 (n+1))
      rw [he, hpow]
      generalize Q^(n+1) = z at hprod hsq2 ⊢
      grind
    · grind

-- The broad ratio bounds for Q <= 1/3.
theorem Bcoarse {Q s : Rat} (hQ : 0 < Q) (hQ3 : Q ≤ 1/3) (hs : 0 < s) (hs2 : s ≤ 1/2) (n : Nat) :
    (1/2 : Rat)*B Q s n ≤ B Q s (n+1) ∧ B Q s (n+1) ≤ (27/16 : Rat)*B Q s n := by
  have hQ1 : Q < 1 := by grind
  have hs1 : s < 1 := by grind
  have hb (j : Nat) := Bpos hQ hQ1 hs hs1 j
  induction n with
  | zero =>
    have he := Bbase (s := s) hQ1
    have hl : B Q s 0 = 1 := rfl
    rw [hl, show 0+1=1 by rfl]
    constructor
    · apply Rat.le_of_mul_le_mul_right _ (show 0 < 1-Q by grind)
      grind
    · apply Rat.le_of_mul_le_mul_right _ (show 0 < 1-Q by grind)
      grind
  | succ n ih =>
    have he := Brecur (s := s) hQ hQ1 n
    have hQp : Q^(n+2) ≤ 1/9 := by
      have h := pdec (nn hQ) (Rat.le_of_lt hQ1) 2 (n+2) (by omega)
      have hh := pmono (nn hQ) hQ3 2
      exact Rat.le_trans h (Rat.le_trans hh (by grind))
    have hp := Rat.mul_nonneg (nn (hb (n+1))) (Rat.pow_nonneg (n := n+2) (nn hQ))
    have hsn := Rat.mul_nonneg (nn hs) (nn (hb n))
    have hsh := Rat.mul_nonneg (show 0 ≤ 1/2-s by grind) (nn (hb (n+1)))
    have hprev : B Q s n ≤ 2*B Q s (n+1) := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_left hprev (nn hs)
    have hQmul := Rat.mul_le_mul_of_nonneg_right hQp (nn (hb (n+1)))
    constructor
    · apply Rat.le_of_mul_le_mul_right _ (denompos hQ hQ1 (n+1))
      grind
    · apply Rat.le_of_mul_le_mul_right _ (denompos hQ hQ1 (n+1))
      grind

-- After the first step, the lower ratio improves from 1/2 to 3/4.
theorem BcoarseLower {Q s : Rat} (hQ : 0 < Q) (hQ3 : Q ≤ 1/3) (hs : 0 < s) (hs2 : s ≤ 1/2) (n : Nat) :
    (3/4 : Rat)*B Q s (n+1) ≤ B Q s (n+2) := by
  have hQ1 : Q < 1 := by grind
  have hs1 : s < 1 := by grind
  have hb (j : Nat) := Bpos hQ hQ1 hs hs1 j
  have hu := (Bcoarse hQ hQ3 hs hs2 n).2
  have hl : (16/27 : Rat)*B Q s (n+1) ≤ B Q s n := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hl (nn hs)
  have he := Brecur (s := s) hQ hQ1 n
  have hp := Rat.mul_nonneg (nn (hb (n+1))) (Rat.pow_nonneg (n := n+2) (nn hQ))
  have hsh := Rat.mul_nonneg (show 0 ≤ 1/2-s by grind) (nn (hb (n+1)))
  apply Rat.le_of_mul_le_mul_right _ (denompos hQ hQ1 (n+1))
  grind

-- Interior second-ratio bound used for all q >= 3.
theorem BsecondInterior {Q s : Rat} (hQ : 0 < Q) (hQ3 : Q ≤ 1/3) (hs : 0 < s) (hs2 : s ≤ 1/2) (n : Nat) :
    B Q s (n+1)*B Q s (n+3) ≤ 2*B Q s (n+2)*B Q s (n+2) := by
  have hQ1 : Q < 1 := by grind
  have hs1 : s < 1 := by grind
  have hb (j : Nat) := Bpos hQ hQ1 hs hs1 j
  have hl := BcoarseLower hQ hQ3 hs hs2 n
  have hprev : B Q s (n+1) ≤ (4/3 : Rat)*B Q s (n+2) := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hprev (nn hs)
  have he := Brecur (s := s) hQ hQ1 (n+1)
  have hQp : Q^(n+3) ≤ 1/9 := by
    have h := pdec (nn hQ) (Rat.le_of_lt hQ1) 2 (n+3) (by omega)
    have hh := pmono (nn hQ) hQ3 2
    exact Rat.le_trans h (Rat.le_trans hh (by grind))
  have hQmul := Rat.mul_le_mul_of_nonneg_right hQp (nn (hb (n+2)))
  have hsh := Rat.mul_nonneg (show 0 ≤ 1/2-s by grind) (nn (hb (n+2)))
  have hnext : B Q s (n+3) ≤ (21/16 : Rat)*B Q s (n+2) := by
    apply Rat.le_of_mul_le_mul_right _ (denompos hQ hQ1 (n+2))
    grind
  have hprod := mle hprev hnext (nn (hb (n+1))) (Rat.mul_nonneg (by grind) (nn (hb (n+2))))
  have hsquare := Rat.mul_nonneg (nn (hb (n+2))) (nn (hb (n+2)))
  grind

-- Boundary second ratio: use the exact B(0), B(1), B(2) identities.
theorem Bboundary {Q s : Rat} (hQ : 0 < Q) (hQ3 : Q ≤ 1/3) (hs : 0 < s) (hs2 : s ≤ 1/2) :
    (1+Q)*B Q s 0*B Q s 2 ≤ (3-2*Q)*B Q s 1*B Q s 1 := by
  have hQ1 : Q < 1 := by grind
  have h1 := Bbase (s := s) hQ1
  have h2 := Brecur (s := s) hQ hQ1 0
  have h0 : B Q s 0 = 1 := rfl
  have hsq := Rat.mul_nonneg (show 0 ≤ 1-2*s by grind) (show 0 ≤ 2-s by grind)
  have hsquare : s ≤ 2*(1-s)*(1-s) := by grind
  have hqmul := Rat.mul_le_mul_of_nonneg_right hsquare (show 0 ≤ 1-Q by grind)
  have hp : 0 < 1-Q := by grind
  have hpp := pos hp hp
  apply Rat.le_of_mul_le_mul_right _ hpp
  -- First cancel the exact factor (1-Q)^2, not a numerically approximated ratio.
  have h2a := congrArg (fun x : Rat => x*(1-Q)) h2
  have h1a := congrArg (fun x : Rat => x*(1-s)) h1
  have h1b := congrArg (fun x : Rat => x*x) h1
  rw [h0] at h2a ⊢
  have heL : (1+Q)*B Q s 2*((1-Q)*(1-Q)) = (1-s)*(1-s)+s*(1-Q) := by
    grind
  have heR : (3-2*Q)*B Q s 1*B Q s 1*((1-Q)*(1-Q)) = (3-2*Q)*((1-s)*(1-s)) := by
    have hh := congrArg (fun x : Rat => (3-2*Q)*x) h1b
    grind
  rw [Rat.mul_one, heL, heR]
  grind

-- All final tail comparisons are exact rational inequalities.
theorem final_constants :
    (15/11 : Rat)*(63/59) < 3/2 ∧
    (34/15 : Rat)*(31/27) < 21/8 ∧
    (2 : Rat)*1 < 9/4 ∧
    (56/47 : Rat)*(488/479) < 3/2 ∧
    (20/11 : Rat)*(164/155) < 2 := by grind

#print axioms Apos
#print axioms Bpos
#print axioms Bstep
#print axioms Bmono
#print axioms Bcoarse
#print axioms BcoarseLower
#print axioms BsecondInterior
#print axioms Bboundary
#print axioms final_constants
end DualPolar85
