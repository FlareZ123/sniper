import Std

namespace LayerWall

inductive Index (V : Type) where
  | room (k : Nat)
  | face (v : V)
  | pi (k : Nat)
  | rho (k : Nat)
  deriving DecidableEq

-- A list denotes a finite set when it has no duplicate entries.
def sd {I : Type} [DecidableEq I] (a b : List I) : Nat :=
  (a.filter fun x => decide (x ∉ b)).length +
  (b.filter fun x => decide (x ∉ a)).length

theorem sd_comm {I : Type} [DecidableEq I] (a b : List I) : sd a b = sd b a := by
  simp [sd, Nat.add_comm]

def wall {V : Type} (k : Nat) (outer : Bool) (c : Fin 4) : List (Index V) :=
  if c = 0 then [] else
  if c = 1 then [.room k, .room (k+1)] else
  if c = 2 then
    if outer then [.room (k+1), .rho k] else [.room k, .pi k]
  else
    if outer then [.room (k+1), .pi k] else [.room k, .rho k]

theorem fin4 (c : Fin 4) : c = 0 ∨ c = 1 ∨ c = 2 ∨ c = 3 := by
  have h : c.val = 0 ∨ c.val = 1 ∨ c.val = 2 ∨ c.val = 3 := by omega
  rcases h with h | h | h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Or.inl (Fin.ext h))
  · exact Or.inr (Or.inr (Or.inl (Fin.ext h)))
  · exact Or.inr (Or.inr (Or.inr (Fin.ext h)))

theorem wall_nodup {V : Type} [DecidableEq V] (k : Nat) (s : Bool) (c : Fin 4) :
    (wall (V:=V) k s c).Nodup := by
  rcases fin4 c with rfl | rfl | rfl | rfl <;> cases s <;> simp [wall]

theorem wall_length {V : Type} (k : Nat) (s : Bool) (c : Fin 4) (h : c ≠ 0) :
    (wall (V:=V) k s c).length = 2 := by
  rcases fin4 c with rfl | rfl | rfl | rfl <;> cases s <;> simp_all [wall]

theorem wall_sd {V : Type} [DecidableEq V] (k : Nat) (s t : Bool) (a b : Fin 4)
    (h : a ≠ b) : sd (wall (V:=V) k s a) (wall k t b) = 2 := by
  have hk : k ≠ k+1 := by omega
  have hk' : k+1 ≠ k := by omega
  rcases fin4 a with rfl | rfl | rfl | rfl <;>
    rcases fin4 b with rfl | rfl | rfl | rfl <;>
    cases s <;> cases t <;> simp_all [wall, sd, hk, hk']

def room {V : Type} (k : Nat) (v : V) : List (Index V) := [.room k, .face v]

theorem room_sd {V : Type} [DecidableEq V] (k : Nat) (v w : V) (h : v ≠ w) :
    sd (room k v) (room k w) = 2 := by
  simp [room, sd, h, Ne.symm h]

theorem room_wall_inner {V : Type} [DecidableEq V] (k : Nat) (v : V) (c : Fin 4) :
    sd (room k v) (wall k false c) = 2 := by
  have hk : k ≠ k+1 := by omega
  have hk' : k+1 ≠ k := by omega
  rcases fin4 c with rfl | rfl | rfl | rfl <;> simp [room, wall, sd, hk, hk']

theorem room_wall_outer {V : Type} [DecidableEq V] (k : Nat) (v : V) (c : Fin 4) :
    sd (room (k+1) v) (wall k true c) = 2 := by
  have hk : k ≠ k+1 := by omega
  have hk' : k+1 ≠ k := by omega
  rcases fin4 c with rfl | rfl | rfl | rfl <;> simp [room, wall, sd, hk, hk']

def label {V : Type} (d : V → Nat) (c : V → Fin 4) (v : V) : List (Index V) :=
  let n := d v
  if n % 3 = 0 then room (n / 3) v else wall (n / 3) (n % 3 = 2) (c v)

-- Expose the three consecutive distance levels for the global proof.
theorem label_room {V : Type} (d : V → Nat) (c : V → Fin 4) (v : V) (k : Nat)
    (h : d v = 3*k) : label d c v = room k v := by
  simp [label, h, show (3*k)%3=0 by omega, show (3*k)/3=k by omega]

theorem label_inner {V : Type} (d : V → Nat) (c : V → Fin 4) (v : V) (k : Nat)
    (h : d v = 3*k+1) : label d c v = wall k false (c v) := by
  simp [label, h, show (3*k+1)%3=1 by omega, show (3*k+1)/3=k by omega]

theorem label_outer {V : Type} (d : V → Nat) (c : V → Fin 4) (v : V) (k : Nat)
    (h : d v = 3*k+2) : label d c v = wall k true (c v) := by
  simp [label, h, show (3*k+2)%3=2 by omega, show (3*k+2)/3=k by omega]

theorem level_cases (n : Nat) : n = 3*(n/3) ∨ n = 3*(n/3)+1 ∨ n = 3*(n/3)+2 := by omega

theorem label_nodup {V : Type} [DecidableEq V] (d : V → Nat) (c : V → Fin 4) (v : V) :
    (label d c v).Nodup := by
  rcases level_cases (d v) with h | h | h
  · rw [label_room d c v _ h]; simp [room]
  · rw [label_inner d c v _ h]; exact wall_nodup _ _ _
  · rw [label_outer d c v _ h]; exact wall_nodup _ _ _

theorem label_boundary {V : Type} (d : V → Nat) (c : V → Fin 4) (v : V)
    (h : c v ≠ 0) : (label d c v).length = 2 := by
  rcases level_cases (d v) with h' | h' | h'
  · rw [label_room d c v _ h']; rfl
  · rw [label_inner d c v _ h']; exact wall_length _ _ _ h
  · rw [label_outer d c v _ h']; exact wall_length _ _ _ h

-- Every edge joins equal or consecutive distance levels.  These five cases
-- include both wall sides and both room/wall interfaces.
theorem label_edge_forward {V : Type} [DecidableEq V]
    (d : V → Nat) (c : V → Fin 4) (v w : V) (hvw : v ≠ w)
    (hc : c v ≠ c w) (h1 : d v ≤ d w) (h2 : d w ≤ d v + 1) :
    sd (label d c v) (label d c w) = 2 := by
  let k := d v / 3
  rcases level_cases (d v) with h | h | h
  · have hv : d v = 3*k := h
    rw [label_room d c v k hv]
    have hw : d w = 3*k ∨ d w = 3*k+1 := by omega
    rcases hw with hw | hw
    · rw [label_room d c w k hw]; exact room_sd _ _ _ hvw
    · rw [label_inner d c w k hw]; exact room_wall_inner _ _ _
  · have hv : d v = 3*k+1 := h
    rw [label_inner d c v k hv]
    have hw : d w = 3*k+1 ∨ d w = 3*k+2 := by omega
    rcases hw with hw | hw
    · rw [label_inner d c w k hw]; exact wall_sd _ _ _ _ _ hc
    · rw [label_outer d c w k hw]; exact wall_sd _ _ _ _ _ hc
  · have hv : d v = 3*k+2 := h
    rw [label_outer d c v k hv]
    have hw : d w = 3*k+2 ∨ d w = 3*(k+1) := by omega
    rcases hw with hw | hw
    · rw [label_outer d c w k hw]; exact wall_sd _ _ _ _ _ hc
    · rw [label_room d c w (k+1) hw, sd_comm]; exact room_wall_outer _ _ _

theorem label_edge {V : Type} [DecidableEq V]
    (d : V → Nat) (c : V → Fin 4) (v w : V) (hc : c v ≠ c w)
    (h1 : d v ≤ d w + 1) (h2 : d w ≤ d v + 1) :
    sd (label d c v) (label d c w) = 2 := by
  have hvw : v ≠ w := fun h => hc (congrArg c h)
  by_cases h : d v ≤ d w
  · exact label_edge_forward d c v w hvw hc h h2
  · rw [sd_comm]; exact label_edge_forward d c w v (Ne.symm hvw) (Ne.symm hc) (by omega) h1

-- Each coordinate has a bounded layer support, hence finite support when
-- bounded distance balls are finite. A face-coordinate is unique to its face.
def radius {V : Type} (d : V → Nat) : Index V → Nat
  | .room k => 3*k+2
  | .pi k => 3*k+2
  | .rho k => 3*k+2
  | .face v => d v

theorem room_mem_radius {V : Type} (d : V → Nat) (v : V) (k : Nat) (i : Index V)
    (hv : d v = 3*k) (hi : i ∈ room k v) : d v ≤ radius d i := by
  simp [room] at hi
  rcases hi with rfl | rfl <;> simp [radius, hv] <;> omega

theorem wall_mem_radius {V : Type} (d : V → Nat) (v : V) (k : Nat) (s : Bool)
    (c : Fin 4) (i : Index V) (hv : d v ≤ 3*k+2) (hi : i ∈ wall k s c) :
    d v ≤ radius d i := by
  rcases fin4 c with rfl | rfl | rfl | rfl <;> cases s <;>
    simp [wall] at hi <;> rcases hi with rfl | rfl <;> simp [radius] <;> omega

theorem label_mem_radius {V : Type} (d : V → Nat) (c : V → Fin 4) (v : V)
    (i : Index V) (hi : i ∈ label d c v) : d v ≤ radius d i := by
  let k := d v / 3
  rcases level_cases (d v) with h | h | h
  · have hv : d v = 3*k := h
    rw [label_room d c v k hv] at hi
    exact room_mem_radius d v k i hv hi
  · have hv : d v = 3*k+1 := h
    rw [label_inner d c v k hv] at hi
    exact wall_mem_radius d v k false (c v) i (by omega) hi
  · have hv : d v = 3*k+2 := h
    rw [label_outer d c v k hv] at hi
    exact wall_mem_radius d v k true (c v) i (by omega) hi

-- This packages the exact abstract hypotheses of the face-labelling lemma.
theorem bounded_layer_labelling {V : Type} [DecidableEq V]
    (adj : V → V → Prop) (boundary : V → Prop)
    (d : V → Nat) (c : V → Fin 4)
    (hd : ∀ v w, adj v w → d v ≤ d w+1 ∧ d w ≤ d v+1)
    (hc : ∀ v w, adj v w → c v ≠ c w)
    (hb : ∀ v, boundary v → c v ≠ 0)
    (finiteBall : ∀ n : Nat, ∃ l : List V, ∀ v, d v ≤ n → v ∈ l) :
    ∃ lam : V → List (Index V),
      (∀ v, (lam v).Nodup) ∧
      (∀ v w, adj v w → sd (lam v) (lam w) = 2) ∧
      (∀ v, boundary v → (lam v).length = 2) ∧
      (∀ i : Index V, ∃ l : List V, ∀ v, i ∈ lam v → v ∈ l) := by
  refine ⟨label d c, label_nodup d c, ?_, ?_, ?_⟩
  · intro v w h
    exact label_edge d c v w (hc v w h) (hd v w h).1 (hd v w h).2
  · intro v h
    exact label_boundary d c v (hb v h)
  · intro i
    obtain ⟨l, hl⟩ := finiteBall (radius d i)
    exact ⟨l, fun v h => hl v (label_mem_radius d c v i h)⟩

#print axioms wall_sd
#print axioms label_edge
#print axioms bounded_layer_labelling

end LayerWall
