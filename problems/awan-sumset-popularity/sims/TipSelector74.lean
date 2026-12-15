import Lean
open Lean.Grind Std
namespace AwanTipSelector74
set_option linter.unusedSectionVars false

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem posPow (a : R) (ha : 0 < a) (n : Nat) : 0 < a ^ n := by
  induction n with
  | zero => simp [Semiring.pow_zero]; exact OrderedRing.zero_lt_one
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_pos ih ha

theorem negEven (x : R) (k : Nat) : (-x)^(2*k+2) = x^(2*k+2) := by
  induction k with
  | zero => simp [Semiring.pow_two]; grind
  | succ k ih =>
    have he : 2*(k+1)+2=(2*k+2)+2 := by omega
    rw [he, Semiring.pow_add (-x) (2*k+2) 2, Semiring.pow_add x (2*k+2) 2,
      ih, Semiring.pow_two (-x), Semiring.pow_two x]
    grind

theorem evenPowPos (x : R) (k : Nat) (hx : x≠0) : 0 < x^(2*k+2) := by
  by_cases hp : 0<x
  · exact posPow x hp (2*k+2)
  · have hn : 0 < -x := by grind
    have h := posPow (-x) hn (2*k+2)
    rwa [negEven] at h

theorem evenPowNonneg (x : R) (k : Nat) : 0 ≤ x^(2*k+2) := by
  by_cases hx : x=0
  · rw [hx, show 2*k+2=2*k+1+1 by omega, Semiring.pow_succ (0:R) (2*k+1)]
    grind
  · have h := evenPowPos x k hx
    grind

-- Nonnegative weighted even powers, with strictness wherever both
-- the weight and the evaluated form are nonzero.
def weightedEven (xs : List (R × R)) (k : Nat) : R :=
  xs.foldr (fun q acc => q.1*q.2^(2*k+2)+acc) 0

theorem weightedEvenNonneg (xs : List (R × R)) (k : Nat)
    (ha : ∀ q ∈ xs, 0≤q.1) : 0≤weightedEven xs k := by
  induction xs with
  | nil => simp [weightedEven]
  | cons q qs ih =>
    have hp := OrderedRing.mul_nonneg (ha q (by simp)) (evenPowNonneg q.2 k)
    have h := ih (by intro a ha'; exact ha a (by simp [ha']))
    simp only [weightedEven,List.foldr_cons] at h ⊢
    grind

theorem weightedEvenZero (xs : List (R × R)) (k : Nat)
    (ha : ∀ q ∈ xs, 0≤q.1) (hz : weightedEven xs k=0) :
    ∀ q ∈ xs, q.1=0 ∨ q.2=0 := by
  induction xs with
  | nil => simp
  | cons q qs ih =>
    have hq := ha q (by simp)
    have htail : ∀ a ∈ qs, 0≤a.1 := by intro a h; exact ha a (by simp [h])
    have ht := weightedEvenNonneg qs k htail
    have hp := OrderedRing.mul_nonneg hq (evenPowNonneg q.2 k)
    simp only [weightedEven,List.foldr_cons] at hz ht hp
    have hzero : weightedEven qs k=0 := by unfold weightedEven; grind
    have hprod : q.1*q.2^(2*k+2)=0 := by grind
    intro a hm
    rcases List.mem_cons.mp hm with he | hmem
    · subst a
      by_cases hw : q.1=0
      · exact Or.inl hw
      by_cases hv : q.2=0
      · exact Or.inr hv
      have hwpos : 0<q.1 := by grind
      have h := OrderedRing.mul_pos hwpos (evenPowPos q.2 k hv)
      rw [hprod] at h
      grind
    · exact ih htail hzero a hmem

theorem positiveWeightZero (xs : List (R × R)) (k : Nat)
    (ha : ∀ q ∈ xs, 0<q.1) (hz : weightedEven xs k=0) :
    ∀ q ∈ xs, q.2=0 := by
  have h := weightedEvenZero xs k (by intro q hq; have hh:=ha q hq; grind) hz
  intro q hq
  have hh := ha q hq
  have hh2 := h q hq
  grind

-- The third moment with positive actual-point weights.  A vanishing
-- triple contraction forces every weighted square to vanish.
def tripleMoment (xs : List (R × R × R)) (k : Nat) : R :=
  xs.foldr (fun q acc => q.1*q.2.1*q.2.1*q.2.2^(2*k+2)+acc) 0

def secondMoment (xs : List (R × R × R)) (k : Nat) : R :=
  xs.foldr (fun q acc => q.2.1*q.2.1*q.2.2^(2*k+2)+acc) 0

theorem squareNonneg (x : R) : 0≤x*x := by
  by_cases hx : 0≤x
  · exact OrderedRing.mul_nonneg hx hx
  · have hn : 0≤-x := by grind
    have h := OrderedRing.mul_nonneg hn hn
    grind

theorem tripleNonneg (xs : List (R × R × R)) (k : Nat)
    (ha : ∀ q ∈ xs, 0<q.1) : 0≤tripleMoment xs k := by
  induction xs with
  | nil => simp [tripleMoment]
  | cons q qs ih =>
    have hq := ha q (by simp)
    have hs := OrderedRing.mul_nonneg (squareNonneg q.2.1) (evenPowNonneg q.2.2 k)
    have h := OrderedRing.mul_nonneg (show 0≤q.1 by grind) hs
    have ht := ih (by intro a hm; exact ha a (by simp [hm]))
    simp only [tripleMoment,List.foldr_cons] at ht ⊢
    grind

theorem tripleZeroSecondZero (xs : List (R × R × R)) (k : Nat)
    (ha : ∀ q ∈ xs, 0<q.1) (hz : tripleMoment xs k=0) :
    secondMoment xs k=0 := by
  induction xs with
  | nil => simp [secondMoment]
  | cons q qs ih =>
    have hq := ha q (by simp)
    have htail : ∀ a ∈ qs, 0<a.1 := by intro a hm; exact ha a (by simp [hm])
    have ht := tripleNonneg qs k htail
    have hs := OrderedRing.mul_nonneg (squareNonneg q.2.1) (evenPowNonneg q.2.2 k)
    have h := OrderedRing.mul_nonneg (show 0≤q.1 by grind) hs
    simp only [tripleMoment,List.foldr_cons] at hz ht
    have hzero : tripleMoment qs k=0 := by unfold tripleMoment; grind
    have hprod : q.1*q.2.1*q.2.1*q.2.2^(2*k+2)=0 := by grind
    have hs0 : q.2.1*q.2.1*q.2.2^(2*k+2)=0 := by
      by_cases h0 : q.2.1*q.2.1*q.2.2^(2*k+2)=0
      · exact h0
      · have hpos : 0<q.2.1*q.2.1*q.2.2^(2*k+2) := by grind
        have hh := OrderedRing.mul_pos hq hpos
        have he : q.1*(q.2.1*q.2.1*q.2.2^(2*k+2))=q.1*q.2.1*q.2.1*q.2.2^(2*k+2) := by grind
        rw [he,hprod] at hh
        grind
    have hh := ih htail hzero
    simp only [secondMoment,List.foldr_cons] at hh ⊢
    grind

-- Four-ray all-straddling chart: p.x=-1, q.x=1, p.y=q.y=1.
-- Both nontip singletons and both tips vanish; each possible join
-- has nonzero value, regardless of which sign table row is chosen.
theorem fourRayWitness (px qx py qy : R)
    (hpx : px= -1) (hqx : qx=1) (hpy : py=1) (hqy : qy=1) :
    px+py=0 ∧ qx-qy=0 ∧ py-qy=0 ∧ px+qx=0 ∧
    (py-qy+px≠0) ∧ (py-qy+qx≠0) ∧
    (px+qx+py≠0) ∧ (px+qx-qy≠0) := by
  have h : (0:R)<1 := OrderedRing.zero_lt_one
  grind

end Ordered

#print axioms weightedEvenNonneg
#print axioms weightedEvenZero
#print axioms positiveWeightZero
#print axioms squareNonneg
#print axioms tripleNonneg
#print axioms tripleZeroSecondZero
#print axioms fourRayWitness
end AwanTipSelector74
