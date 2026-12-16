import Std

namespace Overlap129

def bx (xs : List Bool) : Bool := xs.foldr Bool.xor false

theorem bx_append (xs ys : List Bool) : bx (xs ++ ys) = (bx xs ^^ bx ys) := by
  induction xs with
  | nil => simp [bx]
  | cons x xs ih =>
    simp only [List.cons_append, bx, List.foldr_cons] at ih ⊢
    rw [ih]
    cases x <;> cases xs.foldr Bool.xor false <;> cases ys.foldr Bool.xor false <;> rfl

theorem bx_pointwise {α : Type} (xs : List α) (f g : α → Bool) :
    bx (xs.map (fun x => f x ^^ g x)) = (bx (xs.map f) ^^ bx (xs.map g)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons] at ih ⊢
    rw [ih]
    cases f x <;> cases g x <;> cases (xs.map f).foldr Bool.xor false <;>
      cases (xs.map g).foldr Bool.xor false <;> rfl

theorem bx_const {α : Type} (xs : List α) (b : Bool) :
    bx (xs.map (fun _ => b)) = (if xs.length % 2 = 1 then b else false) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (b ^^ bx (xs.map (fun _ => b))) = _
    rw [ih]
    simp only [List.length_cons]
    have h : xs.length % 2 = 0 ∨ xs.length % 2 = 1 := by omega
    rcases h with h | h
    · have h' : (xs.length + 1) % 2 = 1 := by omega
      simp [h, h']
    · have h' : (xs.length + 1) % 2 ≠ 1 := by omega
      simp [h, h']

theorem bx_congr {α : Type} (xs : List α) (f g : α → Bool)
    (h : ∀ x ∈ xs, f x = g x) : bx (xs.map f) = bx (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons]
    rw [h x (by simp)]
    have hh := ih (fun y hy => h y (by simp [hy]))
    exact congrArg (Bool.xor (g x)) hh

def cut {α : Type} (a : α → α → Bool) (xs ys : List α) : Bool :=
    bx (xs.map (fun x => bx (ys.map (a x))))

theorem cut_append_right {α : Type} (a : α → α → Bool) (xs ys zs : List α) :
    cut a xs (ys ++ zs) = (cut a xs ys ^^ cut a xs zs) := by
  unfold cut
  rw [← bx_pointwise]
  apply bx_congr
  intro x hx
  simp only [List.map_append]
  exact bx_append _ _

theorem cut_swap {α : Type} (a : α → α → Bool) (xs ys : List α) :
    cut a xs ys = cut (fun x y => a y x) ys xs := by
  induction xs with
  | nil =>
    change false = bx (ys.map (fun _ => false))
    rw [bx_const]
    simp
  | cons x xs ih =>
    change (bx (ys.map (a x)) ^^ cut a xs ys) = _
    rw [ih]
    unfold cut
    rw [← bx_pointwise]
    apply bx_congr
    intro y hy
    rfl

theorem cut_xor {α : Type} (a b : α → α → Bool) (xs ys : List α) :
    cut (fun x y => a x y ^^ b x y) xs ys = (cut a xs ys ^^ cut b xs ys) := by
  unfold cut
  rw [← bx_pointwise]
  apply bx_congr
  intro x hx
  exact bx_pointwise ys (a x) (b x)

/-- Cross-arc parity of two odd disjoint blocks is opposite under reversal. -/
theorem odd_cut_opposite {α : Type} (a : α → α → Bool) (xs ys : List α)
    (hskew : ∀ x ∈ xs, ∀ y ∈ ys, (a x y ^^ a y x) = true)
    (hx : xs.length % 2 = 1) (hy : ys.length % 2 = 1) :
    (cut a xs ys ^^ cut a ys xs) = true := by
  rw [cut_swap a ys xs, ← cut_xor]
  unfold cut
  calc
    _ = bx (xs.map (fun _ => true)) := by
      apply bx_congr
      intro x hxm
      calc
        _ = bx (ys.map (fun _ => true)) := by
          apply bx_congr
          intro y hym
          exact hskew x hxm y hym
        _ = true := by simp [bx_const, hy]
    _ = true := by simp [bx_const, hx]

/-- A deleted odd block is colored by its total outgoing degree parity in the full pool.
For two disjoint odd omissions, success of both complements forces opposite colors.
The order of the lists in each full-pool sum is immaterial (XOR is commutative). -/
theorem successful_omissions_opposite {α : Type} (a : α → α → Bool)
    (xs ys zs : List α) (c : Bool)
    (hskew : ∀ x ∈ xs, ∀ y ∈ ys, (a x y ^^ a y x) = true)
    (hx : xs.length % 2 = 1) (hy : ys.length % 2 = 1)
    (hsx : ∀ x ∈ xs, bx ((xs ++ zs).map (a x)) = c)
    (hsy : ∀ y ∈ ys, bx ((ys ++ zs).map (a y)) = c) :
    (cut a xs ((xs ++ zs) ++ ys) ^^ cut a ys ((ys ++ zs) ++ xs)) = true := by
  rw [cut_append_right a xs (xs ++ zs) ys, cut_append_right a ys (ys ++ zs) xs]
  have ax : cut a xs (xs ++ zs) = c := by
    unfold cut
    rw [bx_congr _ _ (fun _ => c) hsx, bx_const]
    simp [hx]
  have ay : cut a ys (ys ++ zs) = c := by
    unfold cut
    rw [bx_congr _ _ (fun _ => c) hsy, bx_const]
    simp [hy]
  rw [ax, ay]
  have hh := odd_cut_opposite a xs ys hskew hx hy
  cases c <;> cases h1 : cut a xs ys <;> cases h2 : cut a ys xs <;> simp [h1, h2] at hh ⊢

#print axioms odd_cut_opposite
#print axioms successful_omissions_opposite
end Overlap129
