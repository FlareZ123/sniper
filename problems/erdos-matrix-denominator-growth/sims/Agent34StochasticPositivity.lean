import Std

/-!
Arbitrary finite stochastic matrices: common row mass, oscillation contraction,
and the positivity estimate used by the counting construction.
Only Std is imported.  Extrema are supplied by attaining indices and explicit
global bounds; no finite numerical examples or additional axioms are used.
-/

namespace Agent34Stochastic

open Lean.Grind

def finiteSum {K : Type} [Field K] : (n : Nat) → (Fin n → K) → K
  | 0, _ => 0
  | n+1, f => f 0 + finiteSum n (fun i => f i.succ)

def dot {K : Type} [Field K] (n : Nat) (a u : Fin n → K) : K :=
  finiteSum n (fun j => a j * u j)

def applyMatrix {K : Type} [Field K] (n : Nat)
    (P : Fin n → Fin n → K) (u : Fin n → K) : Fin n → K :=
  fun i => dot n (P i) u

theorem finiteSum_add {K : Type} [Field K] (n : Nat) (a b : Fin n → K) :
    finiteSum n (fun j => a j+b j) = finiteSum n a + finiteSum n b := by
  induction n with
  | zero => simp [finiteSum, AddCommMonoid.zero_add]
  | succ n ih =>
      simp only [finiteSum, ih]
      grind

theorem finiteSum_sub {K : Type} [Field K] (n : Nat) (a b : Fin n → K) :
    finiteSum n (fun j => a j-b j) = finiteSum n a - finiteSum n b := by
  induction n with
  | zero => simp [finiteSum, AddCommGroup.sub_self]
  | succ n ih =>
      simp only [finiteSum, ih]
      grind

theorem finiteSum_mul_const {K : Type} [Field K] (n : Nat) (a : Fin n → K) (c : K) :
    finiteSum n (fun j => a j*c) = finiteSum n a * c := by
  induction n with
  | zero => simp [finiteSum, Semiring.zero_mul]
  | succ n ih =>
      simp only [finiteSum, ih]
      grind

theorem dot_sub {K : Type} [Field K] (n : Nat) (a b u : Fin n → K) :
    dot n (fun j => a j-b j) u = dot n a u - dot n b u := by
  unfold dot
  have heq : (fun j => (a j-b j)*u j) = (fun j => a j*u j-b j*u j) := by
    funext j
    grind
  rw [heq,finiteSum_sub]

section Ordered

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

theorem finiteSum_mono (n : Nat) (a b : Fin n → K) (h : ∀ j, a j ≤ b j) :
    finiteSum n a ≤ finiteSum n b := by
  induction n with
  | zero => exact Std.le_refl _
  | succ n ih =>
      have h0 := h 0
      have hs := ih (fun i => a i.succ) (fun i => b i.succ) (fun i => h i.succ)
      change a 0 + finiteSum n _ ≤ b 0 + finiteSum n _
      grind

theorem dot_bounds (n : Nat) (a u : Fin n → K) (lo hi : K)
    (ha : ∀ j, 0 ≤ a j) (hu : ∀ j, lo ≤ u j ∧ u j ≤ hi) :
    finiteSum n a * lo ≤ dot n a u ∧ dot n a u ≤ finiteSum n a * hi := by
  have hl := finiteSum_mono n (fun j => a j*lo) (fun j => a j*u j)
    (fun j => OrderedRing.mul_le_mul_of_nonneg_left (hu j).1 (ha j))
  have hh := finiteSum_mono n (fun j => a j*u j) (fun j => a j*hi)
    (fun j => OrderedRing.mul_le_mul_of_nonneg_left (hu j).2 (ha j))
  rw [finiteSum_mul_const] at hl hh
  exact ⟨hl,hh⟩

/-- A single common-mass witness gives the pairwise Dobrushin estimate.
The mass hypothesis `5 ≤ 6*sum q` is exactly `sum q ≥ 5/6`.
The conclusion is the denominator-cleared form of difference ≤ (hi-lo)/6. -/
theorem common_mass_contraction (n : Nat) (a b q u : Fin n → K) (lo hi : K)
    (ha : finiteSum n a = 1) (hb : finiteSum n b = 1)
    (hqa : ∀ j, q j ≤ a j) (hqb : ∀ j, q j ≤ b j)
    (hmass : 5 ≤ 6*finiteSum n q)
    (hu : ∀ j, lo ≤ u j ∧ u j ≤ hi) (hlohi : lo ≤ hi) :
    6*(dot n a u-dot n b u) ≤ hi-lo := by
  have hna (j) : 0 ≤ a j-q j := by have := hqa j; grind
  have hnb (j) : 0 ≤ b j-q j := by have := hqb j; grind
  have hboundsA := dot_bounds n (fun j => a j-q j) u lo hi hna hu
  have hboundsB := dot_bounds n (fun j => b j-q j) u lo hi hnb hu
  rw [finiteSum_sub, ha, dot_sub] at hboundsA
  rw [finiteSum_sub, hb, dot_sub] at hboundsB
  have hdiff : dot n a u-dot n b u ≤ (1-finiteSum n q)*(hi-lo) := by grind
  have hsmall : 6*(1-finiteSum n q) ≤ 1 := by grind
  have hosc : 0 ≤ hi-lo := by grind
  have hscaled := OrderedRing.mul_le_mul_of_nonneg_left hdiff
    (OrderedRing.ofNat_nonneg (R := K) 6)
  have hmassScaled := OrderedRing.mul_le_mul_of_nonneg_right hsmall hosc
  grind

def Stochastic (n : Nat) (P : Fin n → Fin n → K) : Prop :=
  ∀ i, (∀ j, 0 ≤ P i j) ∧ finiteSum n (P i) = 1

def CommonMass (n : Nat) (P : Fin n → Fin n → K) : Prop :=
  ∀ i k, ∃ q : Fin n → K,
    (∀ j, 0 ≤ q j ∧ q j ≤ P i j ∧ q j ≤ P k j) ∧
    5 ≤ 6*finiteSum n q

def Extrema (n : Nat) (u : Fin n → K) (imin imax : Fin n) : Prop :=
  ∀ j, u imin ≤ u j ∧ u j ≤ u imax

def oscillation (n : Nat) (u : Fin n → K) (imin imax : Fin n) : K := u imax-u imin

theorem exists_minimum (n : Nat) (hn : 0 < n) (u : Fin n → K) :
    ∃ imin : Fin n, ∀ j, u imin ≤ u j := by
  induction n with
  | zero => omega
  | succ n ih =>
      by_cases hn0 : n = 0
      · subst n
        refine ⟨0,?_⟩
        intro j
        have hj : j = 0 := by apply Fin.ext; omega
        rw [hj]
        exact Std.le_refl _
      · obtain ⟨k,hk⟩ := ih (by omega) (fun j => u j.succ)
        by_cases hzero : u 0 ≤ u k.succ
        · refine ⟨0,?_⟩
          intro j
          refine Fin.cases (Std.le_refl _) (fun j => ?_) j
          have := hk j
          grind
        · refine ⟨k.succ,?_⟩
          intro j
          refine Fin.cases ?_ hk j
          grind

theorem exists_extrema (n : Nat) (hn : 0 < n) (u : Fin n → K) :
    ∃ imin imax : Fin n, Extrema n u imin imax := by
  obtain ⟨imin,hmin⟩ := exists_minimum n hn u
  obtain ⟨imax,hmax⟩ := exists_minimum n hn (fun j => -u j)
  refine ⟨imin,imax,?_⟩
  intro j
  have hl := hmin j
  have hh := hmax j
  exact ⟨hl,by grind⟩

theorem matrix_pairwise_contraction (n : Nat) (P : Fin n → Fin n → K)
    (u : Fin n → K) (hP : Stochastic n P) (hcommon : CommonMass n P)
    (imin imax : Fin n) (hu : Extrema n u imin imax) (i k : Fin n) :
    6*(applyMatrix n P u i-applyMatrix n P u k) ≤ oscillation n u imin imax := by
  obtain ⟨q,hq,hmass⟩ := hcommon i k
  exact common_mass_contraction n (P i) (P k) q u (u imin) (u imax)
    (hP i).2 (hP k).2 (fun j => (hq j).2.1) (fun j => (hq j).2.2)
    hmass hu (hu imin).2

theorem matrix_oscillation_contraction (n : Nat) (P : Fin n → Fin n → K)
    (u : Fin n → K) (hP : Stochastic n P) (hcommon : CommonMass n P)
    (umin umax pmin pmax : Fin n) (hu : Extrema n u umin umax)
    (_hPu : Extrema n (applyMatrix n P u) pmin pmax) :
    6*oscillation n (applyMatrix n P u) pmin pmax ≤ oscillation n u umin umax :=
  matrix_pairwise_contraction n P u hP hcommon umin umax hu pmax pmin

theorem matrix_oscillation_le_sixth (n : Nat) (P : Fin n → Fin n → K)
    (u : Fin n → K) (hP : Stochastic n P) (hcommon : CommonMass n P)
    (umin umax pmin pmax : Fin n) (hu : Extrema n u umin umax)
    (hPu : Extrema n (applyMatrix n P u) pmin pmax) :
    oscillation n (applyMatrix n P u) pmin pmax ≤ oscillation n u umin umax / 6 := by
  have h := matrix_oscillation_contraction n P u hP hcommon umin umax pmin pmax hu hPu
  rw [Field.div_eq_mul_inv]
  apply (Field.IsOrdered.le_mul_inv_iff_mul_le _ _ (by grind : (0 : K) < 6)).mpr
  grind

/-- The complete finite-matrix bridge, before substituting the numerical c bounds. -/
theorem stochastic_system_lower_bound (n : Nat) (P : Fin n → Fin n → K)
    (u c : Fin n → K) (hP : Stochastic n P) (hcommon : CommonMass n P)
    (imin imax : Fin n) (hu : Extrema n u imin imax)
    (hsystem : ∀ i, u i+applyMatrix n P u i = c i)
    (a b : K) (hc : ∀ i, a ≤ c i ∧ c i ≤ b) :
    ∀ i, 11*a-6*b ≤ 10*u i := by
  have hcontract := matrix_pairwise_contraction n P u hP hcommon imin imax hu imin imax
  have hmin := hsystem imin
  have hmax := hsystem imax
  have hcmin := hc imin
  have hcmax := hc imax
  have hoscu : 5*(u imax-u imin) ≤ 6*(b-a) := by
    unfold oscillation at hcontract
    grind
  have hpumin := dot_bounds n (P imin) u (u imin) (u imax) (hP imin).1 hu
  rw [(hP imin).2, Semiring.one_mul, Semiring.one_mul] at hpumin
  change u imin ≤ applyMatrix n P u imin ∧ applyMatrix n P u imin ≤ u imax at hpumin
  intro i
  have hui := hu i
  grind

theorem lower_bound_of_positive_product {d x : K} (hd : 0 < d) (h : 1 ≤ d*x) :
    1/d ≤ x := by
  have hd0 : d ≠ 0 := by grind
  have hinv : 0 < d⁻¹ := Field.IsOrdered.inv_pos_iff.mpr hd
  have hh := OrderedRing.mul_le_mul_of_nonneg_left h (Std.le_of_lt hinv)
  calc
    1/d = d⁻¹ := by rw [Field.div_eq_mul_inv,Semiring.one_mul]
    _ ≤ d⁻¹*(d*x) := by simpa only [Semiring.mul_one] using hh
    _ = x := by rw [← Semiring.mul_assoc,Field.inv_mul_cancel hd0,Semiring.one_mul]

/-- Unbounded positivity theorem for the counting construction.  `m` may be
any positive field element; its application to a positive integer order is a
special case.  P and u are actual finite matrices and vectors. -/
theorem stochastic_system_positive (n : Nat) (P : Fin n → Fin n → K)
    (u c : Fin n → K) (hP : Stochastic n P) (hcommon : CommonMass n P)
    (imin imax : Fin n) (hu : Extrema n u imin imax)
    (hsystem : ∀ i, u i+applyMatrix n P u i = c i)
    (m : K) (hm : 0 < m)
    (hc : ∀ i, 1/(45*m) ≤ c i ∧ c i ≤ 1/(25*m)) :
    ∀ i, 1/(2250*m) ≤ u i ∧ 0 < u i := by
  have hgeneric := stochastic_system_lower_bound n P u c hP hcommon imin imax hu
    hsystem (1/(45*m)) (1/(25*m)) hc
  have h45 : 0 < 45*m := by
    exact OrderedRing.mul_pos (by grind) hm
  have h25 : 0 < 25*m := by
    exact OrderedRing.mul_pos (by grind) hm
  have h225 : 0 < 225*m := by
    exact OrderedRing.mul_pos (by grind) hm
  have h2250 : 0 < 2250*m := by
    exact OrderedRing.mul_pos (by grind) hm
  have heq45 : (1/(45*m))*(45*m) = 1 := Field.div_mul_cancel (by grind)
  have heq25 : (1/(25*m))*(25*m) = 1 := Field.div_mul_cancel (by grind)
  intro i
  have hi := hgeneric i
  have hscaled := OrderedRing.mul_le_mul_of_nonneg_left hi (Std.le_of_lt h225)
  have hprod : 1 ≤ (2250*m)*u i := by grind
  have hlower := lower_bound_of_positive_product h2250 hprod
  have hinv : 0 < (2250*m)⁻¹ := Field.IsOrdered.inv_pos_iff.mpr h2250
  have hfrac : 0 < 1/(2250*m) := by
    simpa only [Field.div_eq_mul_inv,Semiring.one_mul] using hinv
  exact ⟨hlower,by grind⟩

/-- Main positivity statement with the extremal indices constructed inside
the proof, valid for every nonempty finite stochastic matrix. -/
theorem stochastic_system_positive_finite (n : Nat) (hn : 0 < n)
    (P : Fin n → Fin n → K) (u c : Fin n → K)
    (hP : Stochastic n P) (hcommon : CommonMass n P)
    (hsystem : ∀ i, u i+applyMatrix n P u i = c i)
    (m : K) (hm : 0 < m)
    (hc : ∀ i, 1/(45*m) ≤ c i ∧ c i ≤ 1/(25*m)) :
    ∀ i, 1/(2250*m) ≤ u i ∧ 0 < u i := by
  obtain ⟨imin,imax,hu⟩ := exists_extrema n hn u
  exact stochastic_system_positive n P u c hP hcommon imin imax hu hsystem m hm hc

end Ordered

end Agent34Stochastic

#print axioms Agent34Stochastic.common_mass_contraction
#print axioms Agent34Stochastic.matrix_oscillation_contraction
#print axioms Agent34Stochastic.matrix_oscillation_le_sixth
#print axioms Agent34Stochastic.exists_extrema
#print axioms Agent34Stochastic.stochastic_system_lower_bound
#print axioms Agent34Stochastic.stochastic_system_positive
#print axioms Agent34Stochastic.stochastic_system_positive_finite
#check Agent34Stochastic.stochastic_system_positive_finite
