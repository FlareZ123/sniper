import Std

inductive Walk {α : Type} (R : α → α → Prop) : Nat → α → α → Prop where
  | nil (a : α) : Walk R 0 a a
  | cons {n : Nat} {a b z : α} (hab : R a b) (tail : Walk R n b z) :
      Walk R (n + 1) a z

inductive StrictChain : Nat → Nat → Nat → Prop where
  | nil (x : Nat) : StrictChain 0 x x
  | cons {n x y z : Nat} (hxy : y < x) (tail : StrictChain n y z) :
      StrictChain (n + 1) x z

theorem StrictChain.drop : ∀ {n x y : Nat}, StrictChain n x y → 0 < n → y < x := by
  intro n x y h
  induction h with
  | nil x =>
      intro hn
      omega
  | @cons n x y z hxy tail ih =>
      intro hn
      cases n with
      | zero =>
          cases tail with
          | nil _ => simpa using hxy
      | succ n =>
          have htail : z < y := ih (by omega)
          exact Nat.lt_trans htail hxy

theorem no_closed_strict_chain {n x : Nat} (h : StrictChain (n + 1) x x) : False := by
  have hlt : x < x := StrictChain.drop h (by omega)
  exact Nat.lt_irrefl x hlt

theorem path_strict {α : Type} {R : α → α → Prop} {f : α → Nat}
    {n : Nat} {a z t : α} (h : Walk R (n + 1) a z) (hclose : R z t)
    (hdesc : ∀ x y w, R x y → R y w → f x > f y) :
    StrictChain (n + 1) (f a) (f z) := by
  induction n generalizing a z t with
  | zero =>
      cases h with
      | cons hab tail =>
          cases tail with
          | nil _ =>
              exact StrictChain.cons (hdesc a z t hab hclose) (StrictChain.nil _)
  | succ n ih =>
      cases h with
      | cons hab tail =>
          have hrest := ih tail hclose
          cases tail with
          | cons hbc tail2 =>
              exact StrictChain.cons (hdesc _ _ _ hab hbc) hrest

theorem no_directed_cycle_of_two_step_descent {α : Type} {R : α → α → Prop}
    {f : α → Nat} {n : Nat} {a : α}
    (hcycle : Walk R (n + 2) a a)
    (hdesc : ∀ x y z, R x y → R y z → f x > f y) : False := by
  cases hcycle with
  | cons hab tail =>
      have hchain : StrictChain (n + 2) (f a) (f a) :=
        path_strict (Walk.cons hab tail) hab hdesc
      exact no_closed_strict_chain hchain

#print axioms no_directed_cycle_of_two_step_descent
