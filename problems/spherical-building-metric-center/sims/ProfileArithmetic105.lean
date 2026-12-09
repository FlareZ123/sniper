import Std

namespace ProfileArithmetic105
abbrev Star := Option (Nat × Rat)

def same (s : Nat) (r : Rat) : Star := if r = 0 then none else some (s,r)
def radius : Star → Rat
  | none => 0
  | some (_,r) => r

def addStar : Star → Star → Star
  | none, y => y
  | x, none => x
  | some (s,r), some (t,w) =>
    if s = t then same s (r+w)
    else if r < w then same t (w-r)
    else same s (r-w)

def avoids (x : Star) (s : Nat) : Prop := ∀ b r, x = some (b,r) → b ≠ s

def positive (x : Star) : Prop := ∀ b r, x = some (b,r) → 0 < r

-- Transfer the complete radius profile to t using two labels absent from x.
theorem transfer (x : Star) (s t : Nat) (M : Rat)
    (hst : s ≠ t) (hs : avoids x s) (ht : avoids x t)
    (hp : positive x) (hM : radius x < M) (hMp : 0 < M) :
    addStar (addStar x (same s M)) (same t M) = same t (radius x) := by
  have hM0 : M ≠ 0 := by grind
  cases x with
  | none => simp [addStar, same, radius, hM0, hst, Rat.sub_self]
  | some p =>
    rcases p with ⟨b,r⟩
    have hbs := hs b r rfl
    have hbt := ht b r rfl
    have hr := hp b r rfl
    have hMr : r < M := hM
    have hsub : M-r ≠ 0 := by grind
    have hlt : M-r < M := by grind
    have he : M-(M-r)=r := by grind
    simp [addStar, same, radius, hM0, hbs, hst, hMr, hsub, hlt, he]
    rfl

def gap (x y : Rat) : Rat := if x < y then y-x else x-y

theorem gap_of_different_labels (s t : Nat) (x y : Rat)
    (hst : s ≠ t) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    radius (addStar (same s x) (same t y)) = gap x y := by
  by_cases hx0 : x=0
  · subst x
    by_cases hy0 : y=0
    · subst y; simp [addStar,same,radius,gap, Rat.sub_self]
    · have hp : (0 : Rat) < y := by grind
      simp [addStar,same,radius,gap,hy0,hp]
      grind
  · by_cases hy0 : y=0
    · subst y
      have hn : ¬ x < 0 := by grind
      simp [addStar,same,radius,gap,hx0,hn]
      grind
    · by_cases hlt : x < y
      · have hz : y-x ≠ 0 := by grind
        simp [addStar,same,radius,gap,hx0,hy0,hst,hlt,hz]
      · by_cases he : x-y=0
        · simp [addStar,same,radius,gap,hx0,hy0,hst,hlt,he]
        · simp [addStar,same,radius,gap,hx0,hy0,hst,hlt,he]

theorem gap_min (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    gap (x+y) (gap x y) = 2 * (if x < y then x else y) := by
  by_cases hxy : x < y
  · have hn : ¬ x+y < y-x := by grind
    simp [gap,hxy,hn]
    grind
  · have hn : ¬ x+y < x-y := by grind
    simp [gap,hxy,hn]
    grind

theorem gap_nonneg (x y : Rat) : 0 ≤ gap x y := by
  unfold gap
  split <;> grind

#print axioms transfer
#print axioms gap_of_different_labels
#print axioms gap_min
#print axioms gap_nonneg
end ProfileArithmetic105
