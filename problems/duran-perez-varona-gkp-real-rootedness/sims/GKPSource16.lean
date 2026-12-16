import Std

namespace GKPSource16

-- Literal arXiv v1 parameters: u=-3/2, v=1/2, P(t)=(t-4)^2.
-- At x=-1-w the source operator is R=2w(1+w)D+(2+3w).
-- These are ALL its polynomial coefficient updates, not just a truncation.
def Coeff := Nat → Int

def R (a : Coeff) : Coeff
  | 0 => 2*a 0
  | k+1 => (2*(Int.ofNat k)+4)*a (k+1)+(2*(Int.ofNat k)+3)*a k

def initial : Coeff := fun k => if k = 0 then 1 else 0

def power : Nat → Coeff
  | 0 => initial
  | m+1 => R (power m)

-- n=m+2: q_n(-1-w)=R^(m+2)1-8 R^(m+1)1+16 R^m1.
def source (m : Nat) : Coeff := fun k =>
  power (m+2) k - 8*power (m+1) k + 16*power m k

theorem source_next (m k : Nat) : source (m+1) k = R (source m) k := by
  change R (power (m+2)) k - 8*R (power (m+1)) k + 16*R (power m) k = _
  cases k <;> simp only [R, source] <;> grind

theorem base_jet : source 0 0 = 4 ∧ source 0 1 = -6 ∧ source 0 2 = 15 := by decide

theorem jet_next (m : Nat) :
    source (m+1) 0 = 2*source m 0 ∧
    source (m+1) 1 = 4*source m 1 + 3*source m 0 ∧
    source (m+1) 2 = 6*source m 2 + 5*source m 1 := by
  rw [source_next, source_next, source_next]
  exact ⟨rfl,rfl,rfl⟩

theorem jet_invariant (m : Nat) :
    0 < source m 0 ∧ 2*source m 1 = -3*source m 0 ∧
    3*source m 0 ≤ source m 2 := by
  induction m with
  | zero => have h := base_jet; omega
  | succ m ih =>
    obtain ⟨h0,h1,h2⟩ := jet_next m
    omega

-- F(0)>0 and the necessary real-rooted Laguerre inequality is violated:
-- F'(0)^2 - F(0)F''(0) = a_1^2 - 2 a_0 a_2 < 0.
theorem laguerre_negative (m : Nat) :
    source m 1 * source m 1 - 2*source m 0*source m 2 < 0 := by
  obtain ⟨h0,h1,h2⟩ := jet_invariant m
  have h3 := Int.mul_le_mul_of_nonneg_left h2 (show 0 ≤ source m 0 by omega)
  have h4 := Int.mul_pos h0 h0
  have h5 : 4*(source m 1*source m 1) = 9*(source m 0*source m 0) := by grind
  grind

-- Every printed test point is odd; t=4 is excluded from neither lattice test.
def P (t : Int) : Int := (t-4)*(t-4)

theorem printed_nonvanishing (l : Nat) :
    P (-1-2*(Int.ofNat l)) ≠ 0 ∧ P (1+2*(Int.ofNat l)) ≠ 0 := by
  have h1 : -1-2*(Int.ofNat l)-4 ≠ 0 := by omega
  have h2 : 1+2*(Int.ofNat l)-4 ≠ 0 := by omega
  unfold P
  grind

theorem correct_lattice_missing : P 4 = 0 := by decide

theorem parameters_admissible : (1/2 : Rat) + (-3/2 : Rat) < 0 := by grind

theorem source_counterexample_certificate (m l : Nat) :
    P (-1-2*(Int.ofNat l)) ≠ 0 ∧ P (1+2*(Int.ofNat l)) ≠ 0 ∧
    0 < source m 0 ∧ source m 1*source m 1 - 2*source m 0*source m 2 < 0 := by
  obtain ⟨h0,h1⟩ := printed_nonvanishing l
  exact ⟨h0,h1,(jet_invariant m).1,laguerre_negative m⟩

-- Finite polynomial support and positive leading coefficient, every degree.
theorem power_support (m k : Nat) (hk : m < k) : power m k = 0 := by
  induction m generalizing k with
  | zero => simp [power, initial, show k ≠ 0 by omega]
  | succ m ih =>
    cases k with
    | zero => omega
    | succ k =>
      have h1 := ih (k+1) (by omega)
      have h2 := ih k (by omega)
      simp only [power, R, h1, h2]
      grind

theorem power_leading (m : Nat) : 0 < power m m := by
  induction m with
  | zero => decide
  | succ m ih =>
    have hz := power_support m (m+1) (by omega)
    simp only [power, R, hz, Int.mul_zero, Int.zero_add]
    exact Int.mul_pos (by have h : 0 ≤ Int.ofNat m := Int.natCast_nonneg m; omega) ih

theorem source_degree (m : Nat) :
    0 < source m (m+2) ∧ ∀ k, m+2 < k → source m k = 0 := by
  constructor
  · have h0 := power_support m (m+2) (by omega)
    have h1 := power_support (m+1) (m+2) (by omega)
    have h2 := power_leading (m+2)
    unfold source
    grind
  · intro k hk
    have h0 := power_support m k (by omega)
    have h1 := power_support (m+1) k (by omega)
    have h2 := power_support (m+2) k hk
    unfold source
    grind

-- A universal algebraic proof of the real-linear-factor obstruction.
-- No specific construction of the real numbers is required: the theorem
-- holds in EVERY linearly ordered commutative ring, including the reals.
open Lean.Grind Std
attribute [local instance] Lean.Grind.Semiring.natCast Lean.Grind.Ring.intCast

section Ordered
variable {A : Type} [CommRing A] [LE A] [LT A] [LawfulOrderLT A]
  [IsLinearOrder A] [OrderedRing A]

-- All coefficients of c * product (x-r_i), recursively.
def factorCoeff (c : A) : List A → Nat → A
  | [], k => if k = 0 then c else 0
  | r :: rs, 0 => -r * factorCoeff c rs 0
  | r :: rs, k+1 => factorCoeff c rs k - r * factorCoeff c rs (k+1)

def lag (a0 a1 a2 : A) : A := a1^2 - 2*a0*a2

omit [LE A] [LT A] [LawfulOrderLT A] [IsLinearOrder A] [OrderedRing A] in
theorem lag_linear_step (r a0 a1 a2 : A) :
    lag (-r*a0) (a0-r*a1) (a1-r*a2) = a0^2+r^2*lag a0 a1 a2 := by
  unfold lag
  grind

theorem factored_lag_nonneg (c : A) (rs : List A) :
    0 ≤ lag (factorCoeff c rs 0) (factorCoeff c rs 1) (factorCoeff c rs 2) := by
  induction rs with
  | nil => simp [factorCoeff, lag] <;> grind
  | cons r rs ih =>
    simp only [factorCoeff]
    rw [lag_linear_step]
    have h0 : 0 ≤ (factorCoeff c rs 0)^2 := OrderedRing.sq_nonneg
    have hr : 0 ≤ r^2 := OrderedRing.sq_nonneg
    have hm := OrderedRing.mul_nonneg hr ih
    grind

-- The exact source polynomial cannot factor into linear factors over ANY
-- ordered commutative ring (not merely over the rational numbers).
theorem source_no_real_linear_factorization (m : Nat) :
    ¬ ∃ (c : A) (rs : List A), ∀ k, factorCoeff c rs k = (source m k : A) := by
  intro ⟨c,rs,h⟩
  have hp := factored_lag_nonneg c rs
  rw [h 0, h 1, h 2] at hp
  have hn := laguerre_negative m
  have hc : ((source m 1 * source m 1 - 2*source m 0*source m 2 : Int) : A) < 0 := by
    exact OrderedRing.neg_intCast_of_neg _ hn
  unfold lag at hp
  simp only [Ring.intCast_sub, Ring.intCast_mul] at hc
  grind
end Ordered

#print axioms source_next
#print axioms base_jet
#print axioms jet_next
#print axioms jet_invariant
#print axioms laguerre_negative
#print axioms printed_nonvanishing
#print axioms correct_lattice_missing
#print axioms parameters_admissible
#print axioms source_counterexample_certificate
#print axioms power_support
#print axioms power_leading
#print axioms source_degree
#print axioms lag_linear_step
#print axioms factored_lag_nonneg
#print axioms source_no_real_linear_factorization
end GKPSource16
