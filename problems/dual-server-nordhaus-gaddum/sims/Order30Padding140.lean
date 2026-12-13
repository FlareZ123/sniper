import Std

/-! Core-Lean certificate transport for a smaller actual residual vertex set.
    No graph hypothesis is encoded as a theorem: the local step interface below
    is exactly the combinatorial residual-witness argument, with the nominal
    white count allowed to overestimate the actual white count.
-/
namespace Order30Padding140

-- All residual-witness inequalities have an affine dependence on white count.
theorem affinePad {v w x a c z : Nat} (hvw : v ≤ w)
    (h : z ≤ (v-x)*a+c) : z ≤ (w-x)*a+c := by
  exact Nat.le_trans h (Nat.add_le_add_right
    (Nat.mul_le_mul_right a (Nat.sub_le_sub_right hvw x)) c)

theorem signedAffinePad {v w x a c z : Int} (hvw : v ≤ w) (ha : 0 ≤ a)
    (h : z ≤ (v-x)*a+c) : z ≤ (w-x)*a+c := by
  have hsub : v-x ≤ w-x := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hsub ha
  omega

-- A repair path uses at most the indexed number of single-vertex selections.
inductive Finish {S : Type} (step : S → S → Prop) (solved : S → Prop) : S → Nat → Prop
  | done {s k} : solved s → Finish step solved s k
  | next {s s' k} : step s s' → Finish step solved s' k → Finish step solved s (k+1)

 theorem Finish.mono {S : Type} {step : S → S → Prop} {solved : S → Prop}
    {s : S} {k j : Nat} (h : Finish step solved s k) (hle : k ≤ j) :
    Finish step solved s j := by
  induction h generalizing j with
  | done hs => exact .done hs
  | @next s s' k hs hp ih =>
    cases j with
    | zero => omega
    | succ j =>
      exact .next hs (ih (by omega))

structure Model (S : Type) where
  step : S → S → Prop
  solved : S → Prop
  white : S → Nat
  reds : S → Nat
  blues : S → Nat
  missR : S → Nat
  missB : S → Nat
  noWhite : ∀ s, white s = 0 → solved s
  noMiss : ∀ s, missR s = 0 → missB s = 0 → solved s
  payWhite : ∀ s, Finish step solved s (white s)
  payDeficits : ∀ s, Finish step solved s (missR s + missB s)

-- The exact selected residual color counts are retained; all other counts are caps.
def Fits {S : Type} (m : Model S) (s : S) (v r b x y : Nat) : Prop :=
  m.white s ≤ v ∧ m.reds s = r ∧ m.blues s = b ∧ m.missR s ≤ x ∧ m.missB s ≤ y

-- advance v deficit oppositeColor ownColor uses the nominal count v.
-- If the actual chosen-color deficit is zero, a redundant selection is allowed.
def RedSound {S : Type} (m : Model S) (adv : Nat → Nat → Nat → Nat → Nat) : Prop :=
  ∀ s v r b x y, Fits m s v r b x y → 0 < m.white s → 0 < x →
    ∃ s', m.step s s' ∧ Fits m s' (v-1) (r+1) b (adv v x b r) (min y (v-1))
def BlueSound {S : Type} (m : Model S) (adv : Nat → Nat → Nat → Nat → Nat) : Prop :=
  ∀ s v r b x y, Fits m s v r b x y → 0 < m.white s → 0 < y →
    ∃ s', m.step s s' ∧ Fits m s' (v-1) r (b+1) (min x (v-1)) (adv v y r b)

-- The alternatives of residual_witness_agent23.cost, as explicit proof trees.
-- v is the nominal number of unselected residual vertices.
inductive Cert (ar ab : Nat → Nat → Nat → Nat → Nat) : Nat → Nat → Nat → Nat → Nat → Nat → Prop
  | zero (v r b : Nat) : Cert ar ab v r b 0 0 0
  | all (v r b x y : Nat) : Cert ar ab v r b x y v
  | deficits (v r b x y : Nat) : Cert ar ab v r b x y (x+y)
  | red {v r b x y k : Nat} : 0 < v → 0 < x →
      Cert ar ab (v-1) (r+1) b (ar v x b r) (min y (v-1)) k →
      Cert ar ab v r b x y (k+1)
  | blue {v r b x y k : Nat} : 0 < v → 0 < y →
      Cert ar ab (v-1) r (b+1) (min x (v-1)) (ab v y r b) k →
      Cert ar ab v r b x y (k+1)

 theorem paddedCertificateSound {S : Type} (m : Model S)
    {ar ab : Nat → Nat → Nat → Nat → Nat}
    (hr : RedSound m ar) (hb : BlueSound m ab)
    {v r b x y k : Nat} (cert : Cert ar ab v r b x y k)
    (s : S) (fit : Fits m s v r b x y) : Finish m.step m.solved s k := by
  induction cert generalizing s with
  | zero v r b =>
    exact .done (m.noMiss s (by have := fit.2.2.2.1; omega)
      (by have := fit.2.2.2.2; omega))
  | all v r b x y => exact (m.payWhite s).mono fit.1
  | deficits v r b x y =>
    exact (m.payDeficits s).mono (Nat.add_le_add fit.2.2.2.1 fit.2.2.2.2)
  | red hv hx c ih =>
    by_cases hw : m.white s = 0
    · exact .done (m.noWhite s hw)
    · obtain ⟨s', hstep, hfit⟩ := hr s _ _ _ _ _ fit (by omega) hx
      exact .next hstep (ih s' hfit)
  | blue hv hy c ih =>
    by_cases hw : m.white s = 0
    · exact .done (m.noWhite s hw)
    · obtain ⟨s', hstep, hfit⟩ := hb s _ _ _ _ _ fit (by omega) hy
      exact .next hstep (ih s' hfit)

-- At n=30 (and all smaller orders), the degree-ten high-union branch
-- has <=16 nonreference vertices outside T, <=15 exterior vertices,
-- and no exceptional anchor-exchange case.  Clear the denominator 126.
theorem degreeTenHighUnion (e h I : Nat) (he : e ≤ 15)
    (hh : 6 ≤ h) (hh' : h ≤ 10) (hf : h + I ≤ e) :
    9 * (16 + e - h - I) + 10 + h < 2 * 126 := by omega

theorem degreeTenDisjointPairs : 16 * 6 < 100 := by decide
theorem degreeTenThreeTrace : 16 * 6 + 21 < 126 := by decide
theorem degreeEightEasy : 4 * 13 + 15 < 2 * 35 := by decide
theorem degreeFiveLargeUnion : 27 - 8 < 21 := by decide
theorem degreeSixLargeUnion : 27 - 10 ≤ 18 := by decide
theorem degreeFourSplit : (27 - 4) / 3 ≤ 8 := by decide

#print axioms affinePad
#print axioms signedAffinePad
#print axioms Finish.mono
#print axioms paddedCertificateSound
#print axioms degreeTenHighUnion
#print axioms degreeTenDisjointPairs
#print axioms degreeTenThreeTrace
#print axioms degreeEightEasy
#print axioms degreeFiveLargeUnion
#print axioms degreeSixLargeUnion
#print axioms degreeFourSplit
end Order30Padding140
