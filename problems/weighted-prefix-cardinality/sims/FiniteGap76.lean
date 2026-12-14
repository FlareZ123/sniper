import Std
namespace FiniteGap76
variable {A B : Type}
def UD (C : List A → Prop) : Prop :=
  ∀ xs ys : List (List A), (∀ w ∈ xs, C w) → (∀ w ∈ ys, C w) →
    xs.flatten = ys.flatten → xs = ys

theorem flatten_map_words (f : A → B) (xs : List (List A)) :
    (xs.map (List.map f)).flatten = xs.flatten.map f := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.flatten_cons,List.map_append,ih]

theorem map_words_cancel (f : A → B) (r : B → A) (hr : ∀ b, f (r b) = b)
    (xs : List (List B)) :
    (xs.map (List.map r)).map (List.map f) = xs := by
  have one (w : List B) : (w.map r).map f = w := by
    induction w with
    | nil => rfl
    | cons b w ih => simp only [List.map_cons,hr,ih]
  induction xs with
  | nil => rfl
  | cons w ws ih => simp only [List.map_cons,one w,ih]

theorem quotientUD (f : A → B) (r : B → A) (hr : ∀ b, f (r b) = b)
    (C : List A → Prop) (D : List B → Prop) (hD : ∀ w, D w → C (w.map r))
    (hC : UD C) : UD D := by
  intro xs ys hx hy he
  have hx' : ∀ w ∈ xs.map (List.map r), C w := by
    intro w hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
    exact hD v (hx v hv)
  have hy' : ∀ w ∈ ys.map (List.map r), C w := by
    intro w hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
    exact hD v (hy v hv)
  have e : (xs.map (List.map r)).flatten = (ys.map (List.map r)).flatten := by
    rw [flatten_map_words,flatten_map_words,he]
  have hh := hC _ _ hx' hy' e
  have hmap := congrArg (List.map (List.map f)) hh
  simpa only [map_words_cancel f r hr] using hmap

theorem rotation_collision (s z u : List A) :
    (z ++ s ++ u) ++ z = z ++ (s ++ u ++ z) := by
  simp [List.append_assoc]

theorem rotate_perm (s u : List A) : (s ++ u).Perm (u ++ s) := List.perm_append_comm

#print axioms quotientUD
#print axioms rotation_collision
#print axioms rotate_perm
end FiniteGap76
