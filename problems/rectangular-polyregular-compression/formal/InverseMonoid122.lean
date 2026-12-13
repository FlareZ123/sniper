import Std

namespace InverseMonoid122

abbrev PMap (α : Type) := α → Option α

def mul (f g : PMap α) : PMap α := fun x => (f x).bind g

def Restr (f m : PMap α) : Prop := ∀ x y, f x = some y → m x = some y

def PInjective (m : PMap α) : Prop :=
  ∀ x y z, m x = some z → m y = some z → x = y

def InvGraph (f n : PMap α) : Prop := ∀ x y, f x = some y ↔ n y = some x

theorem sandwich_restriction (f m n : PMap α)
    (hr : Restr f m) (hm : PInjective m) (hn : InvGraph f n) :
    mul (mul m n) m = f := by
  funext x
  cases hfx : f x with
  | some y =>
    have hmx := hr x y hfx
    have hny := (hn x y).mp hfx
    simp [mul, hmx, hny, hfx]
  | none =>
    cases hmx : m x with
    | none => simp [mul, hmx, hfx]
    | some y =>
      cases hny : n y with
      | none => simp [mul, hmx, hny, hfx]
      | some z =>
        have hfz := (hn z y).mpr hny
        have hmz := hr z y hfz
        have hxz := hm x z y hmx hmz
        rw [← hxz] at hfz
        rw [hfx] at hfz
        contradiction

theorem reverse_sandwich (f m n : PMap α)
    (hr : Restr f m) (hn : InvGraph f n) : mul (mul n m) n = n := by
  funext x
  cases hnx : n x with
  | none => simp [mul, hnx]
  | some y =>
    have hfy := (hn y x).mpr hnx
    have hmy := hr y x hfy
    simp [mul, hnx, hmy]

theorem restriction_inverse (f m fi mi : PMap α)
    (hr : Restr f m) (hf : InvGraph f fi) (hm : InvGraph m mi) :
    Restr fi mi := by
  intro x y h
  exact (hm y x).mp (hr y x ((hf y x).mpr h))

theorem mul_assoc (f g h : PMap α) : mul (mul f g) h = mul f (mul g h) := by
  funext x
  cases hx : f x <;> simp [mul, hx]

theorem restriction_trans (f g h : PMap α) (hfg : Restr f g) (hgh : Restr g h) :
    Restr f h := fun x y hxy => hgh x y (hfg x y hxy)

def Inside (l r p : Nat) : Prop := l ≤ p ∧ p ≤ r

theorem interval_left_cross (al ar bl br p : Nat)
    (ha : Inside al ar p) (hb : Inside bl br p)
    (hAB : ¬ (bl ≤ al ∧ ar ≤ br)) (hBA : ¬ (al ≤ bl ∧ br ≤ ar)) :
    (bl < al ∧ br < ar) ∨ (al < bl ∧ ar < br) := by
  unfold Inside at ha hb
  omega

theorem left_cross_contains_left (al ar bl br p : Nat)
    (ha : Inside al ar p) (hb : Inside bl br p) (h : bl < al) :
    Inside bl br al := by
  unfold Inside at *
  omega

theorem right_cross_contains_right (al ar bl br p : Nat)
    (ha : Inside al ar p) (hb : Inside bl br p) (h : ar < br) :
    Inside bl br ar := by
  unfold Inside at *
  omega

#print axioms sandwich_restriction
#print axioms reverse_sandwich
#print axioms restriction_inverse
#print axioms mul_assoc
#print axioms restriction_trans
#print axioms interval_left_cross
#print axioms left_cross_contains_left
#print axioms right_cross_contains_right

end InverseMonoid122
