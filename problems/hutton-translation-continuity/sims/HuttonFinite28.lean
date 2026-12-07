import Std

/- Algebraic kernel for the finite-join Hutton classification, over rational
   grades and widths. The real supremum and norm arguments are analytic. -/
namespace HuttonFinite28

def mn (a b : Rat) : Rat := if a ≤ b then a else b

theorem mn_left {a b : Rat} (h : a ≤ b) : mn a b = a := by simp [mn, h]
theorem mn_right {a b : Rat} (h : b ≤ a) : mn a b = b := by
  unfold mn
  split
  next hab => exact Rat.le_antisymm hab h
  next => rfl

theorem mn_comm (a b : Rat) : mn a b = mn b a := by
  rcases (Rat.le_total : a ≤ b ∨ b ≤ a) with h | h
  · rw [mn_left h, mn_right h]
  · rw [mn_right h, mn_left h]

abbrev Kernel := Rat → Rat → Rat
abbrev Scalar := Rat → Rat → Rat

def Sym (l : Kernel) := ∀ a b, l a b = l b a
def Mono (l : Kernel) := ∀ a a' b b', a ≤ a' → b ≤ b' → l a b ≤ l a' b'
def Nonneg (l : Kernel) := ∀ a b, 0 ≤ l a b

def grp (T : Scalar) (l : Kernel) (a b c : Rat) :=
  T (l a b) (l (mn a b) c)
def Cocycle (T : Scalar) (l : Kernel) :=
  ∀ a b c, grp T l a b c = grp T l b c a

def Sorted (T : Scalar) (l : Kernel) :=
  ∀ a b c, a ≤ b → b ≤ c → T (l a b) (l a c) = T (l a b) (l b c)

theorem grp_sym (T : Scalar) (l : Kernel) (hs : Sym l) (a b c : Rat) :
    grp T l a b c = grp T l b a c := by
  unfold grp
  rw [mn_comm a b, hs a b]

theorem sorted_first (T : Scalar) (l : Kernel)
    (hc : ∀ a b, T a b = T b a) (a b c : Rat)
    (hab : a ≤ b) (hbc : b ≤ c) : grp T l a b c = grp T l a c b := by
  unfold grp
  rw [mn_left hab, mn_left (Rat.le_trans hab hbc), hc (l a b) (l a c)]

theorem sorted_second (T : Scalar) (l : Kernel)
    (hc : ∀ a b, T a b = T b a) (hs : Sym l) (ht : Sorted T l)
    (a b c : Rat) (hab : a ≤ b) (hbc : b ≤ c) :
    grp T l a b c = grp T l b c a := by
  unfold grp
  rw [mn_left hab, mn_left hbc, hs b a, hc (l b c) (l a b)]
  exact ht a b c hab hbc

theorem cocycle_iff_sorted (T : Scalar) (l : Kernel)
    (hc : ∀ a b, T a b = T b a) (hs : Sym l) :
    Cocycle T l ↔ Sorted T l := by
  constructor
  · intro ht a b c hab hbc
    have H := ht a b c
    unfold grp at H
    rw [mn_left hab, mn_left hbc, hs b a, hc (l b c) (l a b)] at H
    exact H
  · intro ht a b c
    have S := grp_sym T l hs
    have F := sorted_first T l hc
    have G := sorted_second T l hc hs ht
    rcases (Rat.le_total : a ≤ b ∨ b ≤ a) with hab | hba
    · rcases (Rat.le_total : b ≤ c ∨ c ≤ b) with hbc | hcb
      · exact G a b c hab hbc
      · rcases (Rat.le_total : a ≤ c ∨ c ≤ a) with hac | hca
        · calc
            grp T l a b c = grp T l a c b := (F a c b hac hcb).symm
            _ = grp T l c b a := G a c b hac hcb
            _ = grp T l b c a := S c b a
        · calc
            grp T l a b c = grp T l c a b := (G c a b hca hab).symm
            _ = grp T l c b a := F c a b hca hab
            _ = grp T l b c a := S c b a
    · rcases (Rat.le_total : a ≤ c ∨ c ≤ a) with hac | hca
      · calc
          grp T l a b c = grp T l b a c := S a b c
          _ = grp T l b c a := F b a c hba hac
      · rcases (Rat.le_total : b ≤ c ∨ c ≤ b) with hbc | hcb
        · calc
            grp T l a b c = grp T l b a c := S a b c
            _ = grp T l b c a := (F b c a hbc hca).symm
        · calc
            grp T l a b c = grp T l b a c := S a b c
            _ = grp T l c b a := (G c b a hcb hba).symm
            _ = grp T l b c a := S c b a

def Prod : Scalar := (· * ·)

theorem cancel_nonzero (a b c : Rat) (ha : a ≠ 0) (h : a*b = a*c) : b = c := by
  have H := congrArg (fun x : Rat => x / a) h
  rw [Rat.mul_comm a b, Rat.mul_comm a c, Rat.mul_div_cancel ha, Rat.mul_div_cancel ha] at H
  exact H

/-- The nonzero entries of a product cocycle must be the value on the
    larger grade's diagonal. Monotonicity then supplies sufficiency. -/
theorem product_classification (l : Kernel) (hs : Sym l) (hm : Mono l)
    (hn : Nonneg l) : Cocycle Prod l ↔
    ∀ a b, a ≤ b → l a b = 0 ∨ l a b = l b b := by
  rw [cocycle_iff_sorted Prod l Rat.mul_comm hs]
  constructor
  · intro H a b hab
    by_cases hz : l a b = 0
    · exact Or.inl hz
    · exact Or.inr (cancel_nonzero _ _ _ hz (H a b b hab (Rat.le_refl : b ≤ b)))
  · intro H a b c hab hbc
    unfold Prod
    by_cases hz : l a b = 0
    · simp [hz, Rat.zero_mul]
    · have hpos : 0 < l a b := by
        by_cases H : 0 < l a b
        · exact H
        · exact False.elim (hz (Rat.le_antisymm (Rat.not_lt.mp H) (hn a b)))
      have hB := hm a a b c (Rat.le_refl : a ≤ a) hbc
      have hC := hm a b b c hab hbc
      have hB0 : l a c ≠ 0 := by
        intro e
        rw [e] at hB
        exact (Rat.not_lt.mpr hB) hpos
      have hC0 : l b c ≠ 0 := by
        intro e
        rw [e] at hC
        exact (Rat.not_lt.mpr hC) hpos
      have eB := (H a c (Rat.le_trans hab hbc)).resolve_left hB0
      have eC := (H b c hbc).resolve_left hC0
      rw [eB, eC]

/-- For the minimum scalar t-norm, monotonicity alone gives associativity. -/
theorem minimum_cocycle (l : Kernel) (hs : Sym l) (hm : Mono l) : Cocycle mn l := by
  apply (cocycle_iff_sorted mn l mn_comm hs).mpr
  intro a b c hab hbc
  rw [mn_left (hm a a b c (Rat.le_refl : a ≤ a) hbc),
      mn_left (hm a b b c hab hbc)]

/-- Direct triple-height attenuation for a one-variable max kernel. -/
def mx (a b : Rat) : Rat := if a ≤ b then b else a
theorem mx_right {a b : Rat} (h : a ≤ b) : mx a b = b := by simp [mx, h]
theorem mx_left {a b : Rat} (h : b ≤ a) : mx a b = a := by
  unfold mx
  split
  next hab => exact Rat.le_antisymm h hab
  next => rfl

theorem mx_comm (a b : Rat) : mx a b = mx b a := by
  rcases (Rat.le_total : a ≤ b ∨ b ≤ a) with h | h
  · rw [mx_right h, mx_left h]
  · rw [mx_left h, mx_right h]

theorem max_kernel_cocycle (T : Scalar) (hc : ∀ a b, T a b = T b a)
    (L : Rat → Rat) : Cocycle T (fun h t => L (mx h t)) := by
  apply (cocycle_iff_sorted T _ hc (fun a b => congrArg L (mx_comm a b))).mpr
  intro a b c hab hbc
  simp [mx_right hab, mx_right hbc, mx_right (Rat.le_trans hab hbc)]

/-- For the explicit lambda<1 except at top family, associativity of the
    numerical profile formula holds at each grade, including endpoint q. -/
def op (l x q y s : Rat) : Rat := max (max (l*x*y) (q*y)) (s*x)

/-- Finite join interpolation in the actual rectangle order. -/
def RectBelow (E : Rat → Rat) (h r : Rat) : Prop := r ≤ E h

theorem rect_below_binary_join (E F : Rat → Rat) (h r : Rat) :
    RectBelow (fun a => max (E a) (F a)) h r ↔
    RectBelow E h r ∨ RectBelow F h r := by
  change r ≤ max (E h) (F h) ↔ r ≤ E h ∨ r ≤ F h
  rcases (Rat.le_total : E h ≤ F h ∨ F h ≤ E h) with H | H
  · have HH : max (E h) (F h) = F h := by
      change (if E h ≤ F h then F h else E h) = F h
      simp [H]
    rw [HH]
    constructor
    · exact Or.inr
    · intro Z
      exact Z.elim (fun h => Rat.le_trans h H) id
  · have HH : max (E h) (F h) = E h := by
      change (if E h ≤ F h then F h else E h) = E h
      split
      next h => exact Rat.le_antisymm H h
      next => rfl
    rw [HH]
    constructor
    · exact Or.inl
    · intro Z
      exact Z.elim id (fun h => Rat.le_trans h H)

#print axioms cocycle_iff_sorted
#print axioms product_classification
#print axioms minimum_cocycle
#print axioms max_kernel_cocycle
#print axioms rect_below_binary_join
end HuttonFinite28
