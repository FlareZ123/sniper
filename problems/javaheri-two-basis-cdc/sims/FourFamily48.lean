import LayerWall

namespace FourFamily48
open LayerWall

def flip (c : Fin 4) : Fin 4 :=
  if c = 0 then 1 else if c = 1 then 0 else if c = 2 then 3 else 2

@[simp] theorem flip0 : flip 0 = 1 := by decide
@[simp] theorem flip1 : flip 1 = 0 := by decide
@[simp] theorem flip2 : flip 2 = 3 := by decide
@[simp] theorem flip3 : flip 3 = 2 := by decide

@[simp] theorem flip_eq (a b : Fin 4) : flip a = flip b ↔ a = b := by
  rcases fin4 a with rfl | rfl | rfl | rfl <;>
    rcases fin4 b with rfl | rfl | rfl | rfl <;> decide

def phase : Nat → Fin 4 → Fin 4
  | 0, c => c
  | k+1, c => phase k (flip c)

@[simp] theorem phase_next (k : Nat) (c : Fin 4) :
    phase (k+1) c = phase k (flip c) := rfl

@[simp] theorem phase_eq (k : Nat) (a b : Fin 4) :
    phase k a = phase k b ↔ a = b := by
  induction k generalizing a b with
  | zero => rfl
  | succ k ih => simp only [phase_next, ih, flip_eq]

def paint {V : Type} (d : V → Nat) (c : V → Fin 4) : Index V → Fin 4
  | .room k => phase k 0
  | .pi k => phase k 2
  | .rho k => phase k 3
  | .face v => phase (d v / 3) (c v)

def delta {I : Type} [DecidableEq I] (a b : List I) : List I :=
  (a.filter fun x => decide (x ∉ b)) ++ (b.filter fun x => decide (x ∉ a))

-- Both orderings are included to make symmetry definitional.
def Good {I : Type} [DecidableEq I] (p : I → Fin 4) (a b : List I) : Prop :=
  ((delta a b).map p).Nodup ∧ ((delta b a).map p).Nodup

theorem good_comm {I : Type} [DecidableEq I] (p : I → Fin 4) (a b : List I) :
    Good p a b ↔ Good p b a := by
  unfold Good
  exact and_comm

theorem wall_good {V : Type} [DecidableEq V]
    (d : V → Nat) (c : V → Fin 4)
    (k : Nat) (s t : Bool) (a b : Fin 4) (h : a ≠ b) :
    Good (paint d c) (wall k s a) (wall k t b) := by
  have hk : k ≠ k+1 := by omega
  have hk' : k+1 ≠ k := by omega
  rcases fin4 a with rfl | rfl | rfl | rfl <;>
    rcases fin4 b with rfl | rfl | rfl | rfl <;>
    cases s <;> cases t <;> simp_all [Good, delta, wall, paint, hk, hk']

theorem room_good {V : Type} [DecidableEq V] (d : V → Nat)
    (c : V → Fin 4) (k : Nat) (v w : V) (hv : d v = 3*k)
    (hw : d w = 3*k) (hc : c v ≠ c w) :
    Good (paint d c) (room k v) (room k w) := by
  have hvw : v ≠ w := fun h => hc (congrArg c h)
  have hdivv : d v / 3 = k := by omega
  have hdivw : d w / 3 = k := by omega
  simp [Good, delta, room, paint, hvw, Ne.symm hvw, hdivv, hdivw, hc, Ne.symm hc]

theorem inner_good {V : Type} [DecidableEq V] (d : V → Nat)
    (c : V → Fin 4) (k : Nat) (v : V) (a : Fin 4)
    (hv : d v = 3*k) (hc : c v ≠ a) :
    Good (paint d c) (room k v) (wall k false a) := by
  have hk : k ≠ k+1 := by omega
  have hk' : k+1 ≠ k := by omega
  have hdiv : d v / 3 = k := by omega
  have hrev : a ≠ c v := Ne.symm hc
  rcases fin4 a with rfl | rfl | rfl | rfl <;>
    simp_all [Good, delta, room, wall, paint, hk, hk', hdiv]

theorem outer_good {V : Type} [DecidableEq V] (d : V → Nat)
    (c : V → Fin 4) (k : Nat) (v : V) (a : Fin 4)
    (hv : d v = 3*(k+1)) (hc : c v ≠ a) :
    Good (paint d c) (room (k+1) v) (wall k true a) := by
  have hk : k ≠ k+1 := by omega
  have hk' : k+1 ≠ k := by omega
  have hdiv : d v / 3 = k+1 := by omega
  have hrev : a ≠ c v := Ne.symm hc
  rcases fin4 a with rfl | rfl | rfl | rfl <;>
    rcases fin4 (c v) with hcv | hcv | hcv | hcv <;>
    simp_all [Good, delta, room, wall, paint, hk, hk', hdiv]

theorem boundary_good {V : Type} [DecidableEq V] (d : V → Nat)
    (c : V → Fin 4) (v : V) (hc : c v ≠ 0) :
    ((label d c v).map (paint d c)).Nodup := by
  let k := d v / 3
  rcases level_cases (d v) with h | h | h
  · have hv : d v = 3*k := h
    rw [label_room d c v k hv]
    have hdiv : d v / 3 = k := by omega
    simp [room, paint, hdiv, hc, Ne.symm hc]
  · have hv : d v = 3*k+1 := h
    rw [label_inner d c v k hv]
    rcases fin4 (c v) with ha | ha | ha | ha <;>
      simp [wall, paint, ha]
  · have hv : d v = 3*k+2 := h
    rw [label_outer d c v k hv]
    rcases fin4 (c v) with ha | ha | ha | ha <;>
      simp [wall, paint, ha]

theorem edge_good_forward {V : Type} [DecidableEq V] (d : V → Nat)
    (c : V → Fin 4) (v w : V) (hc : c v ≠ c w)
    (h1 : d v ≤ d w) (h2 : d w ≤ d v + 1) :
    Good (paint d c) (label d c v) (label d c w) := by
  let k := d v / 3
  rcases level_cases (d v) with h | h | h
  · have hv : d v = 3*k := h
    rw [label_room d c v k hv]
    have hw : d w = 3*k ∨ d w = 3*k+1 := by omega
    rcases hw with hw | hw
    · rw [label_room d c w k hw]; exact room_good d c k v w hv hw hc
    · rw [label_inner d c w k hw]; exact inner_good d c k v (c w) hv hc
  · have hv : d v = 3*k+1 := h
    rw [label_inner d c v k hv]
    have hw : d w = 3*k+1 ∨ d w = 3*k+2 := by omega
    rcases hw with hw | hw
    · rw [label_inner d c w k hw]; exact wall_good d c k false false _ _ hc
    · rw [label_outer d c w k hw]; exact wall_good d c k false true _ _ hc
  · have hv : d v = 3*k+2 := h
    rw [label_outer d c v k hv]
    have hw : d w = 3*k+2 ∨ d w = 3*(k+1) := by omega
    rcases hw with hw | hw
    · rw [label_outer d c w k hw]; exact wall_good d c k true true _ _ hc
    · rw [label_room d c w (k+1) hw, good_comm]
      exact outer_good d c k w (c v) hw (Ne.symm hc)

theorem edge_good {V : Type} [DecidableEq V] (d : V → Nat)
    (c : V → Fin 4) (v w : V) (hc : c v ≠ c w)
    (h1 : d v ≤ d w+1) (h2 : d w ≤ d v+1) :
    Good (paint d c) (label d c v) (label d c w) := by
  by_cases h : d v ≤ d w
  · exact edge_good_forward d c v w hc h h2
  · rw [good_comm]
    exact edge_good_forward d c w v (Ne.symm hc) (by omega) h1

-- The two covering indices for each edge have distinct family colors.
-- All index supports are finite, so this is a finite-cycle construction,
-- rather than a cover by possibly infinite even subgraphs.
theorem four_family_labelling {V : Type} [DecidableEq V]
    (adj : V → V → Prop) (boundary : V → Prop)
    (d : V → Nat) (c : V → Fin 4)
    (hd : ∀ v w, adj v w → d v ≤ d w+1 ∧ d w ≤ d v+1)
    (hc : ∀ v w, adj v w → c v ≠ c w)
    (hb : ∀ v, boundary v → c v ≠ 0)
    (finiteBall : ∀ n : Nat, ∃ l : List V, ∀ v, d v ≤ n → v ∈ l) :
    ∃ (lam : V → List (Index V)) (family : Index V → Fin 4),
      (∀ v, (lam v).Nodup) ∧
      (∀ v w, adj v w → sd (lam v) (lam w) = 2 ∧ Good family (lam v) (lam w)) ∧
      (∀ v, boundary v → (lam v).length = 2 ∧ ((lam v).map family).Nodup) ∧
      (∀ i : Index V, ∃ l : List V, ∀ v, i ∈ lam v → v ∈ l) := by
  refine ⟨label d c, paint d c, label_nodup d c, ?_, ?_, ?_⟩
  · intro v w h
    exact ⟨label_edge d c v w (hc v w h) (hd v w h).1 (hd v w h).2,
      edge_good d c v w (hc v w h) (hd v w h).1 (hd v w h).2⟩
  · intro v h
    exact ⟨label_boundary d c v (hb v h), boundary_good d c v (hb v h)⟩
  · intro i
    obtain ⟨l, hl⟩ := finiteBall (radius d i)
    exact ⟨l, fun v h => hl v (label_mem_radius d c v i h)⟩

#print axioms four_family_labelling
end FourFamily48
