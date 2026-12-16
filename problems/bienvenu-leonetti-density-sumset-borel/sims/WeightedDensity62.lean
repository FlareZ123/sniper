import Std

/-! Independent finite Abel-summation and dyadic-prefix bounds for
weighted-density irreducibility. All counts and weight coefficients are
integers here (hence exact rationals by finite denominator clearing).
The analytic extension to real weights is explained in the manuscript. -/
namespace WeightedDensity62

def pref (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => pref f n + f n

def weighted (w f : Nat → Int) : Nat → Int := pref (fun i => w i * f i)

theorem pref_nonneg (f : Nat → Int) (h : ∀ i, 0 ≤ f i) (n : Nat) : 0 ≤ pref f n := by
  induction n with
  | zero => simp [pref]
  | succ n ih => simp only [pref]; have := h n; omega

theorem pref_linear (f g : Nat → Int) (p q : Int) (n : Nat) :
    pref (fun i => q * f i - p * g i) n = q * pref f n - p * pref g n := by
  induction n with
  | zero => simp [pref]
  | succ n ih =>
    simp only [pref, ih, Int.mul_add]
    omega

/-- The exact discrete summation-by-parts identity. -/
theorem abel_identity (w f : Nat → Int) (n : Nat) :
    weighted w f (n+1) = w n * pref f (n+1) +
      pref (fun k => (w k - w (k+1)) * pref f (k+1)) n := by
  induction n with
  | zero => simp [weighted,pref]
  | succ n ih =>
    unfold weighted at *
    simp only [pref, Int.mul_add, Int.sub_mul] at *
    omega

/-- Abel dominance with only prefix nonnegativity, not termwise positivity. -/
theorem weighted_dominance_aux (w d : Nat → Int)
    (hmono : ∀ i, w (i+1) ≤ w i)
    (n : Nat) (hp : ∀ k ≤ n, 0 ≤ pref d k) :
    w n * pref d n ≤ weighted w d n := by
  induction n with
  | zero => simp [pref, weighted]
  | succ n ih =>
    have hp' : ∀ k ≤ n, 0 ≤ pref d k := fun k hk => hp k (by omega)
    have hi := ih hp'
    have hnext : 0 ≤ pref d (n+1) := hp (n+1) (by omega)
    have hmul := Int.mul_le_mul_of_nonneg_right (hmono n) hnext
    unfold weighted at *
    simp only [pref,Int.mul_add] at *
    omega

theorem weighted_nonneg (w d : Nat → Int) (hmono : ∀ i, w (i+1) ≤ w i)
    (hpos : ∀ i, 0 ≤ w i) (n : Nat) (hp : ∀ k ≤ n, 0 ≤ pref d k) :
    0 ≤ weighted w d n := by
  have hw := weighted_dominance_aux w d hmono n hp
  exact Int.le_trans (Int.mul_nonneg (hpos n) (hp n (by omega))) hw

/-- If every prefix of q*f dominates that of p*g, the weighted prefixes
are similarly ordered for nonnegative nonincreasing weights. -/
theorem weighted_prefix_order (w f g : Nat → Int) (p q : Int)
    (hmono : ∀ i, w (i+1) ≤ w i) (hpos : ∀ i, 0 ≤ w i)
    (n : Nat) (hp : ∀ k ≤ n, p * pref g k ≤ q * pref f k) :
    p * weighted w g n ≤ q * weighted w f n := by
  let d : Nat → Int := fun i => q * f i - p * g i
  have hdp (k : Nat) (hk : k ≤ n) : 0 ≤ pref d k := by
    change 0 ≤ pref (fun i => q * f i - p * g i) k
    rw [pref_linear]
    have := hp k hk
    omega
  have h := weighted_nonneg w d hmono hpos n hdp
  unfold weighted at *
  have he : (fun i => w i * d i) = (fun i => q * (w i * f i) - p * (w i * g i)) := by
    funext i
    simp only [d, Int.mul_sub]
    ac_rfl
  rw [he, pref_linear] at h
  omega

def step (s i : Nat) : Int := if s ≤ i then 1 else 0

theorem pref_step (s n : Nat) : pref (step s) n = ((n-s : Nat) : Int) := by
  induction n with
  | zero => simp [pref]
  | succ n ih =>
    simp only [pref, ih, step]
    split <;> omega

theorem weighted_step (w : Nat → Int) (s n : Nat) :
    weighted w (step s) n = pref w n - pref w (min s n) := by
  induction n with
  | zero => simp [weighted,pref]
  | succ n ih =>
    change weighted w (step s) n + w n * step s n = pref w n + w n - pref w (min s (n+1))
    rw [ih]
    by_cases h : s ≤ n
    · rw [Nat.min_eq_left h, Nat.min_eq_left (show s ≤ n+1 by omega)]
      simp [step,h]
      omega
    · rw [Nat.min_eq_right (show n ≤ s by omega), Nat.min_eq_right (show n+1 ≤ s by omega)]
      simp [step,h,pref]

/-- A lower bound on ordinary prefix densities past a cut implies a lower
bound on the weighted error, with a precise lost initial-weight term. -/
theorem weighted_cut (w e : Nat → Int) (p q : Int) (s n : Nat)
    (hs : s ≤ n) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (he : ∀ i, 0 ≤ e i)
    (hmono : ∀ i, w (i+1) ≤ w i) (hpos : ∀ i, 0 ≤ w i)
    (hcount : ∀ k, s ≤ k → k ≤ n → p * (k : Int) ≤ q * pref e k) :
    p * (pref w n - pref w s) ≤ q * weighted w e n := by
  have hpre (k : Nat) (hk : k ≤ n) : p * pref (step s) k ≤ q * pref e k := by
    rw [pref_step]
    by_cases hsk : s ≤ k
    · have hm : p * ((k-s : Nat) : Int) ≤ p * (k : Int) := by
        apply Int.mul_le_mul_of_nonneg_left _ hp
        omega
      exact Int.le_trans hm (hcount k hsk hk)
    · have hzero : k-s = 0 := by omega
      simp [hzero]
      exact Int.mul_nonneg hq (pref_nonneg e he k)
  have h := weighted_prefix_order w e (step s) p q hmono hpos n hpre
  simpa [weighted_step,Nat.min_eq_left hs] using h

/-- A dyadic interval contains a preceding grid point at distance factor
at most two. The cut may itself be any positive integer. -/
theorem dyadic_bracket (s K k : Nat) (hs : s ≤ k) (hk : k ≤ s*2^K) :
    ∃ r ≤ K, s*2^r ≤ k ∧ k ≤ 2*(s*2^r) := by
  induction K with
  | zero => simp at hk; exact ⟨0,by omega,by simpa using hs,by simp; omega⟩
  | succ K ih =>
    by_cases hb : k ≤ s*2^K
    · obtain ⟨r,hr,h1,h2⟩ := ih hb
      exact ⟨r,by omega,h1,h2⟩
    · refine ⟨K,by omega,by omega,?_⟩
      rw [Nat.pow_succ] at hk
      have h : s * (2^K * 2) = 2 * (s * 2^K) := by ac_rfl
      rwa [h] at hk

/-- Uniform dyadic prefix bound extends to all intervening prefixes with
at most a factor-two loss. No probability or asymptotic assumptions. -/
theorem dyadic_prefix_extension (E : Nat → Nat) (s K k p q : Nat)
    (hm : ∀ a b, a ≤ b → E a ≤ E b) (hs : s ≤ k) (hk : k ≤ s*2^K)
    (hgrid : ∀ r ≤ K, p * (s*2^r) ≤ q * E (s*2^r)) :
    p * k ≤ 2*q*E k := by
  obtain ⟨r,hr,h1,h2⟩ := dyadic_bracket s K k hs hk
  calc
    p*k ≤ p*(2*(s*2^r)) := Nat.mul_le_mul_left p h2
    _ = 2*(p*(s*2^r)) := by ac_rfl
    _ ≤ 2*(q*E (s*2^r)) := Nat.mul_le_mul_left 2 (hgrid r hr)
    _ ≤ 2*(q*E k) := Nat.mul_le_mul_left 2 (Nat.mul_le_mul_left q (hm _ _ h1))
    _ = 2*q*E k := by ac_rfl

#print axioms abel_identity
#print axioms weighted_dominance_aux
#print axioms weighted_prefix_order
#print axioms weighted_cut
#print axioms dyadic_bracket
#print axioms dyadic_prefix_extension

end WeightedDensity62
