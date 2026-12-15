import Std

namespace PairExposure84

inductive PairSite where
  | root | pStem | pA | pB | qStem | qA | qB
  deriving DecidableEq, Repr

open PairSite

-- h is the core-root height, i is exposure depth along an unmarked hair.
-- The first coordinate of the code is total exposed height. All other
-- coordinates of the low gadget are fixed or depend on the displayed profile.
structure Query where
  site : PairSite
  h : Int
  i : Int
  deriving DecidableEq, Repr

def profile (T U wi wj : Int) (s : PairSite) (h : Int) : Int × Int :=
  match s with
  | root => (1, 1)
  | pStem => (h, h)
  | pA => (h, T)
  | pB => (T, h)
  | qStem => (max 1 (h-wi), max 1 (h-wj))
  | qA => (max 1 (h-wi), U-wj)
  | qB => (U-wi, max 1 (h-wj))

def valid (W T U wi wj : Int) (x : Query) : Prop :=
  0 ≤ x.i ∧ match x.site with
  | root => x.h = 1 ∧ x.i = 0
  | pStem => 1 < x.h ∧ x.h ≤ T ∧ x.i = 0
  | pA => T < x.h ∧ (x.i = 0 ∨ (x.h < T+W ∧ x.i ≤ W ∧ x.h-T ≠ wj-wi))
  | pB => T < x.h ∧ x.i = 0
  | qStem => 1 < x.h ∧ x.h ≤ U ∧ (x.i = 0 ∨ (T < x.h ∧ x.h < U ∧ x.i ≤ 1))
  | qA => U < x.h ∧ x.i = 0
  | qB => U < x.h ∧ x.i = 0

-- Valid offset upper bounds also imply all branch profile coordinates > 1.
-- This theorem treats arbitrary allowed long-hair subsets simultaneously:
-- the inequality on an exposed pA root is the only forbidden-site assumption.
theorem pairExposureInjective (W T U wi wj : Int)
    (hW : 2 ≤ W) (hT : W + 1 < T) (hU : U = T + W + 1)
    (hi : 0 < wi ∧ wi ≤ W) (hj : 0 < wj ∧ wj ≤ W)
    (x y : Query) (hx : valid W T U wi wj x) (hy : valid W T U wi wj y)
    (height : x.h + x.i = y.h + y.i)
    (code : profile T U wi wj x.site x.h = profile T U wi wj y.site y.h) : x = y := by
  rcases x with ⟨sx,hx,ix⟩
  rcases y with ⟨sy,hy,iy⟩
  cases sx <;> cases sy <;>
    simp [valid, profile] at * <;>
    omega

#print axioms pairExposureInjective

inductive SignSite where
  | root | armA | armB
  deriving DecidableEq, Repr

structure SignQuery where
  site : SignSite
  h : Int
  i : Int
  deriving DecidableEq, Repr

def signProfile (w : Int) (s : SignSite) (h : Int) : Int :=
  match s with
  | .root => max 1 (1-w)
  | .armA => max h (1-w)
  | .armB => max 1 (h-w)

def signValid (W : Int) (x : SignQuery) : Prop :=
  0 ≤ x.i ∧ match x.site with
  | .root => x.h = 1 ∧ x.i = 0
  | .armA => 1 < x.h ∧ (x.i = 0 ∨ (W+2 < x.h ∧ x.h < 2*W+2 ∧ x.i ≤ 1))
  | .armB => 1 < x.h ∧ (x.i = 0 ∨ (x.h = W+2 ∧ x.i ≤ W))

theorem signExposureInjective (W w : Int) (hw : 2 ≤ w ∧ w < W)
    (x y : SignQuery) (hx : signValid W x) (hy : signValid W y)
    (height : x.h + x.i = y.h + y.i)
    (code : signProfile w x.site x.h = signProfile w y.site y.h) : x = y := by
  rcases x with ⟨sx,hx,ix⟩
  rcases y with ⟨sy,hy,iy⟩
  cases sx <;> cases sy <;>
    simp [signValid, signProfile] at * <;>
    omega

#print axioms signExposureInjective

-- The actual arbitrary long-hair set, with no validity filtering built in.
def actual (W T U : Int) (F : Int → Prop) (x : Query) : Prop :=
  0 ≤ x.i ∧ match x.site with
  | root => x.h = 1 ∧ x.i = 0
  | pStem => 1 < x.h ∧ x.h ≤ T ∧ x.i = 0
  | pA => T < x.h ∧ (x.i = 0 ∨ (x.h < T+W ∧ x.i ≤ W ∧ F (x.h-T)))
  | pB => T < x.h ∧ x.i = 0
  | qStem => 1 < x.h ∧ x.h ≤ U ∧ (x.i = 0 ∨ (T < x.h ∧ x.h < U ∧ x.i ≤ 1))
  | qA => U < x.h ∧ x.i = 0
  | qB => U < x.h ∧ x.i = 0

def sameCode (T U wi wj : Int) (x y : Query) : Prop :=
  x.h+x.i = y.h+y.i ∧ profile T U wi wj x.site x.h = profile T U wi wj y.site y.h

theorem actualValid (W T U wi wj : Int) (F : Int → Prop)
    (ok : ¬ F (wj-wi)) (x : Query) (hx : actual W T U F x) : valid W T U wi wj x := by
  rcases x with ⟨s,h,i⟩
  cases s <;> simp [actual, valid] at * <;> try assumption
  rcases hx with ⟨hi,hh,rest⟩
  rcases rest with hi0 | ⟨hh2,hi2,hF⟩
  · exact ⟨hi,hh,Or.inl hi0⟩
  · refine ⟨hi,hh,Or.inr ⟨hh2,hi2,?_⟩⟩
    intro he; rw [he] at hF; exact ok hF

-- The forbidden pair generates *two* consecutive matching exposed vertices.
theorem badPairConsecutive (W T U wi wj : Int) (F : Int → Prop)
    (_hW : 2 ≤ W) (hT : W+1 < T) (hU : U=T+W+1)
    (hi : 0 < wi ∧ wi < W) (hj : 0 < wj ∧ wj ≤ W)
    (hd : 0 < wj-wi) (bad : F (wj-wi)) :
    let x := Query.mk pA (T+(wj-wi)) wi
    let x' := Query.mk pA (T+(wj-wi)) (wi+1)
    let y := Query.mk qStem (T+wj) 0
    let y' := Query.mk qStem (T+wj) 1
    actual W T U F x ∧ actual W T U F x' ∧
    actual W T U F y ∧ actual W T U F y' ∧
    x ≠ y ∧ x' ≠ y' ∧ sameCode T U wi wj x y ∧ sameCode T U wi wj x' y' := by
  dsimp
  have hdiff : T + (wj-wi) - T = wj-wi := by omega
  simp [actual, sameCode, profile, hdiff, bad]
  omega

theorem pairExposureCriterion (W T U wi wj : Int) (F : Int → Prop)
    (hW : 2 ≤ W) (hT : W+1 < T) (hU : U=T+W+1)
    (hi : 0 < wi ∧ wi < W) (hj : 0 < wj ∧ wj ≤ W)
    (hF : ∀ d, F d → 0 < d ∧ d < W) :
    (∀ x y, actual W T U F x → actual W T U F y → sameCode T U wi wj x y → x=y) ↔ ¬ F (wj-wi) := by
  constructor
  · intro inj bad
    have H := badPairConsecutive W T U wi wj F hW hT hU hi hj (hF _ bad).1 bad
    exact H.2.2.2.2.1 (inj _ _ H.1 H.2.2.1 H.2.2.2.2.2.2.1)
  · intro ok x y hx hy he
    exact pairExposureInjective W T U wi wj hW hT hU ⟨hi.1,by omega⟩ hj x y
      (actualValid W T U wi wj F ok x hx) (actualValid W T U wi wj F ok y hy) he.1 he.2

#print axioms actualValid
#print axioms badPairConsecutive
#print axioms pairExposureCriterion

def signSameCode (w : Int) (x y : SignQuery) : Prop :=
  x.h+x.i = y.h+y.i ∧ signProfile w x.site x.h = signProfile w y.site y.h

theorem badNegativeSignConsecutive (W w : Int) (hw : -W < w ∧ w < 0) :
    let x := SignQuery.mk .armB (W+2) (-w)
    let x' := SignQuery.mk .armB (W+2) (-w+1)
    let y := SignQuery.mk .armA (W+2-w) 0
    let y' := SignQuery.mk .armA (W+2-w) 1
    signValid W x ∧ signValid W x' ∧ signValid W y ∧ signValid W y' ∧
    x ≠ y ∧ x' ≠ y' ∧ signSameCode w x y ∧ signSameCode w x' y' := by
  dsimp
  simp [signValid, signSameCode, signProfile]
  omega

theorem badZeroSignConsecutive (W : Int) :
    let x := SignQuery.mk .armB 2 0
    let x' := SignQuery.mk .armB 3 0
    let y := SignQuery.mk .armA 2 0
    let y' := SignQuery.mk .armA 3 0
    signValid W x ∧ signValid W x' ∧ signValid W y ∧ signValid W y' ∧
    x ≠ y ∧ x' ≠ y' ∧ signSameCode 0 x y ∧ signSameCode 0 x' y' := by
  simp [signValid, signSameCode, signProfile] <;> omega

theorem badUnitSign (W : Int) (hW : 2 ≤ W) :
    let x := SignQuery.mk .armA (W+3) 1
    let y := SignQuery.mk .armB (W+4) 0
    signValid W x ∧ signValid W y ∧ x ≠ y ∧ signSameCode 1 x y := by
  dsimp
  simp [signValid, signSameCode, signProfile]
  omega

theorem signExposureCriterion (W w : Int) (hW : 2 ≤ W) (hw : -W < w ∧ w < W) :
    (∀ x y, signValid W x → signValid W y → signSameCode w x y → x=y) ↔ 2 ≤ w := by
  constructor
  · intro inj
    by_cases hb : 2 ≤ w
    · exact hb
    · exfalso
      by_cases hn : w < 0
      · have H := badNegativeSignConsecutive W w ⟨hw.1,hn⟩
        exact H.2.2.2.2.1 (inj _ _ H.1 H.2.2.1 H.2.2.2.2.2.2.1)
      · have hz : w=0 ∨ w=1 := by omega
        rcases hz with hz | hz
        · subst w
          have H := badZeroSignConsecutive W
          exact H.2.2.2.2.1 (inj _ _ H.1 H.2.2.1 H.2.2.2.2.2.2.1)
        · subst w
          have H := badUnitSign W hW
          exact H.2.2.1 (inj _ _ H.1 H.2.1 H.2.2.2)
  · intro h x y hx hy he
    exact signExposureInjective W w ⟨h,hw.2⟩ x y hx hy he.1 he.2

#print axioms badNegativeSignConsecutive
#print axioms badZeroSignConsecutive
#print axioms badUnitSign
#print axioms signExposureCriterion

end PairExposure84
