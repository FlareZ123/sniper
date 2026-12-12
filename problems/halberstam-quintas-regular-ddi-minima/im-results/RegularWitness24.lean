import Std
namespace RegularWitness24

def V (n : Nat) := List.range n
def hasEdge (edges : List (Nat × Nat)) (u v : Nat) : Bool :=
  edges.contains (min u v, max u v)
def sphereNext (n : Nat) (edges : List (Nat × Nat)) (b : List Nat) : List Nat :=
  (V n).filter (fun v => b.contains v || b.any (hasEdge edges v))
def ball (n : Nat) (edges : List (Nat × Nat)) (v : Nat) : Nat → List Nat
  | 0 => [v]
  | k+1 => sphereNext n edges (ball n edges v k)
def profile (n : Nat) (edges : List (Nat × Nat)) (v D : Nat) : List Nat :=
  (List.range D).map (fun i => (ball n edges v (i+1)).length - (ball n edges v i).length)
def check (n d D : Nat) (edges : List (Nat × Nat)) : Bool :=
  edges.all (fun e => e.1 < e.2 && e.2 < n) && decide edges.Nodup &&
  (V n).all (fun v => (ball n edges v 1).length == d+1) &&
  (V n).all (fun v => (ball n edges v D).length == n) &&
  (V n).any (fun v => (ball n edges v (D-1)).length < n) &&
  decide (((V n).map (fun v => profile n edges v D)).Nodup)

def E : List (Nat × Nat) := [(0,1),(0,7),(0,9),(0,12),(0,16),(1,7),(1,8),(1,16),(1,17),(2,6),(2,10),(2,11),(2,15),(2,18),(3,9),(3,10),(3,12),(3,14),(3,15),(4,5),(4,10),(4,11),(4,12),(4,13),(5,6),(5,10),(5,13),(5,19),(6,10),(6,18),(6,19),(7,8),(7,9),(7,17),(8,9),(8,16),(8,17),(9,14),(11,13),(11,15),(11,19),(12,13),(12,15),(13,19),(14,16),(14,17),(14,18),(15,18),(16,17),(18,19)]
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem five_regular_twenty_diameter_four : check 20 5 4 E = true := by decide

/-- The reachability relation of walks of at most k edges, allowing pauses. -/
def Reach (edges : List (Nat × Nat)) (n root : Nat) : Nat → Nat → Prop
  | 0, v => v = root
  | k+1, v => v < n ∧ (Reach edges n root k v ∨ ∃ u, Reach edges n root k u ∧ hasEdge edges v u = true)

theorem ball_correct (n : Nat) (edges : List (Nat × Nat)) (v : Nat) :
    ∀ k w, w ∈ ball n edges v k ↔ Reach edges n v k w := by
  intro k
  induction k with
  | zero => intro w; simp [ball, Reach]
  | succ k ih =>
    intro w
    simp only [ball, sphereNext, List.mem_filter, V, List.mem_range, Bool.or_eq_true, List.contains_iff_mem, List.any_eq_true, Reach]
    constructor
    · rintro ⟨hw, h|h⟩
      · exact ⟨hw, Or.inl ((ih w).mp h)⟩
      · obtain ⟨u, hu, he⟩ := h
        exact ⟨hw, Or.inr ⟨u, (ih u).mp hu, he⟩⟩
    · rintro ⟨hw, h|h⟩
      · exact ⟨hw, Or.inl ((ih w).mpr h)⟩
      · obtain ⟨u, hu, he⟩ := h
        exact ⟨hw, Or.inr ⟨u, (ih u).mpr hu, he⟩⟩

#print axioms five_regular_twenty_diameter_four
#print axioms ball_correct
end RegularWitness24
