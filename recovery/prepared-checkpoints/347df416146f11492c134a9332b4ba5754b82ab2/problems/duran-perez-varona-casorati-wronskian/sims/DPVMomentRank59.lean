import Std

namespace DPVMomentRank59
open Lean.Grind

variable {K : Type} [Field K]

-- Coefficient-function model, with the actual leading-degree predicate.
def Degree (p : Nat → K) (n : Nat) : Prop :=
  p n ≠ 0 ∧ ∀ d, n < d → p d = 0

-- Finite convolution is the actual coefficient operation for polynomial
-- products. No abstract multiplication or leading-term axiom is assumed.
def sumTo (f : Nat → K) : Nat → K
  | 0 => 0
  | n+1 => sumTo f n + f n

theorem sumTo_zero (f : Nat → K) (n : Nat)
    (h : ∀ i, i < n → f i = 0) : sumTo f n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have ht := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp [sumTo, ht, hn]
    grind

theorem sumTo_single (f : Nat → K) (n j : Nat) (hj : j < n)
    (h : ∀ i, i < n → i ≠ j → f i = 0) : sumTo f n = f j := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : j = n
    · subst j
      have ht : sumTo f n = 0 := sumTo_zero f n (fun i hi => h i (by omega) (by omega))
      simp [sumTo, ht]
      grind
    · have ht := ih (by omega) (fun i hi hi' => h i (by omega) hi')
      have hn := h n (by omega) (by omega)
      simp [sumTo, ht, hn]
      grind

def mul (p q : Nat → K) (d : Nat) : K :=
  sumTo (fun i => p i * q (d-i)) (d+1)

theorem leading_mul (p q : Nat → K) (m n : Nat)
    (hp : Degree p m) (hq : Degree q n) :
    mul p q (m+n) = p m * q n := by
  unfold mul
  have hs : sumTo (fun i => p i * q (m+n-i)) (m+n+1) = p m * q (m+n-m) := by
    apply sumTo_single _ _ m (by omega)
    intro i hi hine
    by_cases hm : m < i
    · have hz := hp.2 i hm
      simp [hz]
      grind
    · have hz := hq.2 (m+n-i) (by omega)
      simp [hz]
      grind
  simpa using hs

theorem degree_mul (p q : Nat → K) (m n : Nat)
    (hp : Degree p m) (hq : Degree q n) : Degree (mul p q) (m+n) := by
  refine ⟨?_, ?_⟩
  · rw [leading_mul p q m n hp hq]
    have h1 := hp.1
    have h2 := hq.1
    grind
  · intro d hd
    unfold mul
    apply sumTo_zero
    intro i hi
    by_cases hm : m < i
    · have hz := hp.2 i hm
      simp [hz]
      grind
    · have hz := hq.2 (d-i) (by omega)
      simp [hz]
      grind

theorem degree_scale (p : Nat → K) (m : Nat) (a : K)
    (hp : Degree p m) (ha : a ≠ 0) : Degree (fun i => a * p i) m := by
  refine ⟨?_, ?_⟩
  · have hn := hp.1
    grind
  · intro d hd
    have hz := hp.2 d hd
    grind

theorem degree_add_lower (p q : Nat → K) (m : Nat)
    (hp : Degree p m) (hq : ∀ d, m ≤ d → q d = 0) :
    Degree (fun i => p i + q i) m := by
  refine ⟨?_, ?_⟩
  · have hz := hq m (by omega)
    have hn := hp.1
    grind
  · intro d hd
    have h1 := hp.2 d hd
    have h2 := hq d (by omega)
    grind

-- A finite collection in strictly descending certified degree order.
def Desc : List (Nat × (Nat → K)) → Prop
  | [] => True
  | p :: ps => Degree p.2 p.1 ∧ (∀ q ∈ ps, q.1 < p.1) ∧ Desc ps

def combo : List K → List (Nat × (Nat → K)) → Nat → K
  | c :: cs, p :: ps, d => c * p.2 d + combo cs ps d
  | _, _, _ => 0

theorem combo_vanish (cs : List K) (ps : List (Nat × (Nat → K))) (d : Nat)
    (h : ∀ p ∈ ps, p.2 d = 0) : combo cs ps d = 0 := by
  induction ps generalizing cs with
  | nil => cases cs <;> rfl
  | cons p ps ih =>
    cases cs with
    | nil => rfl
    | cons c cs =>
      have hp := h p (by simp)
      have ht : ∀ q ∈ ps, q.2 d = 0 := by
        intro q hq
        exact h q (by simp [hq])
      simp [combo, hp, ih cs ht]
      grind

theorem desc_cert (ps : List (Nat × (Nat → K))) (h : Desc ps) :
    ∀ p ∈ ps, Degree p.2 p.1 := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact h.1
    · exact ih h.2.2 q hq

theorem distinct_degree_independent (cs : List K) (ps : List (Nat × (Nat → K)))
    (h : Desc ps) (hlen : cs.length = ps.length)
    (hz : ∀ d, combo cs ps d = 0) : ∀ c ∈ cs, c = 0 := by
  induction ps generalizing cs with
  | nil =>
    have he : cs = [] := List.length_eq_zero_iff.mp (by simpa using hlen)
    simp [he]
  | cons p ps ih =>
    cases cs with
    | nil => simp at hlen
    | cons c cs =>
      have hv : ∀ q ∈ ps, q.2 p.1 = 0 := by
        intro q hq
        exact (desc_cert ps h.2.2 q hq).2 p.1 (h.2.1 q hq)
      have ht := combo_vanish cs ps p.1 hv
      have hc : c = 0 := by
        have he := hz p.1
        simp [combo, ht] at he
        have hn := h.1.1
        grind
      have htail : ∀ d, combo cs ps d = 0 := by
        intro d
        have he := hz d
        simp [combo, hc] at he
        grind
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact hc
      · exact ih cs h.2.2 (by simpa using hlen) htail b hb

-- A descending block of polynomials of higher degree concatenates with
-- a lower block without losing independence. This is the two-arm argument.
theorem desc_append (hi lo : List (Nat × (Nat → K)))
    (hh : Desc hi) (hl : Desc lo)
    (sep : ∀ p ∈ hi, ∀ q ∈ lo, q.1 < p.1) : Desc (hi ++ lo) := by
  induction hi with
  | nil => exact hl
  | cons p ps ih =>
    change Degree p.2 p.1 ∧ (∀ q ∈ ps ++ lo, q.1 < p.1) ∧ Desc (ps ++ lo)
    refine ⟨hh.1, ?_, ?_⟩
    · intro q hq
      rcases List.mem_append.mp hq with hq | hq
      · exact hh.2.1 q hq
      · exact sep p (by simp) q hq
    · apply ih hh.2.2
      intro r hr q hq
      exact sep r (by simp [hr]) q hq

-- A row of p independent coefficient polynomials and a column of q-1
-- new, higher-degree polynomials give p+q-1 independent directions.
theorem two_arm_rank (hi lo : List (Nat × (Nat → K))) (cs : List K)
    (p q : Nat) (hq : 0 < q)
    (hh : Desc hi) (hl : Desc lo)
    (hhi : hi.length = q - 1) (hlo : lo.length = p)
    (sep : ∀ a ∈ hi, ∀ b ∈ lo, b.1 < a.1)
    (hlen : cs.length = p + q - 1)
    (hz : ∀ d, combo cs (hi ++ lo) d = 0) : ∀ c ∈ cs, c = 0 := by
  apply distinct_degree_independent cs (hi ++ lo) (desc_append hi lo hh hl sep)
  · simp [hhi, hlo, hlen]
    omega
  · exact hz

-- For the exact highest-effective-moment pencil, the moment derivative
-- of P_n in P_j can be nonzero only if n+j >= K+p. All affected
-- below-top rows in the selected terminal block therefore mix only
-- with degrees > p. At the top, the only potentially external row is p.
theorem below_top_stays_selected (top p n j : Nat)
    (hn : n < top) (hdeg : top + p ≤ n + j) : p < j := by omega

theorem top_external_unique (top p j : Nat)
    (hdeg : top + p ≤ top + j) (hout : j ≤ p) : j = p := by omega

theorem above_pencil_stays_selected (top p n j d : Nat)
    (hn : n ≤ top) (hd : top + p < d) (hdeg : d ≤ n + j) : p < j := by omega

theorem omitted_poly_unchanged (top p n j : Nat)
    (hp : p < top) (hn : n ≤ p) (hj : j < n) : n + j < top + p := by omega

#print axioms leading_mul
#print axioms degree_mul
#print axioms degree_scale
#print axioms degree_add_lower
#print axioms distinct_degree_independent
#print axioms desc_append
#print axioms two_arm_rank
#print axioms below_top_stays_selected
#print axioms top_external_unique
#print axioms above_pencil_stays_selected
#print axioms omitted_poly_unchanged
end DPVMomentRank59
