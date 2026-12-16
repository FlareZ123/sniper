import Std

/-!
Unbounded arithmetic core of Agent91's prime-saturation theorem.

This file does NOT assume the desired graph-connectivity conclusion.  It
proves the rough-label multiplicity obstruction from incidence counts and
factorial divisibility, then the fiber/arc obstruction on a whole arithmetic
progression.  The graph-to-atom reduction, orbit-size divisibility N | κ!,
independence of label fibers, and the arc-orbit count remain explicit
mathematical bridges in the manuscript.  No finite graph search is used.

All variables are natural numbers. `fact` is the ordinary factorial.
The progression theorem applies to every p >= 2 once its displayed count
hypotheses hold; primality is needed upstream to identify the atom factor k=p.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 1000000

namespace PrimeSaturation91

def fact : Nat → Nat
  | 0 => 1
  | k + 1 => (k + 1) * fact k

theorem factorial_recursion : fact 0 = 1 ∧ ∀ k : Nat, fact (k + 1) = (k + 1) * fact k := by
  exact ⟨rfl, fun _ => rfl⟩

theorem divides_factorial : ∀ k b : Nat, 1 ≤ b → b ≤ k → b ∣ fact k := by
  intro k
  induction k with
  | zero => intro b hb hbk; omega
  | succ k ih =>
    intro b hb hbk
    by_cases h : b = k + 1
    · subst b
      exact ⟨fact k, rfl⟩
    · have hbk' : b ≤ k := by omega
      have hd := ih b hb hbk'
      exact Nat.dvd_mul_left_of_dvd hd (k + 1)

/-- One plus a multiple of M is coprime to every divisor of M. -/
theorem gcd_progression {t M n F : Nat} (hT : t = 1 + n * M) (hFM : F ∣ M) :
    Nat.gcd t F = 1 := by
  apply Nat.gcd_eq_one_iff.mpr
  intro c hct hcF
  have hcM := Nat.dvd_trans hcF hFM
  have hcnM := Nat.dvd_mul_left_of_dvd hcM n
  have hd := Nat.dvd_sub hct hcnM
  have heq : t - n * M = 1 := by omega
  exact Nat.eq_one_of_dvd_one (heq ▸ hd)

/-- It suffices that each positive integer up to k divides M; M need not
contain the full factorial as a divisor. -/
theorem factorial_coprime_progression (t M n : Nat) (hT : t = 1 + n * M) :
    ∀ k : Nat, (∀ j : Nat, 1 ≤ j → j ≤ k → j ∣ M) → Nat.gcd t (fact k) = 1 := by
  intro k
  induction k with
  | zero => intro h; simp [fact]
  | succ k ih =>
    intro hd
    have hg : Nat.gcd t (k + 1) = 1 := gcd_progression hT (hd (k + 1) (by omega) (by omega))
    have ht : Nat.gcd t (fact k) = 1 := ih (fun j hj hjk => hd j hj (by omega))
    change Nat.gcd t ((k + 1) * fact k) = 1
    rw [Nat.gcd_mul_right_right_of_gcd_eq_one hg, ht]

/-- Label-incidence counts with rough boundary degree force one occurring
label through every boundary vertex. The finite-group input is N | F. -/
theorem rough_label_singleton {κ b N s μ t F : Nat}
    (hinc : κ * s = b * N) (hbF : b ∣ F) (hNF : N ∣ F)
    (hpop : t = s * μ) (hg : Nat.gcd t F = 1) : s = 1 := by
  have hsBN : s ∣ b * N := by
    rw [← hinc]
    exact Nat.dvd_mul_left s κ
  have hsFF : s ∣ F * F := Nat.dvd_trans hsBN (Nat.mul_dvd_mul hbF hNF)
  have hst : s ∣ t := ⟨μ, hpop⟩
  have hsg := Nat.dvd_gcd hst hsFF
  have hg2 : Nat.gcd t (F * F) = 1 := by
    rw [Nat.gcd_mul_right_right_of_gcd_eq_one hg, hg]
  exact Nat.eq_one_of_dvd_one (hg2 ▸ hsg)

theorem rough_label_fiber_identities {κ b N s μ t a F : Nat}
    (hinc : κ * s = b * N) (hbF : b ∣ F) (hNF : N ∣ F)
    (hpop : t = s * μ) (ha : a = N * μ) (hg : Nat.gcd t F = 1) :
    s = 1 ∧ μ = t ∧ κ = b * N ∧ a = N * t := by
  have hs := rough_label_singleton hinc hbF hNF hpop hg
  have hm : μ = t := by simpa [hs] using hpop.symm
  refine ⟨hs, hm, ?_, ?_⟩
  · simpa [hs] using hinc
  · simpa [hm] using ha

/-- Independent equal-size fibers force at least p+1 fibers when b<t. -/
theorem fiber_degree_gap {p t b r f : Nat} (hp : 1 ≤ p) (hbt : b < t)
    (hdegree : r + b = p * t) (hcapacity : r ≤ (f - 1) * t) : p + 1 ≤ f := by
  apply Classical.byContradiction
  intro hno
  have hfp : f ≤ p := by omega
  have hmul : (f - 1) * t ≤ (p - 1) * t :=
    Nat.mul_le_mul_right t (Nat.sub_le_sub_right hfp 1)
  have heq : (p - 1) * t + t = p * t := by
    calc
      (p - 1) * t + t = ((p - 1) + 1) * t := by rw [Nat.add_mul, Nat.one_mul]
      _ = p * t := by rw [Nat.sub_add_cancel hp]
  have hlt : (p - 1) * t + b < (p - 1) * t + t := Nat.add_lt_add_left hbt _
  omega

theorem label_size_lt_prime {p κ b f : Nat} (hk : κ < p * (p + 1))
    (hcount : κ = b * f) (hf : p + 1 ≤ f) : b < p := by
  apply Classical.byContradiction
  intro hno
  have hpb : p ≤ b := by omega
  have hmul : p * (p + 1) ≤ b * f := Nat.mul_le_mul hpb hf
  omega

/-- The arithmetic-progression arc obstruction. No primality or cutoff is
needed in this scalar implication. -/
theorem progression_no_arc {p b t r M n m : Nat}
    (hb : 1 ≤ b) (hbp : b < p) (ht : 1 < t)
    (hT : t = 1 + n * M) (hmM : m ∣ M)
    (hdegree : r + b = p * t) (hmr : m ∣ r) (hcapacity : r ≤ m * t) : False := by
  have hpt : p * t = p + p * n * M := by
    rw [hT]
    simp [Nat.mul_add, Nat.mul_assoc]
  have hmX : m ∣ p * n * M := Nat.dvd_mul_left_of_dvd hmM (p * n)
  have hd := Nat.dvd_sub hmr hmX
  have heq : r - p * n * M = p - b := by omega
  have hdiff : m ∣ p - b := heq ▸ hd
  have hml : m ≤ p - b := Nat.le_of_dvd (by omega) hdiff
  have hmul : m * t ≤ (p - b) * t := Nat.mul_le_mul_right t hml
  have hbt : b < b * t := by
    have hh := Nat.mul_lt_mul_of_pos_left ht (show 0 < b by omega)
    simpa [Nat.mul_one] using hh
  have hsplit : (p - b) * t + b * t = p * t := by
    calc
      (p - b) * t + b * t = ((p - b) + b) * t := by rw [Nat.add_mul]
      _ = p * t := by rw [Nat.sub_add_cancel (Nat.le_of_lt hbp)]
  omega

theorem progression_above_bound {K M n t : Nat} (hK : 1 ≤ K) (hM : 0 < M)
    (hn : 1 ≤ n) (hKM : 2 * K ∣ M) (hT : t = 1 + n * M) : K < t ∧ 1 < t := by
  have hlarge : 2 * K ≤ M := Nat.le_of_dvd hM hKM
  have hmult : M ≤ n * M := by simpa using Nat.mul_le_mul_right M hn
  omega

/-- The complete unbounded arithmetic contradiction used in the sharp
p(p+1) lower bound. Inputs are exact incidence and orbit consequences;
there is no graph-connectivity conclusion among the assumptions. -/
theorem uniform_saturation_arithmetic
    (p κ b N s μ t r M n ε ell : Nat)
    (hp : 2 ≤ p) (hk : κ < p * (p + 1)) (hb : 1 ≤ b) (hbk : b ≤ κ)
    (hinc : κ * s = b * N) (hNF : N ∣ fact κ) (hpop : t = s * μ)
    (hM : 0 < M) (hn : 1 ≤ n) (hT : t = 1 + n * M)
    (hmultiples : ∀ j : Nat, 1 ≤ j → j < p * (p + 1) → 2 * j ∣ M)
    (hdegree : r + b = p * t) (hfibers : r ≤ (N - 1) * t)
    (he : ε = 1 ∨ ε = 2) (hell : 1 ≤ ell) (hellN : ell < N)
    (harc : ε * ell ∣ r) (hcap : r ≤ (ε * ell) * t) : False := by
  let K := p * (p + 1) - 1
  have hpp : 2 ≤ p * (p + 1) := by
    have hh := Nat.mul_le_mul hp (show 1 ≤ p + 1 by omega)
    simpa using hh
  have hK : 1 ≤ K := by dsimp [K]; omega
  have hKp : K < p * (p + 1) := by dsimp [K]; omega
  have hKbound := progression_above_bound hK hM hn (hmultiples K hK hKp) hT
  have hkt : κ < t := by dsimp [K] at hKbound; omega
  have hdiv : ∀ j : Nat, 1 ≤ j → j ≤ κ → j ∣ M := by
    intro j hj hjk
    exact Nat.dvd_trans (Nat.dvd_mul_left j 2) (hmultiples j hj (by omega))
  have hg := factorial_coprime_progression t M n hT κ hdiv
  have hs := rough_label_singleton hinc (divides_factorial κ b hb hbk) hNF hpop hg
  have hkN : κ = b * N := by simpa [hs] using hinc
  have hNbig := fiber_degree_gap (show 1 ≤ p by omega) (show b < t by omega) hdegree hfibers
  have hsmall := label_size_lt_prime hk hkN hNbig
  have hNle : N ≤ κ := by
    have hh := Nat.mul_le_mul_right N hb
    simpa [hkN] using hh
  have hm2 : 2 * ell ∣ M := hmultiples ell hell (by omega)
  have hm : ε * ell ∣ M := by
    rcases he with he | he
    · subst ε
      simpa using Nat.dvd_trans (Nat.dvd_mul_left ell 2) hm2
    · subst ε
      exact hm2
  exact progression_no_arc hb hsmall hKbound.2 hT hm hdegree harc hcap

/-- Literal finite criteria for the three displayed new exact instances. -/
def arcExclusion (p t K : Nat) : Prop :=
  ∀ b : Nat, b ∈ List.range p → 1 ≤ b →
  ∀ ε : Nat, ε ∈ [1, 2] →
  ∀ ell : Nat, ell ∈ List.range (K + 1) → 1 ≤ ell → b * (ell + 1) ≤ K →
    ¬ (ε * ell ∣ p * t - b ∧ p * t - b ≤ (ε * ell) * t)

theorem degree215_arc_exclusion : arcExclusion 5 43 29 := by
  unfold arcExclusion
  decide +kernel

theorem degree11879_arc_exclusion : arcExclusion 7 1697 55 := by
  unfold arcExclusion
  decide +kernel

theorem degree36971_arc_exclusion : arcExclusion 11 3361 131 := by
  unfold arcExclusion
  decide +kernel

theorem literal_roughness : Nat.gcd 43 (fact 29) = 1 ∧
    Nat.gcd 1697 (fact 55) = 1 ∧ Nat.gcd 3361 (fact 131) = 1 := by
  decide +kernel

theorem literal_construction_parameters :
    5 * 43 = 215 ∧ 6 * (215 + 5) = 1320 ∧ 5 * (43 - 1) ≥ 6 * 5 ∧
    7 * 1697 = 11879 ∧ 11 * 3361 = 36971 := by
  decide +kernel

#print axioms factorial_recursion
#print axioms divides_factorial
#print axioms gcd_progression
#print axioms factorial_coprime_progression
#print axioms rough_label_singleton
#print axioms rough_label_fiber_identities
#print axioms fiber_degree_gap
#print axioms label_size_lt_prime
#print axioms progression_no_arc
#print axioms progression_above_bound
#print axioms uniform_saturation_arithmetic
#print axioms degree215_arc_exclusion
#print axioms degree11879_arc_exclusion
#print axioms degree36971_arc_exclusion
#print axioms literal_roughness
#print axioms literal_construction_parameters
end PrimeSaturation91
