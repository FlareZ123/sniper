import Std

namespace RainbowTJoin16

def parity : List Bool → Bool
  | [] => false
  | b::bs => xor b (parity bs)

def endBit {E V : Type} [DecidableEq V] (ends : E → V × V) (e : E) (v : V) : Bool :=
  xor (decide ((ends e).1 = v)) (decide ((ends e).2 = v))

def boundary {E V : Type} [DecidableEq V] (xs : List E) (ends : E → V × V)
    (f : E → Bool) (v : V) : Bool :=
  parity (xs.map (fun e => f e && endBit ends e v))

theorem boundary_cons {E V : Type} [DecidableEq V] (e : E) (xs : List E) (ends : E → V × V) (f : E → Bool) (v : V) :
    boundary (e::xs) ends f v = xor (f e && endBit ends e v) (boundary xs ends f v) := rfl

theorem boundary_zero {E V : Type} [DecidableEq V] (xs : List E) (ends : E → V × V) (v : V) :
    boundary xs ends (fun _ => false) v = false := by
  induction xs with
  | nil => rfl
  | cons e xs ih => simp [boundary_cons, ih]

theorem boundary_xor {E V : Type} [DecidableEq V] (xs : List E) (ends : E → V × V)
    (f g : E → Bool) (v : V) : boundary xs ends (fun e => xor (f e) (g e)) v =
      xor (boundary xs ends f v) (boundary xs ends g v) := by
  induction xs with
  | nil => rfl
  | cons e xs ih =>
    simp only [boundary, List.map_cons, parity] at ih ⊢
    rw [ih]
    generalize parity (List.map (fun e => f e && endBit ends e v) xs) = a
    generalize parity (List.map (fun e => g e && endBit ends e v) xs) = b
    generalize f e = c
    generalize g e = d
    generalize endBit ends e v = h
    cases a <;> cases b <;> cases c <;> cases d <;> cases h <;> decide

theorem boundary_absent {E V : Type} [DecidableEq E] [DecidableEq V]
    (xs : List E) (ends : E → V × V) (e : E) (v : V) (h : e ∉ xs) :
    boundary xs ends (fun x => decide (x = e)) v = false := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ≠ e := fun he => h (by simp [he])
    have ht : e ∉ xs := fun he => h (List.mem_cons_of_mem _ he)
    simp [boundary_cons,hx,ih ht]

theorem boundary_one {E V : Type} [DecidableEq E] [DecidableEq V]
    (xs : List E) (ends : E → V × V) (e : E) (v : V)
    (nd : xs.Nodup) (h : e ∈ xs) :
    boundary xs ends (fun x => decide (x = e)) v = endBit ends e v := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    have hn := List.nodup_cons.mp nd
    rcases List.mem_cons.mp h with he | ht
    · subst x
      simp [boundary_cons,boundary_absent xs ends e v hn.1]
    · have hx : x ≠ e := fun he => hn.1 (he ▸ ht)
      simp [boundary_cons,hx,ih hn.2 ht]

-- Undirected walks over actual edge identities; repetitions are allowed.
inductive Walk {E V : Type} (xs : List E) (ends : E → V × V) : V → V → Prop where
  | nil (u : V) : Walk xs ends u u
  | step {u v w : V} (e : E) (mem : e ∈ xs)
      (oriented : ends e = (u,v) ∨ ends e = (v,u))
      (tail : Walk xs ends v w) : Walk xs ends u w

theorem walk_join {E V : Type} [DecidableEq E] [DecidableEq V]
    (xs : List E) (ends : E → V × V) (nd : xs.Nodup)
    {u v : V} (w : Walk xs ends u v) :
    ∃ f : E → Bool, ∀ z, boundary xs ends f z = xor (decide (u=z)) (decide (v=z)) := by
  induction w with
  | nil u => exact ⟨fun _ => false, fun z => by rw [boundary_zero,Bool.xor_self]⟩
  | @step u v w e mem oriented tail ih =>
    obtain ⟨f,hf⟩ := ih
    refine ⟨fun x => xor (decide (x=e)) (f x), ?_⟩
    intro z
    rw [boundary_xor,boundary_one xs ends e z nd mem,hf]
    have hb : endBit ends e z = xor (decide (u=z)) (decide (v=z)) := by
      rcases oriented with ho | ho
      · simp [endBit,ho]
      · simp [endBit,ho,Bool.xor_comm]
    rw [hb]
    generalize decide (u=z) = a
    generalize decide (v=z) = b
    generalize decide (w=z) = c
    cases a <;> cases b <;> cases c <;> decide

-- A T-join for any even list of vertices in one connected component.
-- If the list is duplicate-free, its parity indicator is literal membership.
theorem tjoin_of_even {E V : Type} [DecidableEq E] [DecidableEq V]
    (xs : List E) (ends : E → V × V) (nd : xs.Nodup)
    (vs : List V) (even : vs.length % 2 = 0)
    (conn : ∀ u ∈ vs, ∀ v ∈ vs, Walk xs ends u v) :
    ∃ f : E → Bool, ∀ z, boundary xs ends f z = parity (vs.map (fun v => decide (v=z))) := by
  cases vs with
  | nil => exact ⟨fun _ => false,fun z => boundary_zero xs ends z⟩
  | cons u vs =>
    cases vs with
    | nil => simp at even
    | cons v rest =>
      have ht : rest.length % 2 = 0 := by simp at even; omega
      have hc : ∀ a ∈ rest, ∀ b ∈ rest, Walk xs ends a b := by
        intro a ha b hb
        exact conn a (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ ha)) b (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hb))
      obtain ⟨f,hf⟩ := tjoin_of_even xs ends nd rest ht hc
      obtain ⟨g,hg⟩ := walk_join xs ends nd (conn u (by simp) v (by simp))
      refine ⟨fun e => xor (g e) (f e), ?_⟩
      intro z
      rw [boundary_xor,hf,hg]
      simp [parity]
termination_by vs.length

theorem parity_indicator {V : Type} [DecidableEq V] (vs : List V) (nd : vs.Nodup) (z : V) :
    parity (vs.map (fun v => decide (v=z))) = decide (z ∈ vs) := by
  induction vs with
  | nil => rfl
  | cons u vs ih =>
    have hn := List.nodup_cons.mp nd
    simp only [List.map_cons,parity,ih hn.2]
    by_cases h : u = z
    · subst u
      simp [hn.1]
    · have h' : z ≠ u := Ne.symm h
      simp [h,h']

-- Literal duplicate-free boundary set version.
theorem tjoin_set {E V : Type} [DecidableEq E] [DecidableEq V]
    (xs : List E) (ends : E → V × V) (nd : xs.Nodup)
    (vs : List V) (nv : vs.Nodup) (even : vs.length % 2 = 0)
    (conn : ∀ u ∈ vs, ∀ v ∈ vs, Walk xs ends u v) :
    ∃ f : E → Bool, ∀ z, boundary xs ends f z = decide (z ∈ vs) := by
  obtain ⟨f,hf⟩ := tjoin_of_even xs ends nd vs even conn
  exact ⟨f,fun z => (hf z).trans (parity_indicator vs nv z)⟩

#print axioms boundary_xor
#print axioms boundary_one
#print axioms walk_join
#print axioms tjoin_of_even
#print axioms parity_indicator
#print axioms tjoin_set
end RainbowTJoin16
