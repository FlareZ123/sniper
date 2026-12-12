import Std
open Lean.Grind Std
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

namespace MengConstruction15

-- Exact inverse-table relation for a constant delay.
def pred (k j : Nat) := j-k
def forward (m k i : Nat) := min (i+k) (m-1)

theorem delay_legal (k j : Nat) (hk : 0 < k) (hj : 0 < j) : pred k j < j := by
  unfold pred
  omega

theorem delay_inverse (m k i j : Nat) (hj : j < m) :
    pred k j ≤ i ↔ j ≤ forward m k i := by
  unfold pred forward
  omega

-- Variable-grid construction: every index after i is excluded before its
-- first inverse-table endpoint. The actual grid inequalities are in prose.
theorem inverse_legal (T P : Nat → Nat) (n : Nat)
    (hforward : ∀ i, i<n → i<T i)
    (hinv : ∀ i j, i≤n → j≤n → (P j≤i ↔ j≤T i)) :
    ∀ j, 0<j → j≤n → P j<j := by
  intro j hj hjn
  have h := hforward (j-1) (by omega)
  have h2 := (hinv (j-1) j (by omega) hjn).mpr (by omega)
  omega

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- A finite truncation of the exact history recursion along arbitrary p.
def histSum (P : Nat → Nat) (x : Nat → R) (a : R) (i : Nat) : Nat → R
  | 0 => 0
  | H+1 => (if i=0 then 0 else x (i-1)) + a*histSum P x a (P i) H

theorem truncated_history_lower (P : Nat → Nat) (x A : Nat → R) (a l : R)
    (ha : 0≤a) (hl : 0≤l) (hA : ∀ i, 0≤A i)
    (h0 : A 0=0) (hP : P 0=0)
    (hrec : ∀ i, 0<i → l*A i=x (i-1)+a*l*A (P i)) :
    ∀ H i, histSum P x a i H ≤ l*A i := by
  intro H
  induction H with
  | zero =>
    intro i
    simp only [histSum]
    exact OrderedRing.mul_nonneg hl (hA i)
  | succ H ih =>
    intro i
    by_cases hz : i=0
    · subst i
      simp only [histSum, ite_true, hP, h0]
      have hp := ih 0
      rw [h0] at hp
      have hm := OrderedRing.mul_le_mul_of_nonneg_left hp ha
      grind
    · simp only [histSum, hz, ite_false]
      have hh := hrec i (by omega)
      have hm := OrderedRing.mul_le_mul_of_nonneg_left (ih (P i)) ha
      grind

-- Critical moment sums, checked for every finite truncation, not sampled.
def powR (b : R) : Nat → R
  | 0 => 1
  | n+1 => b*powR b n

def natR : Nat → R
  | 0 => 0
  | n+1 => natR n+1

def M0 (b : R) : Nat → R
  | 0 => 0
  | n+1 => M0 b n + powR b n

def M1 (b : R) : Nat → R
  | 0 => 0
  | n+1 => M1 b n + natR n*powR b n

def M2 (b : R) : Nat → R
  | 0 => 0
  | n+1 => M2 b n + natR n*natR n*powR b n

theorem critical_M0 (n : Nat) : M0 (2/3:R) n = 3-3*powR (2/3:R) n := by
  induction n with
  | zero => simp only [M0, powR]; grind
  | succ n ih => simp only [M0, powR, ih]; grind

theorem critical_M1 (n : Nat) : M1 (2/3:R) n = 6-(3*natR n+6)*powR (2/3:R) n := by
  induction n with
  | zero => simp only [M1, powR, natR]; grind
  | succ n ih => simp only [M1, powR, natR, ih]; grind

theorem critical_M2 (n : Nat) : M2 (2/3:R) n = 30-(3*natR n*natR n+12*natR n+30)*powR (2/3:R) n := by
  induction n with
  | zero => simp only [M2, powR, natR]; grind
  | succ n ih => simp only [M2, powR, natR, ih]; grind

-- Algebra of the critical weighted history mass and diffusion.
theorem history_mass (l : R) (hl : l ≠ 0) :
    l*(1-(l+1)/(2*l))=(l-1)/2 := by grind

theorem critical_diffusion :
    (2:R)+3/3=3 ∧ (2:R)-6/3=0 ∧ ((2:R)+30/3)/2=6 := by grind

-- Identity for the optimized smooth envelope f=1-cos, after the
-- trigonometric differentiation in the analytic proof.
theorem envelope_identity (E f fpp : R)
    (h : 6*fpp=E*(1-f)) : 6*fpp+E*f=E := by grind

-- Positivity of the margin after introducing a strictly positive grid floor.
theorem floor_margin (E E0 t f : R) (hE0 : 0<E0) (ht : 0<t)
    (hE : E0<E) (htsmall : E0*t < E-E0) (hf : 0≤f)
    (hf2 : f≤2) : 0 < (E-E0)*f + E0*t*(1-f)/(f+t) := by
  have hp : 0<f+t := by grind
  have hn : 0≤f := hf
  by_cases h : f≤1
  · have h1 : 0≤(E-E0)*f := OrderedRing.mul_nonneg (by grind) hf
    have h2 : 0≤E0*t*(1-f) := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (by grind) (by grind)) (by grind)
    have h3 : 0≤E0*t*(1-f)/(f+t) := by
      apply Classical.byContradiction
      intro hn
      have hn2 : E0*t*(1-f)/(f+t) < 0 := by grind
      have hh := OrderedRing.mul_lt_mul_of_pos_right hn2 hp
      have hc : (E0*t*(1-f)/(f+t))*(f+t)=E0*t*(1-f) := by grind
      rw [hc] at hh
      grind
    by_cases hz : f=0
    · subst f
      grind
    · have h4 : 0<(E-E0)*f := OrderedRing.mul_pos (by grind) (by grind)
      grind
  · have h1 : 1<f := by grind
    have h2 : E-E0 ≤ (E-E0)*f := by
      have hh := OrderedRing.mul_le_mul_of_nonneg_left (show 1≤f by grind) (show 0≤E-E0 by grind)
      grind
    have hh : 0<E0*t := OrderedRing.mul_pos hE0 ht
    have h3 : -E0*t*(f+t) ≤ E0*t*(1-f) := by
      have hm := OrderedRing.mul_le_mul_of_nonneg_left (show 0≤1+t by grind) (show 0≤E0*t by grind)
      grind
    have h4 : -E0*t ≤ E0*t*(1-f)/(f+t) := by
      apply Classical.byContradiction
      intro hneg
      have hlt : E0*t*(1-f)/(f+t) < -E0*t := by grind
      have hmul := OrderedRing.mul_lt_mul_of_pos_right hlt hp
      have hcancel : (E0*t*(1-f)/(f+t))*(f+t)=E0*t*(1-f) := by grind
      grind
    grind

-- Exact constant relations. The analytic choice is E=(3/2)D,
-- E^3=24*pi^2*(ln 2)^2, so D^3=(64/9)*pi^2*(ln 2)^2.
theorem adaptive_constant (E D p L : R) (hE : E=3*D/2)
    (h : E*E*E=24*p*p*L*L) : 9*D*D*D=64*p*p*L*L := by grind

theorem constant_delay_optimum (K D p L : R) (hK : 0<K)
    (h : 12*p*p*K*K*K=L) (hD : D=2*L/(3*K)+4*p*p*K*K) :
    D*D*D=12*p*p*L*L := by
  have h1 : D=12*p*p*K*K := by
    have hn : K≠0 := by grind
    grind
  grind

#print axioms delay_legal
#print axioms delay_inverse
#print axioms inverse_legal
#print axioms truncated_history_lower
#print axioms critical_M0
#print axioms critical_M1
#print axioms critical_M2
#print axioms history_mass
#print axioms critical_diffusion
#print axioms envelope_identity
#print axioms floor_margin
#print axioms adaptive_constant
#print axioms constant_delay_optimum
end MengConstruction15
