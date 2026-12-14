import Std

namespace MarkedHyperplane56

def bx (xs : List Bool) : Bool := xs.foldr Bool.xor false

theorem bx_xor {α : Type} (ls : List α) (f g : α → Bool) :
    bx (ls.map (fun x => f x ^^ g x)) = (bx (ls.map f) ^^ bx (ls.map g)) := by
  induction ls with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons] at ih ⊢
    rw [ih]
    cases f x <;> cases g x <;> cases (xs.map f).foldr Bool.xor false <;>
      cases (xs.map g).foldr Bool.xor false <;> rfl

theorem bx_congr {α : Type} (ls : List α) (f g : α → Bool)
    (h : ∀ i ∈ ls, f i = g i) : bx (ls.map f) = bx (ls.map g) := by
  induction ls with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons]
    rw [h x (by simp)]
    exact congrArg (Bool.xor (g x)) (ih (fun y hy => h y (by simp [hy])))

def dot {α : Type} (ls : List α) (f g : α → Bool) : Bool :=
  bx (ls.map (fun i => f i && g i))

theorem dot_add_right {α : Type} (ls : List α) (f g h : α → Bool) :
    dot ls f (fun i => g i ^^ h i) = (dot ls f g ^^ dot ls f h) := by
  unfold dot
  rw [← bx_xor]
  apply bx_congr
  intro i _
  change (f i && (g i ^^ h i)) = ((f i && g i) ^^ (f i && h i))
  cases f i <;> cases g i <;> cases h i <;> rfl

theorem dot_self {α : Type} (ls : List α) (f : α → Bool) :
    dot ls f f = bx (ls.map f) := by
  unfold dot
  apply bx_congr
  intro i _
  cases f i <;> rfl

theorem dot_comm {α : Type} (ls : List α) (f g : α → Bool) :
    dot ls f g = dot ls g f := by
  unfold dot
  apply bx_congr
  intro i _
  exact Bool.and_comm _ _

theorem dot_one {α : Type} (ls : List α) (f : α → Bool) :
    dot ls f (fun _ => true) = bx (ls.map f) := by
  unfold dot
  apply bx_congr
  intro i _
  cases f i <;> rfl

-- The two passive partners have the same dot profile on the active hyperplane.
theorem passive_partners {α : Type} (ls : List α) (u v w : α → Bool)
    (he : bx (ls.map v) = false) (hw : dot ls v w = true) :
    dot ls v (fun i => u i ^^ w i) = (dot ls v u ^^ true) ∧
    dot ls v (fun i => (u i ^^ w i) ^^ true) = (dot ls v u ^^ true) := by
  constructor
  · rw [dot_add_right, hw]
  · rw [dot_add_right, dot_add_right, hw, dot_one, he]
    cases dot ls v u <;> rfl

theorem symmetric_profile {α : Type} (ls : List α) (u v w : α → Bool)
    (hu : dot ls u w = true) (hv : dot ls v w = true) :
    dot ls v (fun i => u i ^^ w i) = dot ls u (fun i => v i ^^ w i) := by
  rw [dot_add_right, dot_add_right, hu, hv, dot_comm ls v u]

theorem profile_diagonal {α : Type} (ls : List α) (u w : α → Bool)
    (he : bx (ls.map u) = false) (hw : dot ls u w = true) :
    dot ls u (fun i => u i ^^ w i) = true := by
  rw [dot_add_right, dot_self, he, hw]
  rfl

-- Active/passive cross terms can be completed to whole-pool cross terms,
-- at the cost of the product of active flags, since opposite arcs sum to 1.
theorem cross_completion (x y a b : Bool) (hab : (a ^^ b) = true) :
    (((x && !y) && a) ^^ ((y && !x) && b)) =
      (((x && a) ^^ (y && b)) ^^ (x && y)) := by
  cases x <;> cases y <;> cases a <;> cases b <;> simp_all

theorem bx_and_const {α : Type} (ls : List α) (f : α → Bool) (a : Bool) :
    bx (ls.map (fun i => a && f i)) = (a && bx (ls.map f)) := by
  induction ls with
  | nil => cases a <;> rfl
  | cons i is ih =>
    simp only [List.map_cons, bx, List.foldr_cons] at ih ⊢
    rw [ih]
    cases a <;> cases f i <;> cases (is.map f).foldr Bool.xor false <;> rfl

-- Sum of the cross completion costs is zero for even active sets.
theorem cross_correction {α β : Type} (xs : List α) (ys : List β)
    (f : α → Bool) (g : β → Bool)
    (hg : bx (ys.map g) = false) :
    bx (xs.map (fun x => bx (ys.map (fun y => f x && g y)))) = false := by
  have h : ∀ x ∈ xs, bx (ys.map (fun y => f x && g y)) = (f x && bx (ys.map g)) := by
    intro x _
    apply bx_and_const
  rw [bx_congr xs _ _ h]
  rw [hg]
  have h' : ∀ x ∈ xs, (f x && false) = false := by
    intro x _
    cases f x <;> rfl
  rw [bx_congr xs _ (fun _ => false) h']
  have hz : ∀ (zs : List α), bx (zs.map (fun _ => false)) = false := by
    intro zs
    induction zs with
    | nil => rfl
    | cons x zs ih =>
      simp only [List.map_cons, bx, List.foldr_cons] at ih ⊢
      rw [ih]
      rfl
  exact hz xs

#print axioms passive_partners
#print axioms symmetric_profile
#print axioms profile_diagonal
#print axioms cross_completion
#print axioms cross_correction
end MarkedHyperplane56
