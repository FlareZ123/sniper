import Std

/- Abstract counting core. A history prefix is a list of already assigned
vertices; the next label is prescribed by the number of vertices assigned.
Each valid next vertex must be unused, allowed for that label, and have all
its predecessors in the prefix. -/
def extend (allowed pred : Nat → Nat → Bool) (V : List Nat) (s : List Nat) : List (List Nat) :=
  (V.filter fun v => !(s.contains v) && allowed s.length v &&
    V.all (fun u => !(pred u v) || s.contains u)).map (fun v => s ++ [v])

def paths (allowed pred : Nat → Nat → Bool) (V : List Nat) : Nat → List Nat → List (List Nat)
  | 0, s => [s]
  | k+1, s => (extend allowed pred V s).flatMap (paths allowed pred V k)

def count (allowed pred : Nat → Nat → Bool) (V : List Nat) : Nat → List Nat → Nat
  | 0, _ => 1
  | k+1, s => ((extend allowed pred V s).map (count allowed pred V k)).sum

theorem count_eq (allowed pred : Nat → Nat → Bool) (V : List Nat) (k : Nat) (s : List Nat) :
    count allowed pred V k s = (paths allowed pred V k s).length := by
  induction k generalizing s with
  | zero => rfl
  | succ k ih =>
    simp only [count, paths, List.length_flatMap]
    congr 1
    exact List.map_congr_left (fun t _ => ih t)

def sameSet (s t : List Nat) : Prop := ∀ v, s.contains v = t.contains v

theorem sameSet_append (s t : List Nat) (h : sameSet s t) (v : Nat) :
    sameSet (s ++ [v]) (t ++ [v]) := by
  intro u
  have hu := h u
  simp only [List.contains_append, hu]

theorem count_set_invariant (allowed pred : Nat → Nat → Bool) (V : List Nat)
    (k : Nat) (s t : List Nat) (hl : s.length = t.length) (hs : sameSet s t) :
    count allowed pred V k s = count allowed pred V k t := by
  induction k generalizing s t with
  | zero => rfl
  | succ k ih =>
    have hf : (V.filter fun v => !(s.contains v) && allowed s.length v &&
                  V.all (fun u => !(pred u v) || s.contains u)) =
              (V.filter fun v => !(t.contains v) && allowed t.length v &&
                  V.all (fun u => !(pred u v) || t.contains u)) := by
      apply congrArg (fun f => V.filter f)
      funext v
      have hv := hs v
      simp only [hl, hv]
      apply congrArg (fun b => !t.contains v && allowed t.length v && b)
      apply congrArg (fun f => V.all f)
      funext u
      rw [hs u]
    simp only [count, extend, hf, List.map_map]
    congr 1
    apply List.map_congr_left
    intro v _
    apply ih
    · simp [hl]
    · exact sameSet_append s t hs v

#print axioms count_eq
#print axioms count_set_invariant
