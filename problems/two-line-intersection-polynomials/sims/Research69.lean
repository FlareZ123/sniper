import Std
open Lean.Grind

namespace Agent69

-- Exact second-order coefficients in the two covariance calculations.
theorem hypergeomSecond (a b : Rat) :
    2*a*b - a*b*(a+b-1)/2 + (a*b)^2/2 + a*b*(a+b-4) - (a*b)^2 =
      -a*b - a*(a-1)*b*(b-1)/2 := by grind

theorem graphSecond (u v : Rat) :
    u*v*(u+v) + (u*v)^2/2 - u*v*(u+v) - (u*v)^2 = -(u*v)^2/2 := by grind

-- Complete-square derivative elimination, in any commutative ring.
-- K^2 - 1 = 4 B W, W = X^n - 1, X W' = -(W+1).
-- dK = X K', dB = X B'.
theorem gapIdentity {R : Type} [CommRing R] (K B W dK dB : R)
    (h : K*K-1 = 4*B*W)
    (hd : 2*K*dK = 4*(dB-B)*W - 4*B) :
    4*(dB-B+4*B*B) = K*((dB-B)*4*K - 8*B*dK) := by grind

-- Derivation-free simplified identity. It suffices to prove K divides
-- dB-B+4 B^2, because 4 is a unit in the polynomial ring in odd characteristic.
theorem gapDivisibility {R : Type} [CommRing R] (K B W dK dB inv2 : R)
    (_h2 : 2*inv2 = 1)
    (h : K*K-1 = 4*B*W)
    (hd : 2*K*dK = 4*(dB-B)*W - 4*B) :
    dB-B+4*B*B = K*((dB-B)*K - 2*B*dK) := by
  have h4 := gapIdentity K B W dK dB h hd
  have he := congrArg (fun x : R => inv2*inv2*x) h4
  grind

theorem degreeContradiction (n D h : Nat) (hh : h+n = 2*D)
    (small : 3*D < 2*n) : 2*h < D := by omega

theorem degreeGapTransfer (q D : Nat) (hq : 2 <= q) (h : 2*(q-1) <= 3*D) :
    2*q+1 <= 3*(D+1) := by omega

-- The literal function-level classification uses the actual finite-field
-- indicator, not merely a formal algebraic identity about hypothetical values.
section Field
variable {K : Type} [Field K] [DecidableEq K]

def indicator (n : Nat) (T : List K) (z : K) : K :=
  (T.map (fun u => 1 - (z-u)^n)).sum

theorem zeroPow (n : Nat) (hn : 0 < n) : (0 : K)^n = 0 := by
  cases n with
  | zero => omega
  | succ n => rw [Semiring.pow_succ, Semiring.mul_zero]

-- The only field-specific premise below is the standard finite multiplicative
-- group identity x^(q-1)=1 for x != 0.
theorem indicatorValue (n : Nat) (hn : 0 < n)
    (fermat : forall x : K, Not (x = 0) -> x^n = 1)
    (T : List K) (nd : T.Nodup) (z : K) :
    indicator n T z = if z ∈ T then 1 else 0 := by
  induction T with
  | nil => simp [indicator]
  | cons u T ih =>
    have hp := List.nodup_cons.mp nd
    have ih' := ih hp.2
    by_cases hz : z = u
    . subst z
      have hh : u-u = (0:K) := by grind
      simp [indicator, hh, zeroPow n hn, hp.1, List.sum_cons]
      have htail : (List.map (fun v => 1-(u-v)^n) T).sum = (0:K) := by
        simpa [indicator, hp.1] using ih'
      rw [htail]
      grind
    . have hne : Not (z-u = 0) := by grind
      have hu := fermat (z-u) hne
      simp [indicator, hu, hz, List.sum_cons]
      change 1-1 + indicator n T z = _
      rw [ih']
      grind

-- Distinct slopes give distinct branch values at each nonzero input.
omit [DecidableEq K] in
theorem distinctBranches (b m1 m2 z : K) (hm : Not (m1 = m2)) (hz : Not (z = 0)) :
    Not (b+m1*z = b+m2*z) := by
  intro h
  have hmul : (m1-m2)*z = 0 := by grind
  have hzero := Field.of_mul_eq_zero hmul
  cases hzero with
  | inl he => apply hm; grind
  | inr he => exact hz he

-- The forward and reverse directions, with the finite-field enumeration
-- supplied explicitly (a nodup exhaustive list of field elements).
theorem twoLineRepresentation (n : Nat) (hn : 0 < n)
    (fermat : forall x : K, Not (x = 0) -> x^n = 1)
    (U : List K) (nd : U.Nodup) (all : forall z : K, z ∈ U)
    (f : K -> K) (b m1 m2 : K) (_hm : Not (m1 = m2)) :
    (forall z, Or (f z = b+m1*z) (f z = b+m2*z)) <->
    Exists (fun T : List K => And T.Nodup (And (Not (0 ∈ T))
       (forall z, f z = b+m1*z+(m2-m1)*z*indicator n T z))) := by
  constructor
  . intro hf
    let T := U.filter (fun z => decide (Not (z = 0) /\ f z = b+m2*z))
    have hmem : forall z : K, z ∈ T <-> (Not (z = 0) /\ f z = b+m2*z) := by
      intro z
      simp [T, List.mem_filter, all z]
    have ht : T.Nodup := List.Nodup.sublist List.filter_sublist nd
    refine Exists.intro T ?_
    refine And.intro ht (And.intro ?_ ?_)
    . intro hm0
      exact (hmem 0).mp hm0 |>.1 rfl
    . intro z
      rw [indicatorValue n hn fermat T ht z]
      by_cases hz : z ∈ T
      . rw [ite_eq_left hz]
        have h := (hmem z).mp hz
        grind
      . rw [ite_eq_right hz]
        cases hf z with
        | inl h => grind
        | inr h =>
          by_cases h0 : z = 0
          . grind
          . exact False.elim (hz ((hmem z).mpr (And.intro h0 h)))
  . intro h z
    obtain ⟨T, ht, h0, hrep⟩ := h
    rw [hrep z, indicatorValue n hn fermat T ht z]
    by_cases hz : z ∈ T
    . rw [ite_eq_left hz]
      right
      grind
    . rw [ite_eq_right hz]
      left
      grind


-- Exact nondegeneracy conditions of Construction 4.8: each branch
-- supplies a point away from the intersection, not just a union of lines.
theorem exactConstruction (n : Nat) (hn : 0 < n)
    (fermat : forall x : K, Not (x = 0) -> x^n = 1)
    (U : List K) (nd : U.Nodup) (all : forall z : K, z ∈ U)
    (f : K -> K) (b m1 m2 : K) (hm : Not (m1 = m2)) :
    ((forall z, Or (f z = b+m1*z) (f z = b+m2*z)) /\
      (Exists fun z => Not (z = 0) /\ f z = b+m1*z) /\
      (Exists fun z => Not (z = 0) /\ f z = b+m2*z)) <->
    (Exists fun T : List K => T.Nodup /\ Not (0 ∈ T) /\
      (Exists fun z => z ∈ T) /\ (Exists fun z => Not (z = 0) /\ Not (z ∈ T)) /\
      (forall z, f z = b+m1*z+(m2-m1)*z*indicator n T z)) := by
  constructor
  . intro h
    obtain ⟨T, ht, h0, hrep⟩ := (twoLineRepresentation n hn fermat U nd all f b m1 m2 hm).mp h.1
    obtain ⟨u, hu0, hu⟩ := h.2.1
    obtain ⟨v, hv0, hv⟩ := h.2.2
    have huout : Not (u ∈ T) := by
      intro hmem
      have he := hrep u
      rw [indicatorValue n hn fermat T ht u, ite_eq_left hmem] at he
      have hbad : b+m1*u = b+m2*u := by grind
      exact distinctBranches b m1 m2 u hm hu0 hbad
    have hvin : v ∈ T := by
      by_cases hmem : v ∈ T
      . exact hmem
      . have he := hrep v
        rw [indicatorValue n hn fermat T ht v, ite_eq_right hmem] at he
        have hbad : b+m1*v = b+m2*v := by grind
        exact False.elim (distinctBranches b m1 m2 v hm hv0 hbad)
    exact ⟨T, ht, h0, ⟨v, hvin⟩, ⟨u, hu0, huout⟩, hrep⟩
  . intro h
    obtain ⟨T, ht, h0, ⟨v, hvin⟩, ⟨u, hu0, huout⟩, hrep⟩ := h
    refine ⟨(twoLineRepresentation n hn fermat U nd all f b m1 m2 hm).mpr ⟨T, ht, h0, hrep⟩, ?_, ?_⟩
    . refine ⟨u, hu0, ?_⟩
      rw [hrep u, indicatorValue n hn fermat T ht u, ite_eq_right huout]
      grind
    . have hv0 : Not (v = 0) := by
        by_cases he : v = 0
        . subst v
          exact False.elim (h0 hvin)
        . exact he
      refine ⟨v, hv0, ?_⟩
      rw [hrep v, indicatorValue n hn fermat T ht v, ite_eq_left hvin]
      grind

end Field

#print axioms hypergeomSecond
#print axioms graphSecond
#print axioms gapDivisibility
#print axioms degreeContradiction
#print axioms degreeGapTransfer
#print axioms indicatorValue
#print axioms distinctBranches
#print axioms twoLineRepresentation
#print axioms exactConstruction

end Agent69
