import Std

namespace MixedOverlap38

-- Arithmetic after the analytic cycle construction.
theorem mixedBudget (W LF LH CF m : Nat)
    (hW : W = LF + LH) (hLF : 2 * CF ≤ LF) (hm : m ≤ CF) :
    W - CF + LH / 6 ≤ W - m + (W - 2*m) / 6 := by omega

theorem outsideBudget (U W m : Nat) (_hU : 2 ≤ U) (hW : W ≤ m + (U-2)) :
    W - m ≤ U - 2 ∧ W - 2*m ≤ U - 2 := by omega

theorem capOneBudget (k p A U W m : Nat)
    (hp : p ≤ k) (hk : 1 ≤ k) (hA : A ≤ p) (hU : U = 3*k-p)
    (hW : W ≤ m + (U-2)) :
    A + (W-m) + (W-2*m)/6 ≤ 3*k-2 + (3*k-p-2)/6 := by omega

theorem sharpIfSaved (k p A U W m : Nat)
    (hp : p ≤ k) (hk : 1 ≤ k) (hA : A+1 ≤ p) (hU : U = 3*k-p)
    (hW : W ≤ m+(U-2)) : A+(W-m) ≤ 3*(k-1) := by omega

theorem chordBudget (s t u : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (hs : t+u=s+1) : (t-1)+(u-1)=s-1 := by omega

theorem smallHoleBudget (s : Nat) (hs : 2 ≤ s) (h5 : s ≤ 5) :
    (if s=2 then 1 else if s=5 then 5 else 3*(s-1)/2) ≤ s := by
  by_cases h : s = 2
  · simp [h]
  · by_cases h' : s = 5
    · simp [h, h']
    · simp [h, h']; omega

theorem doubledFive : 3*(5-1)/2-1=5 := by decide

-- The core-line exclusion used by the five-slot star. Lines are predicates;
-- equality of any two points in their intersection is a geometric premise.
theorem outsideIntersection {E : Type} (J K : E → Prop) (a c : E)
    (hInter : ∀ x, J x → K x → x = a) (hc : J c) (hne : c ≠ a) : ¬ K c := by
  intro h; exact hne (hInter c hc h)

-- If both near points were retained, forbidden present chords would put
-- two distinct points in the intersection of different lines.
theorem notBothNear {E : Type} (H M : E → Prop) (p q : E)
    (hInter : ∀ x y, H x → M x → H y → M y → x=y)
    (hp : H p) (hq : H q) (hne : p≠q) : ¬ (M p ∧ M q) := by
  intro h; exact hne (hInter p q hp h.1 hq h.2)

end MixedOverlap38
