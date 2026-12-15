import Std

namespace Frozen80

variable {α : Type}

def Square (w : List α) : Prop :=
  ∃ a u v b : List α, u ≠ [] ∧ u.Perm v ∧ w = a ++ u ++ v ++ b

def Safe (w : List α) : Prop := ¬ Square w

def Survive (A : α → Prop) : Nat → List α → Prop
  | 0, w => Safe w
  | h+1, w => Safe w ∧ ∀ l r, w = l ++ r → ∃ x, A x ∧ Survive A h (l ++ x :: r)

def Active (f : α → Bool) : α → Prop := fun x => f x = false

theorem safe_factor {a w b : List α} (hs : Safe (a ++ w ++ b)) : Safe w := by
  intro h
  obtain ⟨p, u, v, s, hn, hp, he⟩ := h
  apply hs
  refine ⟨a ++ p, u, v, s ++ b, hn, hp, ?_⟩
  rw [he]
  simp [List.append_assoc]

theorem survive_safe {A : α → Prop} {h : Nat} {w : List α}
    (hs : Survive A h w) : Safe w := by
  cases h with
  | zero => exact hs
  | succ h => exact hs.1

theorem survive_factor {A : α → Prop} {h : Nat} {a w b : List α}
    (hs : Survive A h (a ++ w ++ b)) : Survive A h w := by
  induction h generalizing a w b with
  | zero => exact safe_factor hs
  | succ h ih =>
    refine ⟨safe_factor hs.1, ?_⟩
    intro l r e
    obtain ⟨x, hx, hc⟩ := hs.2 (a ++ l) (r ++ b) (by rw [e]; simp [List.append_assoc])
    refine ⟨x, hx, ih (a := a) (b := b) ?_⟩
    simpa [List.append_assoc] using hc

-- A factor avoiding a marked occurrence must lie wholly on one side.
theorem active_factor (f : α → Bool) {u v a z b : List α} {x : α}
    (hx : f x = true) (hz : z.filter f = [])
    (hn : z ≠ []) (e : u ++ x :: v = a ++ z ++ b) :
    (∃ p s, u = p ++ z ++ s) ∨ (∃ p s, v = p ++ z ++ s) := by
  have noMark : x ∉ z := by
    intro hm
    have h : x ∈ z.filter f := List.mem_filter.mpr ⟨hm, hx⟩
    simp [hz] at h
  have e' : u ++ x :: v = a ++ (z ++ b) := by simpa [List.append_assoc] using e
  rcases List.append_eq_append_iff.mp e' with ⟨t, ha, ht⟩ | ⟨t, hu, ht⟩
  · -- a = u ++ t, x :: v = t ++ z ++ b
    cases t with
    | nil =>
      have he : x :: v = z ++ b := by simpa using ht
      rcases List.cons_eq_append_iff.mp he with ⟨he, _⟩ | ⟨zs, he, _⟩
      · exact False.elim (hn he)
      · exact False.elim (noMark (by rw [he]; simp))
    | cons y ys =>
      have he : x :: v = y :: (ys ++ (z ++ b)) := ht
      have hv : v = ys ++ (z ++ b) := (List.cons.inj he).2
      exact Or.inr ⟨ys, b, by simpa [List.append_assoc] using hv⟩
  · -- u = a ++ t, z ++ b = t ++ x :: v
    rcases List.append_eq_append_iff.mp ht with ⟨s, ht', _⟩ | ⟨s, hz', hs⟩
    · exact Or.inl ⟨a, s, by rw [hu, ht']; simp [List.append_assoc]⟩
    · cases s with
      | nil => exact Or.inl ⟨a, [], by simpa [hz'] using hu⟩
      | cons y ys =>
        have he : x :: v = y :: (ys ++ b) := hs
        have hy : x = y := (List.cons.inj he).1
        exact False.elim (noMark (by rw [hz', hy]; simp))

-- If the frozen projection is safe, and both sides of a marked occurrence
-- are safe, the full word is safe.  No hypothesis that x is globally unique.
theorem safe_join (f : α → Bool) {u v : List α} {x : α}
    (hx : f x = true) (hp : Safe ((u ++ x :: v).filter f))
    (hu : Safe u) (hv : Safe v) : Safe (u ++ x :: v) := by
  intro hs
  obtain ⟨a, p, q, b, hn, he, hw⟩ := hs
  by_cases h : p.filter f = []
  · have hq : q.filter f = [] := List.Perm.eq_nil (h ▸ (he.filter f).symm)
    have hzero : (p ++ q).filter f = [] := by simp [h, hq]
    have hne : p ++ q ≠ [] := by
      intro e
      exact hn (List.append_eq_nil_iff.mp e).1
    rcases active_factor f hx hzero hne (by simpa [List.append_assoc] using hw) with ⟨a', b', hh⟩ | ⟨a', b', hh⟩
    · exact hu ⟨a', p, q, b', hn, he, by simpa [List.append_assoc] using hh⟩
    · exact hv ⟨a', p, q, b', hn, he, by simpa [List.append_assoc] using hh⟩
  · exact hp ⟨a.filter f, p.filter f, q.filter f, b.filter f, h, he.filter f,
      by rw [hw]; simp [List.filter_append]⟩

-- Every gap is in precisely one of the two regions around a marked letter.
theorem gap_split {u v l r : List α} {x : α}
    (e : u ++ x :: v = l ++ r) :
    (∃ t, u = l ++ t ∧ r = t ++ x :: v) ∨
    (∃ t, l = u ++ x :: t ∧ v = t ++ r) := by
  rcases List.append_eq_append_iff.mp e with ⟨s, hl, hr⟩ | ⟨s, hu, hr⟩
  · cases s with
    | nil => exact Or.inl ⟨[], by simpa using hl.symm, by simpa using hr.symm⟩
    | cons y ys =>
      have he : x :: v = y :: (ys ++ r) := hr
      obtain ⟨hxy, hv⟩ := List.cons.inj he
      exact Or.inr ⟨ys, by simpa [hxy] using hl, hv⟩
  · exact Or.inl ⟨s, hu, hr⟩

-- Inserting an active letter preserves the frozen projection.
theorem projection_insert (f : α → Bool) (l r : List α) (x : α)
    (hx : Active f x) : (l ++ x :: r).filter f = (l ++ r).filter f := by
  simp [Active] at hx
  simp [hx]

theorem survive_join (f : α → Bool) {h : Nat} {u v : List α} {x : α}
    (hx : f x = true) (hp : Safe ((u ++ x :: v).filter f))
    (hu : Survive (Active f) h u) (hv : Survive (Active f) h v) :
    Survive (Active f) h (u ++ x :: v) := by
  induction h generalizing u v with
  | zero => exact safe_join f hx hp hu hv
  | succ h ih =>
    refine ⟨safe_join f hx hp hu.1 hv.1, ?_⟩
    intro l r e
    rcases gap_split e with ⟨t, he, hr⟩ | ⟨t, hl, he⟩
    · obtain ⟨y, hy, hs⟩ := hu.2 l t he
      refine ⟨y, hy, ?_⟩
      have hproj : Safe (((l ++ y :: t) ++ x :: v).filter f) := by
        rw [he] at hp
        have hfy : f y = false := hy
        simpa [List.filter_append, List.filter_cons, hfy] using hp
      -- Reduce unused side by one move, via an arbitrary gap and factor.
      obtain ⟨z, _, htail⟩ := hv.2 [] v (by simp)
      have hv' : Survive (Active f) h v := survive_factor (a := [z]) (b := []) (by simpa using htail)
      simpa [hr, List.append_assoc] using ih hproj hs hv'
    · obtain ⟨y, hy, hs⟩ := hv.2 t r he
      refine ⟨y, hy, ?_⟩
      have hproj : Safe ((u ++ x :: (t ++ y :: r)).filter f) := by
        rw [he] at hp
        have hfy : f y = false := hy
        simpa [List.filter_append, List.filter_cons, hfy] using hp
      obtain ⟨z, _, htail⟩ := hu.2 [] u (by simp)
      have hu' : Survive (Active f) h u := survive_factor (a := [z]) (b := []) (by simpa using htail)
      simpa [hl, List.append_assoc] using ih hproj hu' hs

-- Exact decomposition at any frozen occurrence.  Iterating this theorem
-- gives the equivalence for all maximal active runs, including empty runs.
theorem frozen_split_iff (f : α → Bool) {h : Nat} {u v : List α} {x : α}
    (hx : f x = true) (hp : Safe ((u ++ x :: v).filter f)) :
    Survive (Active f) h (u ++ x :: v) ↔
    Survive (Active f) h u ∧ Survive (Active f) h v := by
  constructor
  · intro hs
    exact ⟨survive_factor (a := []) (b := x :: v) (by simpa using hs),
      survive_factor (a := u ++ [x]) (b := []) (by simpa [List.append_assoc] using hs)⟩
  · rintro ⟨hu, hv⟩
    exact survive_join f hx hp hu hv

-- A finite decomposition into maximal active runs, with empty runs retained.
inductive Decomp (f : α → Bool) : List α → List (List α) → Prop
  | base (u : List α) (hu : u.filter f = []) : Decomp f u [u]
  | next (u : List α) (x : α) (v : List α) (rs : List (List α))
      (hu : u.filter f = []) (hx : f x = true) (hv : Decomp f v rs) :
      Decomp f (u ++ x :: v) (u :: rs)

theorem decomp_exists (f : α → Bool) (w : List α) : ∃ rs, Decomp f w rs := by
  induction w with
  | nil => exact ⟨[[]], Decomp.base [] rfl⟩
  | cons x w ih =>
    obtain ⟨rs, hd⟩ := ih
    by_cases hx : f x = true
    · exact ⟨[] :: rs, Decomp.next [] x w rs rfl hx hd⟩
    · have hfx : f x = false := Bool.eq_false_iff.mpr hx
      cases hd with
      | base _ =>
        exact ⟨[x :: w], Decomp.base (x :: w) (by simp_all)⟩
      | next u y v rs hu hy hd =>
        exact ⟨(x :: u) :: rs, Decomp.next (x :: u) y v rs (by simp [hfx, hu]) hy hd⟩

theorem frozen_decomposition_iff (f : α → Bool) {w : List α} {rs : List (List α)}
    (hd : Decomp f w rs) (hp : Safe (w.filter f)) (h : Nat) :
    Survive (Active f) h w ↔ ∀ u ∈ rs, Survive (Active f) h u := by
  induction hd with
  | base u hu => simp
  | next u x v rs hu hx hd ih =>
    have hpv : Safe (v.filter f) := safe_factor (a := [x]) (b := [])
      (by simpa [List.filter_append, hu, hx] using hp)
    rw [frozen_split_iff f hx hp, ih hpv]
    simp

theorem survive_mono {A B : α → Prop} (hAB : ∀ x, A x → B x)
    {h : Nat} {w : List α} (hs : Survive A h w) : Survive B h w := by
  induction h generalizing w with
  | zero => exact hs
  | succ h ih =>
    refine ⟨hs.1, ?_⟩
    intro l r e
    obtain ⟨x, hx, hc⟩ := hs.2 l r e
    exact ⟨x, hAB x hx, ih hc⟩

theorem unrestricted_certificate (f : α → Bool) {w : List α} {rs : List (List α)}
    (hd : Decomp f w rs) (hp : Safe (w.filter f)) (h : Nat)
    (hs : ∀ u ∈ rs, Survive (Active f) h u) : Survive (fun _ => True) h w :=
  survive_mono (fun _ _ => trivial) ((frozen_decomposition_iff f hd hp h).mpr hs)

#print axioms frozen_split_iff
#print axioms decomp_exists
#print axioms frozen_decomposition_iff
#print axioms unrestricted_certificate
end Frozen80
