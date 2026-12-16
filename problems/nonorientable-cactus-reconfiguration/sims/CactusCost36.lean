import Std

namespace CactusCost36

/- A chunk relocation costs at most c(a) geometric moves.  No-op
   relocations can simply be skipped in a realization. -/
inductive Move {α : Type} (c : α → Nat) : Nat → List α → List α → Prop where
  | move (a : α) (p q r s : List α) (same : p ++ q = r ++ s) :
      Move c (c a) (p ++ a :: q) (r ++ a :: s)

inductive Route {α : Type} (c : α → Nat) : Nat → List α → List α → Prop where
  | refl (xs : List α) : Route c 0 xs xs
  | step {k l : Nat} {xs ys zs : List α} :
      Move c k xs ys → Route c l ys zs → Route c (k+l) xs zs

theorem move_cons {α : Type} {c : α → Nat} (a : α) {k : Nat} {xs ys : List α}
    (h : Move c k xs ys) : Move c k (a::xs) (a::ys) := by
  cases h with
  | move b p q r s same =>
    exact Move.move b (a::p) q (a::r) s (congrArg (List.cons a) same)

theorem route_cons {α : Type} {c : α → Nat} (a : α) {k : Nat} {xs ys : List α}
    (h : Route c k xs ys) : Route c k (a::xs) (a::ys) := by
  induction h with
  | refl xs => exact Route.refl _
  | step h _ ih => exact Route.step (move_cons a h) ih

/- Process the desired suffix from its head: pay for the selected
   chunk exactly once, then never move that fixed prefix again. -/
theorem weighted_perm_route {α : Type} (c : α → Nat) (ys : List α)
    (xs : List α) (h : xs.Perm ys) : Route c (ys.map c).sum xs ys := by
  induction ys generalizing xs with
  | nil =>
    have he : xs = [] := List.eq_nil_of_length_eq_zero (by simpa using h.length_eq)
    subst xs
    exact Route.refl _
  | cons a ys ih =>
    have ha : a ∈ xs := h.mem_iff.mpr (by simp)
    obtain ⟨p,q,hp⟩ := List.append_of_mem ha
    subst xs
    have hm : (p ++ a :: q).Perm (a :: (p ++ q)) := List.perm_middle
    have hh : (p ++ q).Perm ys := (hm.symm.trans h).cons_inv
    have hs : Move c (c a) (p ++ a :: q) (a :: (p ++ q)) :=
      Move.move a p q [] (p ++ q) rfl
    simpa only [List.map_cons, List.sum_cons] using
      Route.step hs (route_cons a (ih (p ++ q) hh))

theorem anchored_weighted_route {α : Type} (c : α → Nat) (a : α)
    {xs ys : List α} (h : xs.Perm ys) :
    Route c (ys.map c).sum (a::xs) (a::ys) :=
  route_cons a (weighted_perm_route c ys xs h)

/- Aggregate accounting: b bridges, e cycle edges, k cycles.
   First normalization and sign adjustment each cost <= e+k.
   Weighted chunk relocation costs <= 2*b+3*e over all vertices.
   Every cycle has length >=3.  This is the bound for ONE input
   to reach its prescribed disk type; it excludes braid-orbit moves. -/
theorem cactus_normalization_bound (b e k first signs chunks : Nat)
    (hk : 3*k ≤ e) (hf : first ≤ e+k) (hs : signs ≤ e+k)
    (hc : chunks ≤ 2*b+3*e) : first+signs+chunks ≤ 6*(b+e) := by
  omega

theorem cactus_normalization_sharper (b e k first signs chunks : Nat)
    (hf : first ≤ e+k) (hs : signs ≤ e+k)
    (hc : chunks ≤ 2*b+3*e) : first+signs+chunks ≤ 2*b+5*e+2*k := by
  omega

#print axioms move_cons
#print axioms route_cons
#print axioms weighted_perm_route
#print axioms anchored_weighted_route
#print axioms cactus_normalization_bound
#print axioms cactus_normalization_sharper
end CactusCost36
