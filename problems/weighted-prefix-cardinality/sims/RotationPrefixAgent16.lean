import Std

namespace RotationPrefixAgent16

variable {α : Type}
abbrev Word := List α

def UD (C : List (List α)) : Prop :=
  ∀ xs ys : List (List α), (∀ w ∈ xs, w ∈ C) →
    (∀ w ∈ ys, w ∈ C) → xs.flatten = ys.flatten → xs = ys

def SuffixFree (S : List (List α)) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, x <:+ y → x = y

def PrefixFree (S : List (List α)) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, x <+: y → x = y

def Step (S : List (List α)) (u v : List α) : Prop :=
  ∃ s ∈ S, ∃ t, u = s ++ t ∧ v = t ++ s

inductive Walk (S : List (List α)) : List α → List α → List (List α) → Prop
  | nil (u) : Walk S u u []
  | cons {s t v ss} : s ∈ S → Walk S (t ++ s) v ss → Walk S (s ++ t) v (s :: ss)

theorem walk_members {S : List (List α)} {u v ss} (h : Walk S u v ss) :
    ∀ x ∈ ss, x ∈ S := by
  induction h with
  | nil => simp
  | cons hs _ ih =>
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · simpa [e] using hs
    · exact ih x e

theorem walk_conjugacy {S : List (List α)} {u v ss} (h : Walk S u v ss) :
    u ++ ss.flatten = ss.flatten ++ v := by
  induction h with
  | nil => simp
  | @cons s t v ss hs hw ih =>
    simp only [List.flatten_cons]
    calc
      (s ++ t) ++ (s ++ ss.flatten) = s ++ ((t ++ s) ++ ss.flatten) := by simp [List.append_assoc]
      _ = s ++ (ss.flatten ++ v) := by rw [ih]
      _ = (s ++ ss.flatten) ++ v := by simp [List.append_assoc]

theorem walk_perm {S : List (List α)} {u v ss} (h : Walk S u v ss) : u.Perm v := by
  induction h with
  | nil => exact List.Perm.refl _
  | cons _ _ ih => exact List.perm_append_comm.trans ih

theorem step_functional {S : List (List α)} (hf : PrefixFree S)
    {u v w} (h1 : Step S u v) (h2 : Step S u w) : v = w := by
  rcases h1 with ⟨s, hs, t, hu, hv⟩
  rcases h2 with ⟨s', hs', t', hu', hw⟩
  have p1 : s <+: u := ⟨t, hu.symm⟩
  have p2 : s' <+: u := ⟨t', hu'.symm⟩
  have e : s = s' := by
    rcases List.prefix_or_prefix_of_prefix p1 p2 with hp | hp
    · exact hf s hs s' hs' hp
    · exact (hf s' hs' s hs hp).symm
  subst s'
  have et : t = t' := List.append_cancel_left (hu.symm.trans hu')
  subst t'
  exact hv.trans hw.symm

theorem step_injective {S : List (List α)} (hf : SuffixFree S)
    {u v w} (h1 : Step S u w) (h2 : Step S v w) : u = v := by
  rcases h1 with ⟨s, hs, t, hu, hw⟩
  rcases h2 with ⟨s', hs', t', hv, hw'⟩
  have p1 : s <:+ w := ⟨t, hw.symm⟩
  have p2 : s' <:+ w := ⟨t', hw'.symm⟩
  have e : s = s' := by
    rcases List.suffix_or_suffix_of_suffix p1 p2 with hp | hp
    · exact hf s hs s' hs' hp
    · exact (hf s' hs' s hs hp).symm
  subst s'
  have et : t = t' := List.append_cancel_right (hw.symm.trans hw')
  subst t'
  exact hu.trans hv.symm

theorem no_nonempty_walk_between_long {C S : List (List α)}
    (hud : UD C) (hsub : ∀ s ∈ S, s ∈ C)
    {n : Nat} (hshort : ∀ s ∈ S, s.length < n)
    {u v ss} (hu : u ∈ C) (hv : v ∈ C) (hlu : u.length = n)
    (hw : Walk S u v ss) : ss = [] := by
  have hmem : ∀ x ∈ ss, x ∈ C := fun x hx => hsub x (walk_members hw x hx)
  have hleft : ∀ x ∈ u :: ss, x ∈ C := by
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · simpa [e] using hu
    · exact hmem x e
  have hright : ∀ x ∈ ss ++ [v], x ∈ C := by
    intro x hx
    rcases List.mem_append.mp hx with e | e
    · exact hmem x e
    · have eq : x = v := by simpa using e
      simpa [eq] using hv
  have heq : (u :: ss).flatten = (ss ++ [v]).flatten := by
    simpa [List.flatten_append] using walk_conjugacy hw
  have hlist := hud _ _ hleft hright heq
  cases ss with
  | nil => rfl
  | cons s rest =>
    have he : u = s := List.cons.inj hlist |>.1
    have hl := hshort s (walk_members hw s (by simp))
    rw [← he, hlu] at hl
    exact False.elim ((Nat.lt_irrefl n) hl)

#print axioms walk_members
#print axioms walk_conjugacy
#print axioms walk_perm
#print axioms step_functional
#print axioms step_injective
#print axioms no_nonempty_walk_between_long

end RotationPrefixAgent16
