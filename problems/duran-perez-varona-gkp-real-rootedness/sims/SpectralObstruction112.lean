import GKPSpectrum112

/- All-degree spectral-gap obstruction. The exact weighted derivative model
   is rational algebra; the universal Laguerre sign certificates are stated
   over arbitrary linearly ordered commutative rings. Real-root preservation
   of the weighted operators uses the elementary positive-residue proof in
   the accompanying manuscript, not an unformalized axiom in this file. -/
namespace SpectralObstruction112
open GKPSpectrum112
set_option maxHeartbeats 0

-- A shift in the gauge exponent and both monomial/coefficient indices.
theorem coeff_shiftBoth (u : Rat) (j k : Nat) :
    coeff (u-1) j k=coeff u (j+1) (k+1) := by
  have he : j≤k ↔ j+1≤k+1 := by omega
  have hs : k+1-(j+1)=k-j := by omega
  have hb : (j : Rat)-(u-1)=((j+1 : Nat) : Rat)-u := by
    simp only [Rat.natCast_add,Rat.natCast_ofNat]
    grind
  simp only [coeff,← he,hs,hb]

-- (1+x)F' - uF, degree-preserving weighted derivative.
def weightedStep (u : Rat) : Poly → Poly
  | [] => []
  | (0,c)::xs => (0,-u*c)::weightedStep u xs
  | (j+1,c)::xs => (j,((j+1 : Nat) : Rat)*c)::(j+1,(((j+1 : Nat) : Rat)-u)*c)::weightedStep u xs

-- Gauge transform intertwines the weighted derivative with ordinary
-- differentiation of S(y)=(1-y)^u F(y/(1-y)), all indices.
theorem weighted_transform (u : Rat) (k : Nat) (p : Poly) :
    transform (u-1) k (weightedStep u p)=((k+1 : Nat) : Rat)*transform u (k+1) p := by
  induction p with
  | nil => simp [weightedStep,transform]
  | cons x xs ih =>
    rcases x with ⟨j,c⟩
    cases j with
    | zero =>
      simp only [weightedStep,transform,ih,coeff_shiftBoth]
      have h := coeff_shift u 0 (k+1)
      grind
    | succ j =>
      simp only [weightedStep,transform,ih,coeff_shiftBoth]
      have h := coeff_shift u (j+1) (k+1)
      grind

def weightedIter (u : Rat) : Nat → Poly → Poly
  | 0,p => p
  | a+1,p => weightedStep (u-(a : Rat)) (weightedIter u a p)

-- Positive derivative multiplier (k+1)...(k+a), including a=0.
def mult (k : Nat) : Nat → Rat
  | 0 => 1
  | a+1 => ((k+1 : Nat) : Rat)*mult (k+1) a

theorem mult_pos (k a : Nat) : 0<mult k a := by
  induction a generalizing k with
  | zero => simp [mult] <;> grind
  | succ a ih =>
    unfold mult
    exact Rat.mul_pos (by exact_mod_cast (show 0<k+1 by omega)) (ih (k+1))

theorem iter_transform (u : Rat) (k a : Nat) (p : Poly) :
    transform (u-(a : Rat)) k (weightedIter u a p)=mult k a*transform u (k+a) p := by
  induction a generalizing k with
  | zero => simp [weightedIter,mult] <;> grind
  | succ a ih =>
    have he : u-((a+1 : Nat) : Rat)=(u-(a : Rat))-1 := by
      simp only [Rat.natCast_add,Rat.natCast_ofNat]
      grind
    rw [he,weightedIter,weighted_transform,ih,mult]
    have hi : k+1+a=k+(a+1) := by omega
    rw [hi]
    grind

-- Coefficients of an arbitrary finite sum of monomials, duplicates allowed.
def ordinaryCoeff (k : Nat) : Poly → Rat
  | [] => 0
  | (j,c)::xs => (if j=k then c else 0)+ordinaryCoeff k xs

-- Exact first three coefficients of the transformed monomials. The third
-- identity is cleared of 2 to avoid an extra division hypothesis.
theorem mono0 (u : Rat) (j : Nat) : coeff u j 0=(if j=0 then 1 else 0) := by
  cases j <;> simp [coeff,rise]

theorem mono1 (u : Rat) (j : Nat) :
    coeff u j 1=(if j=1 then 1 else 0)-u*(if j=0 then 1 else 0) := by
  cases j with
  | zero => simp [coeff,rise] <;> grind
  | succ j =>
    cases j with
    | zero => simp [coeff,rise] <;> grind
    | succ j => simp [coeff,show ¬j+2≤1 by omega] <;> grind

theorem mono2 (u : Rat) (j : Nat) :
    2*coeff u j 2=2*(if j=2 then 1 else 0)+2*(1-u)*(if j=1 then 1 else 0)+u*(u-1)*(if j=0 then 1 else 0) := by
  cases j with
  | zero => simp [coeff,rise] <;> grind
  | succ j =>
    cases j with
    | zero => simp [coeff,rise] <;> grind
    | succ j =>
      cases j with
      | zero => simp [coeff,rise] <;> grind
      | succ j => simp [coeff,show ¬j+3≤2 by omega] <;> grind

theorem transform0 (u : Rat) (p : Poly) : transform u 0 p=ordinaryCoeff 0 p := by
  induction p with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨j,c⟩
    simp only [transform,ordinaryCoeff,mono0,ih]
    split <;> grind

theorem transform1 (u : Rat) (p : Poly) :
    transform u 1 p=ordinaryCoeff 1 p-u*ordinaryCoeff 0 p := by
  induction p with
  | nil => simp [transform,ordinaryCoeff] <;> grind
  | cons x xs ih =>
    rcases x with ⟨j,c⟩
    simp only [transform,ordinaryCoeff,mono1,ih]
    split <;> split <;> grind

theorem transform2 (u : Rat) (p : Poly) :
    2*transform u 2 p=2*ordinaryCoeff 2 p+2*(1-u)*ordinaryCoeff 1 p+u*(u-1)*ordinaryCoeff 0 p := by
  induction p with
  | nil => simp [transform,ordinaryCoeff] <;> grind
  | cons x xs ih =>
    rcases x with ⟨j,c⟩
    simp only [transform,ordinaryCoeff]
    have h := mono2 u j
    by_cases h0 : j=0 <;> by_cases h1 : j=1 <;> by_cases h2 : j=2 <;>
      simp only [h0,h1,h2,ite_true,ite_false] at h ⊢ <;> grind

def lagValue (p : Poly) : Rat := ordinaryCoeff 1 p^2-2*ordinaryCoeff 0 p*ordinaryCoeff 2 p

-- Exact polynomial coefficient Laguerre expression in terms of the first
-- three gauge coefficients, with no approximations.
theorem lag_transform (u : Rat) (p : Poly) :
    lagValue p=u*(transform u 0 p)^2+2*transform u 0 p*transform u 1 p+
      (transform u 1 p)^2-2*transform u 0 p*transform u 2 p := by
  unfold lagValue
  have h0 := transform0 u p
  have h1 := transform1 u p
  have h2 := transform2 u p
  grind

-- Fundamental finite-degree certificate: a nonzero sample at index a,
-- missing sample a+1, and absent or same-signed sample a+2 produce a
-- STRICTLY negative Laguerre expression after a weighted derivatives.
-- This is quantified over every rational u<0, every finite polynomial,
-- every index a, with no asymptotics or root computations.
theorem bad_gap_certificate (u : Rat) (p : Poly) (a : Nat) (hu : u<0)
    (h0 : transform u a p≠0) (h1 : transform u (a+1) p=0)
    (h2 : 0≤transform u a p*transform u (a+2) p) :
    lagValue (weightedIter u a p)<0 := by
  have h0' := iter_transform u 0 a p
  have h1' := iter_transform u 1 a p
  have h2' := iter_transform u 2 a p
  simp only [Nat.zero_add] at h0'
  have he1 : 1+a=a+1 := by omega
  have he2 : 2+a=a+2 := by omega
  rw [he1,h1] at h1'
  rw [he2] at h2'
  have hm0 := mult_pos 0 a
  have hm2 := mult_pos 2 a
  have hsq : 0 < (transform (u-(a : Rat)) 0 (weightedIter u a p))^2 := by
    have hn : transform (u-(a : Rat)) 0 (weightedIter u a p)≠0 := by
      rw [h0']
      intro h
      rcases Rat.mul_eq_zero.mp h with h | h <;> grind
    by_cases hs : 0<transform (u-(a : Rat)) 0 (weightedIter u a p)
    · exact Rat.pow_pos hs
    · have hneg : 0< -(transform (u-(a : Rat)) 0 (weightedIter u a p)) := by grind
      have hp := Rat.pow_pos (n := 2) hneg
      grind
  have hz : transform (u-(a : Rat)) 1 (weightedIter u a p)=0 := by grind
  have hp : 0≤transform (u-(a : Rat)) 0 (weightedIter u a p)*transform (u-(a : Rat)) 2 (weightedIter u a p) := by
    rw [h0',h2']
    have hm := Rat.mul_nonneg (show 0≤mult 0 a*mult 2 a from by have h := Rat.mul_pos hm0 hm2; grind) h2
    grind
  have ha : 0≤(a : Rat) := by exact_mod_cast (Nat.zero_le a)
  have hn := Rat.mul_pos (show 0< -(u-(a : Rat)) by grind) hsq
  rw [lag_transform (u-(a : Rat)),hz]
  grind

-- Every source spectral weight and positive-lattice eigenpower is positive.
theorem rise_pos (b : Rat) (k : Nat) (hb : 0<b) : 0<rise b k := by
  induction k generalizing b with
  | zero => simp [rise] <;> grind
  | succ k ih =>
    unfold rise
    have hb' : 0<b+1 := by grind
    have hk : 0<((k : Rat)+1) := by exact_mod_cast (show 0<k+1 by omega)
    rw [Rat.div_def]
    exact Rat.mul_pos (Rat.mul_pos hb (ih (b+1) hb')) (Rat.inv_pos.mpr hk)

theorem source_weight_pos (alpha u : Rat) (m k : Nat) (ha : 0<alpha) (hu : u<0) :
    0<coeff u 0 k * eigen alpha k^m := by
  have hc : coeff u 0 k=rise (-u) k := by
    have he : (0 : Rat)-u= -u := by grind
    simp [coeff,he]
  have he : 0<eigen alpha k := by
    have hk : 0≤(k : Rat) := by exact_mod_cast (Nat.zero_le k)
    unfold eigen
    grind
  rw [hc]
  exact Rat.mul_pos (rise_pos (-u) k (by grind)) (Rat.pow_pos he)

-- Fully linked to the exact source polynomial list, for every iterate.
-- The signed negative lattice is obtained by reflection and the input
-- substitution P(-t), as established in GKPSpectrum112 and the manuscript.
theorem source_bad_gap (alpha u : Rat) (m a : Nat) (cs : List Rat)
    (ha : 0<alpha) (hu : u<0)
    (h0 : polyEval (eigen alpha a) cs≠0)
    (h1 : polyEval (eigen alpha (a+1)) cs=0)
    (h2 : 0≤polyEval (eigen alpha a) cs*polyEval (eigen alpha (a+2)) cs) :
    lagValue (weightedIter u a (iter alpha u m (polyApply alpha u cs)))<0 := by
  apply bad_gap_certificate u _ a hu
  · rw [spectral_coeff]
    have hp := source_weight_pos alpha u m a ha hu
    intro hz
    rcases Rat.mul_eq_zero.mp hz with h | h <;> grind
  · rw [spectral_coeff,h1]
    grind
  · rw [spectral_coeff,spectral_coeff]
    have hp0 := source_weight_pos alpha u m a ha hu
    have hp2 := source_weight_pos alpha u m (a+2) ha hu
    have hp := Rat.mul_pos hp0 hp2
    have h := Rat.mul_nonneg (show 0≤coeff u 0 a*eigen alpha a^m*(coeff u 0 (a+2)*eigen alpha (a+2)^m) by grind) h2
    grind

open Lean.Grind Std
attribute [local instance] Lean.Grind.Semiring.natCast Lean.Grind.Ring.intCast

section Ordered
variable {A : Type} [CommRing A] [LE A] [LT A] [LawfulOrderLT A]
  [IsLinearOrder A] [OrderedRing A]

-- Ring-level jets and Laguerre positivity for actual real-linear products.
def factorCoeff (c : A) : List A → Nat → A
  | [],k => if k=0 then c else 0
  | r::rs,0 => -r*factorCoeff c rs 0
  | r::rs,k+1 => factorCoeff c rs k-r*factorCoeff c rs (k+1)

def lag (a0 a1 a2 : A) : A := a1^2-2*a0*a2

omit [LE A] [LT A] [LawfulOrderLT A] [IsLinearOrder A] [OrderedRing A] in
theorem lag_linear_step (r a0 a1 a2 : A) :
    lag (-r*a0) (a0-r*a1) (a1-r*a2)=a0^2+r^2*lag a0 a1 a2 := by
  unfold lag
  grind

theorem factored_lag_nonneg (c : A) (rs : List A) :
    0≤lag (factorCoeff c rs 0) (factorCoeff c rs 1) (factorCoeff c rs 2) := by
  induction rs with
  | nil => simp [factorCoeff,lag] <;> grind
  | cons r rs ih =>
    simp only [factorCoeff]
    rw [lag_linear_step]
    have h0 : 0≤(factorCoeff c rs 0)^2 := OrderedRing.sq_nonneg
    have hr : 0≤r^2 := OrderedRing.sq_nonneg
    have hm := OrderedRing.mul_nonneg hr ih
    grind

theorem factored_lag_strict (c r : A) (rs : List A)
    (h : factorCoeff c (r::rs) 0≠0) :
    0<lag (factorCoeff c (r::rs) 0) (factorCoeff c (r::rs) 1) (factorCoeff c (r::rs) 2) := by
  have hz : factorCoeff c rs 0≠0 := by
    intro hz
    simp [factorCoeff,hz] at h
    grind
  have hs : 0<(factorCoeff c rs 0)^2 := by
    by_cases hp : 0<factorCoeff c rs 0
    · have hpp := OrderedRing.mul_pos hp hp
      grind
    · have hn : 0< -(factorCoeff c rs 0) := by grind
      have hnn := OrderedRing.mul_pos hn hn
      grind
  simp only [factorCoeff]
  rw [lag_linear_step]
  have hr : 0≤r^2 := OrderedRing.sq_nonneg
  have hm := OrderedRing.mul_nonneg hr (factored_lag_nonneg c rs)
  grind

-- Universal ordered-ring counterpart of the weighted gauge Laguerre gate.
-- a,b,c here are value, first derivative, second derivative of S.
omit [LE A] [LT A] [LawfulOrderLT A] [IsLinearOrder A] [OrderedRing A] in
theorem gauge_jet_identity (u a b c : A) :
    (u*a+b)^2-a*(u*(u-1)*a+2*(u-1)*b+c)=u*a^2+2*a*b+b^2-a*c := by
  grind

theorem gauge_bad_gap (u a b c : A) (hu : u<0) (ha : a≠0) (hb : b=0)
    (hc : 0≤a*c) : (u*a+b)^2-a*(u*(u-1)*a+2*(u-1)*b+c)<0 := by
  rw [gauge_jet_identity,hb]
  have hs : 0<a^2 := by
    by_cases hp : 0<a
    · have hpp := OrderedRing.mul_pos hp hp
      grind
    · have hn : 0< -a := by grind
      have hnn := OrderedRing.mul_pos hn hn
      grind
  have hp := OrderedRing.mul_pos (show 0< -u by grind) hs
  grind

-- Exponential gauge F=e^(-x)S, as in Bell. A zero second sample gives
-- a nonpositive Laguerre expression, incompatible with strict positivity
-- of any nonconstant real-linear factorization at a nonzero value.
omit [LE A] [LT A] [LawfulOrderLT A] [IsLinearOrder A] [OrderedRing A] in
theorem exp_jet_identity (a b c : A) :
    (b-a)^2-a*(c-2*b+a)=b^2-a*c := by grind

theorem exp_bad_gap (a b c : A) (hb : b=0) (hc : 0≤a*c) :
    (b-a)^2-a*(c-2*b+a)≤0 := by rw [exp_jet_identity,hb]; grind

-- At a length-two opposite-sign gap the exact necessary finite-iterate
-- constraint, after dividing the jet gate by its positive normalization.
-- X,Y denote ratios of consecutive spectral samples including eigenpowers.
theorem normalized_gate (h X Y : A) (hh : 0<h)
    (hLag : 0≤ -h+2*h*X+h^2*X^2-h*(h+1)*Y) :
    0≤h*X^2+2*X-(h+1)*Y-1 := by
  by_cases hn : 0≤h*X^2+2*X-(h+1)*Y-1
  · exact hn
  · have hneg : 0< -(h*X^2+2*X-(h+1)*Y-1) := by grind
    have hp := OrderedRing.mul_pos hh hneg
    grind

theorem opposite_gap_threshold (h Y : A) (hh : 0<h)
    (hLag : 0≤ -h-h*(h+1)*Y) : 1≤ -(h+1)*Y := by
  have he := normalized_gate h 0 Y hh (by grind)
  grind
end Ordered

#print axioms coeff_shiftBoth
#print axioms weighted_transform
#print axioms mult_pos
#print axioms iter_transform
#print axioms transform0
#print axioms transform1
#print axioms transform2
#print axioms lag_transform
#print axioms bad_gap_certificate
#print axioms rise_pos
#print axioms source_weight_pos
#print axioms source_bad_gap
#print axioms lag_linear_step
#print axioms factored_lag_nonneg
#print axioms factored_lag_strict
#print axioms gauge_jet_identity
#print axioms gauge_bad_gap
#print axioms exp_jet_identity
#print axioms exp_bad_gap
#print axioms normalized_gate
#print axioms opposite_gap_threshold
end SpectralObstruction112
