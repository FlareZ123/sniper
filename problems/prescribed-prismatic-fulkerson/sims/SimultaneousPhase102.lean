import Std

namespace SimultaneousPhase102

-- A red padding block is r0,b0,b1,r1 (0,1,2,3).
-- Its only internal blue edge is r0-r1. Blue phase edges are external bundles.
def redEdge (u v : Fin 4) : Prop := u.val + 1 = v.val ∨ v.val + 1 = u.val

def blueEdge (u v : Fin 4) : Prop := (u = 0 ∧ v = 3) ∨ (u = 3 ∧ v = 0)

inductive AltPath : Bool → Fin 4 → Fin 4 → List (Fin 4) → Prop
  | nil (c : Bool) (u : Fin 4) : AltPath c u u []
  | red {u v w : Fin 4} {tail : List (Fin 4)} :
      redEdge u v → AltPath false v w tail → AltPath true u w (v :: tail)
  | blue {u v w : Fin 4} {tail : List (Fin 4)} :
      blueEdge u v → AltPath true v w tail → AltPath false u w (v :: tail)

theorem noBlueAtB0 (v : Fin 4) : ¬ blueEdge 1 v := by
  simp [blueEdge]
theorem noBlueAtB1 (v : Fin 4) : ¬ blueEdge 2 v := by
  simp [blueEdge]
theorem redFromR0 {v : Fin 4} (h : redEdge 0 v) : v = 1 := by
  apply Fin.ext
  simp [redEdge] at h
  omega
theorem redFromR1 {v : Fin 4} (h : redEdge 3 v) : v = 2 := by
  apply Fin.ext
  simp [redEdge] at h
  have := v.isLt
  omega

theorem noIncomingReturn0 (l : List (Fin 4)) : ¬ AltPath true 0 3 l := by
  intro h
  cases h with
  | red e t =>
    have he := redFromR0 e
    subst_vars
    cases t with
    | blue e _ => exact noBlueAtB0 _ e

theorem noIncomingReturn1 (l : List (Fin 4)) : ¬ AltPath true 3 0 l := by
  intro h
  cases h with
  | red e t =>
    have he := redFromR1 e
    subst_vars
    cases t with
    | blue e _ => exact noBlueAtB1 _ e

-- Counting the two odd-position hole sets in a common interval.
theorem intersectOddHoles (s a b both union : Nat)
    (hs : s % 2 = 1) (ha : a = s / 2 + 1) (hb : b = s / 2 + 1)
    (hu : union ≤ s) (hinc : a + b = union + both) : 0 < both := by omega
theorem evenRemainder (s i : Nat) (hs : s % 2 = 1) (hi : i % 2 = 0) (h : i < s) :
    i % 2 = 0 ∧ (s - i - 1) % 2 = 0 := by omega

-- A short common interval without a complete spacer has at most
-- eleven labels from each neighboring spacer and five old labels.
theorem intervalBound (a b c : Nat) (ha : a ≤ 11) (hb : b ≤ 11) (hc : c ≤ 5) :
    a + b + c ≤ 27 := by omega
theorem threeCyclesCut (a b c : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) :
    ¬ a + b + c ≤ 4 := by omega

-- Both nontransfer cases in the swap surgery are strictly too long.
theorem crossTwoLong (ell p q : Nat) (h : 2 ≤ ell)
    (hp : ell - 1 ≤ p) (hq : ell - 1 ≤ q) : ell < p + q + 2 := by omega
theorem crossFourLong (ell p q : Nat) (h : 2 ≤ ell)
    (hp : ell - 2 ≤ p) (hq : ell - 2 ≤ q) : ell < p + q + 4 := by omega

#print axioms noIncomingReturn0
#print axioms noIncomingReturn1
#print axioms intersectOddHoles
#print axioms evenRemainder
#print axioms intervalBound
#print axioms threeCyclesCut
#print axioms crossTwoLong
#print axioms crossFourLong
end SimultaneousPhase102
