import Std

def alphabet : List Nat := [0,1,2]
def prefOK (w : List Nat) : Bool :=
  (List.range (w.length / 2)).all fun n =>
    !(w.take (n+1) == (w.drop (n+1)).take (n+1))
def sf : List Nat → Bool
  | [] => true
  | a::w => prefOK (a::w) && sf w
def enum : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (enum n).flatMap fun w =>
      (alphabet.map fun a => a::w).filter prefOK

theorem enum_complete (w : List Nat)
    (ha : ∀ a ∈ w, a ∈ alphabet) (hs : sf w = true) :
    w ∈ enum w.length := by
  induction w with
  | nil => simp [enum]
  | cons a w ih =>
    have h := (Bool.and_eq_true _ _).mp hs
    have hw : w ∈ enum w.length := ih
      (fun b hb => ha b (List.mem_cons.mpr (Or.inr hb))) h.2
    rw [List.length_cons, enum]
    apply List.mem_flatMap.mpr
    refine ⟨w, hw, List.mem_filter.mpr ⟨?_, h.1⟩⟩
    exact List.mem_map.mpr ⟨a, ha a (List.mem_cons.mpr (Or.inl rfl)), rfl⟩

def edges : List (Nat × Nat) :=
  [(0,9),(2,5),(4,7),(4,13),(5,0),(6,9),(7,2),(8,11),(9,4),(9,12),
   (10,1),(10,13),(11,0),(11,6),(12,3),(12,7),(13,2),(14,5),(14,9),
   (15,4),(15,10)]
def conflict (u v : List Nat) : Bool :=
  edges.any fun e => u[e.1]! == v[e.2]!

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_core :
    (enum 16).all (fun u => (enum 16).all (fun v => conflict u v)) = true := by
  native_decide

theorem finite_obstruction (u v : List Nat)
    (hu : u.length = 16) (hv : v.length = 16)
    (hau : ∀ a ∈ u, a ∈ alphabet) (hav : ∀ a ∈ v, a ∈ alphabet)
    (hsu : sf u = true) (hsv : sf v = true) :
    ∃ e ∈ edges, u[e.1]! = v[e.2]! := by
  have hU := enum_complete u hau hsu
  have hV := enum_complete v hav hsv
  rw [hu] at hU
  rw [hv] at hV
  have hh := List.all_eq_true.mp finite_core u hU
  have hc := List.all_eq_true.mp hh v hV
  rcases List.any_eq_true.mp hc with ⟨e, he, hEq⟩
  exact ⟨e, he, of_decide_eq_true hEq⟩

#eval (enum 16).length
#print axioms finite_obstruction
