import Std.Tactic
namespace TagCompression62

def PF {A : Type} (P : List A -> Prop) : Prop :=
  forall u v : List A, P u -> P v -> (Exists fun z => v = u ++ z) -> u = v

def parses {A : Type} : List (List A -> Prop) -> List (List A) -> Prop
  | [], [] => True
  | P::Ps, u::us => P u /\ parses Ps us
  | _, _ => False

theorem prefix_compare {A : Type} (u v x y : List A)
    (he : u ++ x = v ++ y) :
    (Exists fun z => v = u ++ z) \/ (Exists fun z => u = v ++ z) := by
  induction u generalizing v with
  | nil => exact Or.inl (Exists.intro v rfl)
  | cons a us ih =>
    cases v with
    | nil => exact Or.inr (Exists.intro (a::us) rfl)
    | cons b vs =>
      simp only [List.cons_append, List.cons.injEq] at he
      rcases he with ⟨hab, hrest⟩
      subst b
      rcases ih vs hrest with h|h
      · obtain ⟨z,hz⟩ := h
        exact Or.inl (Exists.intro z (by simp [hz]))
      · obtain ⟨z,hz⟩ := h
        exact Or.inr (Exists.intro z (by simp [hz]))

theorem parse_unique {A : Type} (Ps : List (List A -> Prop))
    (hp : forall P, P ∈ Ps -> PF P)
    (xs ys : List (List A)) (x y : List A)
    (hx : parses Ps xs) (hy : parses Ps ys)
    (he : xs.flatten ++ x = ys.flatten ++ y) : xs = ys /\ x = y := by
  induction Ps generalizing xs ys with
  | nil =>
    cases xs <;> cases ys <;> simp [parses] at hx hy
    simpa using he
  | cons P Ps ih =>
    cases xs with
    | nil => simp [parses] at hx
    | cons u us =>
      cases ys with
      | nil => simp [parses] at hy
      | cons v vs =>
        simp only [parses] at hx hy
        simp only [List.flatten_cons, List.append_assoc] at he
        have pf := hp P (by simp)
        have huv : u = v := by
          rcases prefix_compare u v (us.flatten++x) (vs.flatten++y) he with h|h
          · exact pf u v hx.1 hy.1 h
          · exact (pf v u hy.1 hx.1 h).symm
        subst v
        have hr := List.append_cancel_left he
        have hPs : forall Q, Q ∈ Ps -> PF Q := by
          intro Q hQ
          exact hp Q (by simp [hQ])
        obtain ⟨h1,h2⟩ := ih hPs us vs hx.2 hy.2 hr
        simp [h1,h2]

theorem reorder_injective {A : Type} (E : List A -> Prop) (hE : PF E)
    (S : List A -> List A -> Prop) (hS : forall u, E u -> PF (S u))
    (k : Nat) (as bs us vs : List (List A)) (x y : List A)
    (ha : parses (List.replicate k E) as) (hb : parses (List.replicate k E) bs)
    (hu : parses (as.map S) us) (hv : parses (bs.map S) vs)
    (hTag : forall a, a ∈ as -> E a)
    (he : as.flatten ++ us.flatten ++ x = bs.flatten ++ vs.flatten ++ y) :
    as = bs /\ us = vs /\ x = y := by
  have hPs : forall P, P ∈ List.replicate k E -> PF P := by
    intro P hP
    have h := List.eq_of_mem_replicate hP
    subst P
    exact hE
  have hfirst : as.flatten ++ (us.flatten ++ x) = bs.flatten ++ (vs.flatten ++ y) := by
    simpa [List.append_assoc] using he
  obtain ⟨hab,hrem⟩ := parse_unique (List.replicate k E) hPs as bs
    (us.flatten ++ x) (vs.flatten ++ y) ha hb hfirst
  subst bs
  have hSuffix : forall P, P ∈ as.map S -> PF P := by
    intro P hP
    obtain ⟨a,ha',rfl⟩ := List.mem_map.mp hP
    exact hS a (hTag a ha')
  obtain ⟨huv,hxy⟩ := parse_unique (as.map S) hSuffix us vs x y hu hv hrem
  exact ⟨rfl,huv,hxy⟩

#print axioms prefix_compare
#print axioms parse_unique
#print axioms reorder_injective
end TagCompression62
