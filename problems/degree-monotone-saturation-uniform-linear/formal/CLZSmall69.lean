import Std
open List
namespace CLZSmall69
abbrev Edge := Nat × Nat
abbrev Graph := List Edge

def adj (g : Graph) (u v : Nat) : Bool :=
  g.any fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u)
def degree (n : Nat) (g : Graph) (v : Nat) : Nat :=
  ((List.range n).filter (adj g v)).length

def step (n : Nat) (g : Graph) (u v : Nat) : Bool :=
  adj g u v && decide (degree n g u ≤ degree n g v)

def grow (n : Nat) (g : Graph) (u : Nat) (seen : List Nat) : Nat → Bool
  | 0 => true
  | r+1 => (List.range n).any fun v => (!seen.contains v) && step n g u v && grow n g v (v::seen) r

def pathB (n k : Nat) (g : Graph) : Bool :=
  (List.range n).any fun u => grow n g u [u] (k-1)

-- Recursive semantic predicate: r further distinct vertices in range, actual edges,
-- weakly increasing actual degrees, and no revisits to the previous path.
def PathTail (n : Nat) (g : Graph) (u : Nat) (seen : List Nat) : Nat → Prop
  | 0 => True
  | r+1 => ∃ v : Nat, v < n ∧ v ∉ seen ∧ adj g u v = true ∧
      degree n g u ≤ degree n g v ∧ PathTail n g v (v::seen) r

def Path (n k : Nat) (g : Graph) : Prop := ∃ u : Nat, u < n ∧ PathTail n g u [u] (k-1)

theorem grow_spec (n : Nat) (g : Graph) (u : Nat) (seen : List Nat) (r : Nat) :
    grow n g u seen r = true ↔ PathTail n g u seen r := by
  induction r generalizing u seen with
  | zero => simp [grow, PathTail]
  | succ r ih => simp [grow, PathTail, List.any_eq_true, step, ih, and_assoc]

theorem path_spec (n k : Nat) (g : Graph) : pathB n k g = true ↔ Path n k g := by
  simp [pathB, Path, List.any_eq_true, grow_spec]

def satB (n k : Nat) (g : Graph) : Bool :=
  !pathB n k g && (List.range n).all (fun u => (List.range n).all (fun v =>
    if u < v && !adj g u v then pathB n k ((u,v)::g) else true))

def Saturated (n k : Nat) (g : Graph) : Prop :=
  ¬ Path n k g ∧ ∀ u v : Nat, u < n → v < n → u < v → adj g u v = false → Path n k ((u,v)::g)

theorem sat_spec (n k : Nat) (g : Graph) : satB n k g = true ↔ Saturated n k g := by
  simp only [satB, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range, Saturated]
  constructor
  · intro ⟨old, all⟩
    constructor
    · intro p
      have h := (path_spec n k g).mpr p
      simp [h] at old
    · intro u v hu hv huv he
      have h := all u hu v hv
      simpa [huv, he, path_spec] using h
  · intro ⟨old, all⟩
    constructor
    · cases h : pathB n k g with
      | false => rfl
      | true => exact False.elim (old ((path_spec n k g).mp h))
    · intro u hu v hv
      by_cases huv : u < v
      · cases he : adj g u v with
        | false => simpa [huv, he] using (path_spec n k ((u,v)::g)).mpr (all u v hu hv huv he)
        | true => simp [huv]
      · simp [huv]

def G11 : Graph := [(0,2),(0,4),(0,8),(1,4),(1,7),(1,9),(1,10),(2,5),(2,6),(2,9),(3,5),(3,9),(4,7),(4,10),(5,10),(6,7),(6,8),(7,10)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness11 : Saturated 11 7 G11 := by
  apply (sat_spec 11 7 G11).mp
  decide

theorem edges11 : G11.length = 18 := by decide
def G12 : Graph := [(0,6),(0,7),(1,5),(1,9),(1,11),(2,3),(2,11),(3,4),(3,7),(4,5),(4,6),(4,8),(5,8),(5,10),(6,10),(7,8),(8,11),(9,10)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness12 : Saturated 12 7 G12 := by
  apply (sat_spec 12 7 G12).mp
  decide
theorem edges12 : G12.length = 18 := by decide

def G13 : Graph := [(0,4),(0,7),(0,9),(0,10),(1,8),(1,11),(2,3),(2,4),(2,9),(3,5),(3,8),(3,11),(4,6),(4,7),(5,7),(5,11),(6,8),(6,12),(9,10),(10,12)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness13 : Saturated 13 7 G13 := by
  apply (sat_spec 13 7 G13).mp
  decide
theorem edges13 : G13.length = 20 := by decide
def G11eight : Graph := [(0,5),(0,7),(0,8),(1,2),(1,5),(1,9),(1,10),(2,3),(2,5),(2,6),(2,9),(3,4),(3,8),(3,9),(4,6),(4,8),(5,6),(6,8),(6,9),(7,10),(9,10)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness11eight : Saturated 11 8 G11eight := by
  apply (sat_spec 11 8 G11eight).mp
  decide
theorem edges11eight : G11eight.length = 21 := by decide
#print axioms witness11eight
#print axioms edges11eight
#print axioms witness12
#print axioms edges12
#print axioms witness13
#print axioms edges13
#print axioms grow_spec
#print axioms path_spec
#print axioms sat_spec
#print axioms witness11
#print axioms edges11
end CLZSmall69
