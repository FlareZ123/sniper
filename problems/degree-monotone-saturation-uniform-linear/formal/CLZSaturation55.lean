import Std

namespace CLZSaturation55

variable {V : Type} [DecidableEq V]

-- A duplicate-free list of all vertices counts neighbors without multiplicity.
def degree (vertices : List V) (E : V → V → Bool) (x : V) : Nat :=
  (vertices.filter (E x)).length

def insertEdge (E : V → V → Bool) (u v x y : V) : Bool :=
  E x y || decide ((x = u ∧ y = v) ∨ (x = v ∧ y = u))

def promoted (d : V → Nat) (u v x : V) : Nat :=
  d x + if x = u ∨ x = v then 1 else 0

-- Exactly one new neighbor is counted, on an arbitrary finite vertex list.
theorem filter_insert_length (p : V → Bool) (vs : List V) (y : V)
    (nd : vs.Nodup) (hy : y ∈ vs) (missing : p y = false) :
    (vs.filter (fun x => p x || decide (x = y))).length = (vs.filter p).length + 1 := by
  induction vs with
  | nil => simp at hy
  | cons a as ih =>
    obtain ⟨ha, hnd⟩ := List.nodup_cons.mp nd
    by_cases h : a = y
    · subst a
      have heq : as.filter (fun x => p x || decide (x = y)) = as.filter p := by
        apply List.filter_congr
        intro x hx
        have hxy : x ≠ y := by intro e; subst x; exact ha hx
        simp [hxy]
      simp [missing, heq]
    · have hya : y ∈ as := by
        simpa [List.mem_cons, Ne.symm h] using hy
      have hi := ih hnd hya
      by_cases hp : p a = true
      · simp [hp, hi]
      · have hp' : p a = false := by cases e : p a <;> simp_all
        simp [hp', h, hi]

-- Both promoted endpoints and every unchanged degree are checked at once.
theorem exact_degree_update (vs : List V) (E : V → V → Bool) (u v x : V)
    (nd : vs.Nodup) (hu : u ∈ vs) (hv : v ∈ vs) (hne : u ≠ v)
    (hmiss : E u v = false) (hmiss' : E v u = false) :
    degree vs (insertEdge E u v) x = promoted (degree vs E) u v x := by
  by_cases hxu : x = u
  · subst x
    have hrow : insertEdge E u v u = (fun y => E u y || decide (y = v)) := by
      funext y; simp [insertEdge, hne]
    rw [degree, hrow]
    simpa [promoted, degree] using filter_insert_length (E u) vs v nd hv hmiss
  · by_cases hxv : x = v
    · subst x
      have hrow : insertEdge E u v v = (fun y => E v y || decide (y = u)) := by
        funext y; simp [insertEdge, hxu]
      rw [degree, hrow]
      simpa [promoted, degree] using filter_insert_length (E v) vs u nd hu hmiss'
    · have hrow : insertEdge E u v x = E x := by
        funext y; simp [insertEdge, hxu, hxv]
      simp [degree, hrow, promoted, hxu, hxv]

-- Adjacency of consecutive list entries (as opposed to Pairwise degrees).
def walkFrom (E : V → V → Bool) (x : V) : List V → Prop
  | [] => True
  | y :: ys => E x y = true ∧ walkFrom E y ys

def walk (E : V → V → Bool) : List V → Prop
  | [] => True
  | x :: xs => walkFrom E x xs

def orderedPath (vs : List V) (E : V → V → Bool) (p : List V) : Prop :=
  p.Nodup ∧ walk E p ∧ p.Pairwise (fun a b => degree vs E a ≤ degree vs E b)

theorem old_edge_survives (E : V → V → Bool) (u v a b : V)
    (h : E a b = true) : insertEdge E u v a b = true := by simp [insertEdge, h]

theorem new_edge_present (E : V → V → Bool) (u v : V) :
    insertEdge E u v u v = true := by simp [insertEdge]

omit [DecidableEq V] in
theorem walkFrom_mono {E F : V → V → Bool} (hEF : ∀ a b, E a b = true → F a b = true)
    (x : V) (xs : List V) (h : walkFrom E x xs) : walkFrom F x xs := by
  induction xs generalizing x with
  | nil => exact True.intro
  | cons a as ih => exact ⟨hEF x a h.1, ih a h.2⟩

-- Extension by an arbitrary suffix, checked via the actual endpoint.
omit [DecidableEq V] in
theorem walkFrom_append {E : V → V → Bool} (x : V) (xs ys : List V) :
    walkFrom E x (xs ++ ys) ↔ walkFrom E x xs ∧ walkFrom E (xs.getLastD x) ys := by
  induction xs generalizing x with
  | nil => simp [walkFrom]
  | cons a as ih =>
    rw [List.getLastD_cons]
    simp [walkFrom, ih, and_assoc]

-- This covers paths that use the inserted edge anywhere, not just at an end.
theorem path_update_iff (vs : List V) (E : V → V → Bool) (u v : V) (p : List V)
    (nd : vs.Nodup) (hu : u ∈ vs) (hv : v ∈ vs) (hne : u ≠ v)
    (hmiss : E u v = false) (hmiss' : E v u = false) :
    orderedPath vs (insertEdge E u v) p ↔
      p.Nodup ∧ walk (insertEdge E u v) p ∧
        p.Pairwise (fun a b => promoted (degree vs E) u v a ≤ promoted (degree vs E) u v b) := by
  have hd := fun x => exact_degree_update vs E u v x nd hu hv hne hmiss hmiss'
  simp [orderedPath, hd]

-- The main prefix lemma used by the original two-layer construction.
-- No hypothesis about the ambient graph's structure is hidden in this lemma.
theorem append_promoted_endpoints (vs : List V) (E : V → V → Bool)
    (u v a : V) (xs : List V)
    (nd : vs.Nodup) (hu : u ∈ vs) (hv : v ∈ vs) (hne : u ≠ v)
    (hmiss : E u v = false) (hmiss' : E v u = false)
    (hP : orderedPath vs E (a :: xs)) (haU : u ∉ a :: xs) (haV : v ∉ a :: xs)
    (bridge : E (xs.getLastD a) u = true)
    (bound : ∀ x ∈ a :: xs, degree vs E x ≤ degree vs E u + 1)
    (order : degree vs E u ≤ degree vs E v) :
    orderedPath vs (insertEdge E u v) ((a :: xs) ++ [u,v]) := by
  rw [path_update_iff vs E u v _ nd hu hv hne hmiss hmiss']
  obtain ⟨hnd, hw, hp⟩ := hP
  have hpu : promoted (degree vs E) u v u = degree vs E u + 1 := by simp [promoted]
  have hpv : promoted (degree vs E) u v v = degree vs E v + 1 := by simp [promoted]
  have hsame : ∀ x ∈ a :: xs, promoted (degree vs E) u v x = degree vs E x := by
    intro x hx
    have hxu : x ≠ u := by intro e; subst x; exact haU hx
    have hxv : x ≠ v := by intro e; subst x; exact haV hx
    simp [promoted, hxu, hxv]
  refine ⟨?_, ?_, ?_⟩
  · apply List.nodup_append.mpr
    refine ⟨hnd, by simp [hne], ?_⟩
    intro x hx y hy
    simp at hy
    rcases hy with rfl | rfl
    · intro e; subst x; exact haU hx
    · intro e; subst x; exact haV hx
  · change walkFrom (insertEdge E u v) a (xs ++ [u,v])
    apply (walkFrom_append a xs [u,v]).mpr
    exact ⟨walkFrom_mono (old_edge_survives E u v) a xs hw,
      old_edge_survives E u v _ _ bridge, new_edge_present E u v, True.intro⟩
  · apply List.pairwise_append.mpr
    refine ⟨hp.imp_of_mem (fun hx hy h => by rw [hsame _ hx, hsame _ hy]; exact h), ?_, ?_⟩
    · simp [hpu, hpv, order]
    · intro x hx y hy
      rw [hsame x hx]
      simp at hy
      rcases hy with rfl | rfl
      · rw [hpu]; exact bound x hx
      · rw [hpv]; have hb := bound x hx; omega

-- Arithmetic of the new two-full-cycle path through two promoted lows.
theorem two_cycle_path_length (L c k : Nat) (hL : 1 ≤ L) (hk : k = L + c + 1) :
    (L - 1) + 2 + c = k := by omega

theorem robust_low_pair_length (L k : Nat) (hL : 2 ≤ L) (hk : k = L + 2) :
    (L - 2) + 4 = k := by omega

theorem robust_low_high_length (L k : Nat) (hL : 1 ≤ L) (hk : k = L + 2) :
    (L - 1) + 3 = k := by omega

#print axioms filter_insert_length
#print axioms exact_degree_update
#print axioms walkFrom_append
#print axioms path_update_iff
#print axioms append_promoted_endpoints
#print axioms two_cycle_path_length
#print axioms robust_low_pair_length
#print axioms robust_low_high_length
end CLZSaturation55
