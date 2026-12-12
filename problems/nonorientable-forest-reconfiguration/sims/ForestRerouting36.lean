import Std

namespace ForestRerouting36

/-- Three sides of a rectangular return connector, in collar coordinates.
The depths and widths are positive. All coordinates are rational here; the
geometric argument is order-theoretic and applies unchanged to real charts. -/
def Return (a h x y : Rat) : Prop :=
  (x = -a ∧ 0 ≤ y ∧ y ≤ h) ∨
  (y = h ∧ -a ≤ x ∧ x ≤ a) ∨
  (x = a ∧ 0 ≤ y ∧ y ≤ h)

/-- The older arm enters the collar at x=b and continues inward. -/
def Old (b x y : Rat) : Prop := x = b ∧ 0 ≤ y

theorem nestedReturns {a b h k x y : Rat}
    (ha : 0 < a) (_hh : 0 < h) (hab : a < b) (hhk : h < k)
    (u : Return a h x y) (v : Return b k x y) : False := by
  unfold Return at u v
  rcases u with u | u | u <;> rcases v with v | v | v <;> grind

theorem laterOldAvoided {a b h x y : Rat}
    (ha : 0 < a) (hab : a < b)
    (u : Return a h x y) (v : Old b x y) : False := by
  unfold Return at u
  unfold Old at v
  rcases u with u | u | u <;> grind

theorem earlierOldCrossed {a b h : Rat}
    (hb : 0 < b) (hba : b ≤ a) (hh : 0 ≤ h) :
    Return a h b h ∧ Old b b h := by
  unfold Return Old
  constructor
  · right; left; grind
  · exact ⟨rfl, hh⟩

/-- At each prefix of the prescribed redraw order all differently labelled
new-new and new-old collar pairs are disjoint. No upper bound on degree. -/
theorem safePrefix {w depth : Nat → Rat}
    (hw : ∀ i, 0 < w i) (hd : ∀ i, 0 < depth i)
    (sw : ∀ i j, i < j → w i < w j)
    (sd : ∀ i j, i < j → depth i < depth j)
    (k i j : Nat) (hij : i ≠ j) (hi : i < k)
    (x y : Rat) (u : Return (w i) (depth i) x y)
    (v : if j < k then Return (w j) (depth j) x y else Old (w j) x y) : False := by
  by_cases hj : j < k
  · simp [hj] at v
    rcases Nat.lt_or_gt_of_ne hij with h | h
    · exact nestedReturns (hw i) (hd i) (sw i j h) (sd i j h) u v
    · exact nestedReturns (hw j) (hd j) (sw j i h) (sd j i h) v u
  · simp [hj] at v
    have h : i < j := by omega
    exact laterOldAvoided (hw i) (sw i j h) u v

/-- Reversal of the band attachment preserves distinctness of track ports. -/
theorem reversalDistinct (d i j : Nat) (hi : i < d) (hj : j < d)
    (hne : i ≠ j) : d - 1 - i ≠ d - 1 - j := by omega

/-- An abstract group-law consequence. This avoids importing a group library:
only associative multiplication, identity, and right/left inverses are used.
The cited rho relation expresses the inverse peripheral generator as a word. -/
structure GroupLaws (G : Type) where
  mul : G → G → G
  e : G
  inv : G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  e_mul : ∀ a, mul e a = a
  mul_e : ∀ a, mul a e = a
  inv_mul : ∀ a, mul (inv a) a = e
  mul_inv : ∀ a, mul a (inv a) = e

section
variable {G : Type} (L : GroupLaws G)
local infixl:70 " ⬝ " => L.mul
local notation "ι" => L.inv
local notation "𝟙" => L.e

theorem peripheralElimination (a b c : G)
    (h : a ⬝ b ⬝ ι a = ι b ⬝ ι c ⬝ b ⬝ b) :
    b ⬝ a ⬝ b ⬝ ι a ⬝ ι b ⬝ ι b = ι c := by
  calc
    b ⬝ a ⬝ b ⬝ ι a ⬝ ι b ⬝ ι b =
        b ⬝ (a ⬝ b ⬝ ι a) ⬝ ι b ⬝ ι b := by simp only [L.assoc]
    _ = b ⬝ (ι b ⬝ ι c ⬝ b ⬝ b) ⬝ ι b ⬝ ι b := by rw [h]
    _ = (b ⬝ ι b) ⬝ ι c ⬝ b ⬝ b ⬝ ι b ⬝ ι b := by simp only [L.assoc]
    _ = ι c ⬝ b ⬝ b ⬝ ι b ⬝ ι b := by rw [L.mul_inv, L.e_mul]
    _ = ι c ⬝ b ⬝ (b ⬝ ι b) ⬝ ι b := by simp only [L.assoc]
    _ = ι c ⬝ b ⬝ ι b := by rw [L.mul_inv, L.mul_e]
    _ = ι c ⬝ (b ⬝ ι b) := by rw [L.assoc]
    _ = ι c := by rw [L.mul_inv, L.mul_e]
end

#print axioms nestedReturns
#print axioms laterOldAvoided
#print axioms earlierOldCrossed
#print axioms safePrefix
#print axioms reversalDistinct
#print axioms peripheralElimination

/-- Forgetting auxiliary marked edges preserves a finite path when a
single augmented move projects either to equality or to one original move. -/
inductive Reach {A : Type} (step : A → A → Prop) : A → A → Prop where
  | refl (a : A) : Reach step a a
  | next {a b c : A} : Reach step a b → step b c → Reach step a c

theorem projectReach {A B : Type} {stepA : A → A → Prop}
    {stepB : B → B → Prop} (f : A → B)
    (hf : ∀ a b, stepA a b → f a = f b ∨ stepB (f a) (f b))
    {a b : A} (h : Reach stepA a b) : Reach stepB (f a) (f b) := by
  induction h with
  | refl => exact Reach.refl _
  | @next b c _ hbc ih =>
    rcases hf b c hbc with heq | hm
    · exact heq ▸ ih
    · exact Reach.next ih hm

#print axioms projectReach
end ForestRerouting36
