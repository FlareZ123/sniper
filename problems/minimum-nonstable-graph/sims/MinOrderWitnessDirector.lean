import Std

set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace MinOrderWitnessDirector
abbrev V := Fin 13

def vertices : List V := List.finRange 13

def compEdge (u v : V) : Bool :=
  u != v && ((u.val < 6 && v.val < 6) ||
    (6 ≤ u.val && u.val < 9 && 9 ≤ v.val) ||
    (6 ≤ v.val && v.val < 9 && 9 ≤ u.val) ||
    (u.val == 0 && 6 ≤ v.val && v.val < 9) ||
    (v.val == 0 && 6 ≤ u.val && u.val < 9) ||
    (u.val == 1 && 9 ≤ v.val) || (v.val == 1 && 9 ≤ u.val))

def Adj (u v : V) : Prop := u ≠ v ∧ compEdge u v = false
instance (u v : V) : Decidable (Adj u v) := inferInstanceAs (Decidable (_ ∧ _))

theorem simple : (∀ u : V, ¬ Adj u u) ∧ (∀ u v : V, Adj u v ↔ Adj v u) := by decide

theorem vertices_exact : vertices.Nodup ∧ vertices.length = 13 ∧ (∀ u : V, u ∈ vertices) := by decide

def independent (s : List V) : Prop := s.Pairwise (fun u v => u ≠ v ∧ ¬ Adj u v)

theorem complement_correct : ∀ u v : V, compEdge u v = true ↔ u ≠ v ∧ ¬ Adj u v := by decide

-- Recursively enumerate exactly the increasing independent subsets of a vertex list.
def cliques : List V → List (List V)
  | [] => [[]]
  | u :: us =>
    let cs := cliques us
    cs ++ (cs.filter (fun s => s.all (compEdge u))).map (fun s => u :: s)

theorem mem_cliques (vs s : List V) : s ∈ cliques vs ↔ s.Sublist vs ∧ independent s := by
  induction vs generalizing s with
  | nil => cases s <;> simp [cliques, independent]
  | cons u us ih =>
    simp only [cliques, List.mem_append, List.mem_map, List.mem_filter, List.all_eq_true, ih, List.sublist_cons_iff]
    constructor
    · rintro (⟨hs,hi⟩ | ⟨r,⟨⟨hr,hi⟩,ha⟩,rfl⟩)
      · exact ⟨Or.inl hs,hi⟩
      · exact ⟨Or.inr ⟨r,rfl,hr⟩,List.Pairwise.cons (fun v hv => (complement_correct u v).mp (ha v hv)) hi⟩
    · rintro ⟨(hs | ⟨r,rfl,hr⟩),hi⟩
      · exact Or.inl ⟨hs,hi⟩
      · obtain ⟨ha,hp⟩ := List.pairwise_cons.mp hi
        exact Or.inr ⟨r,⟨⟨hr,hp⟩,fun v hv => (complement_correct u v).mpr (ha v hv)⟩,rfl⟩

def coeff (k : Nat) : Nat := (cliques vertices).countP (fun s => s.length == k)

def coefficients : List Nat := (List.range 14).map coeff

theorem no_duplicate_sets : (cliques vertices).Nodup := by decide

theorem exact_coefficients : coefficients = [1,13,34,20,15,6,1,0,0,0,0,0,0,0] := by decide

theorem every_size_bound (s : List V) (hs : s ∈ cliques vertices) : s.length ≤ 13 := by
  have h := (mem_cliques vertices s).mp hs
  have hh := h.1.length_le
  rw [vertices_exact.2.1] at hh
  exact hh

def hurwitz (i j : Nat) : Int :=
  if i ≤ 2*j+1 && 2*j+1-i ≤ 6 then Int.ofNat (coefficients[6-(2*j+1-i)]!) else 0

-- Laplace expansion along the first row (zero-based indexing).
def det : (n : Nat) → (Nat → Nat → Int) → Int
  | 0, _ => 1
  | n+1, a => (List.range (n+1)).foldl (fun acc j =>
      acc + (if j % 2 == 0 then 1 else -1) * a 0 j *
        det n (fun r c => a (r+1) (if c < j then c else c+1))) 0

theorem fourth_minor : det 4 hurwitz = -2111 := by
  have hc : coefficients = [1,13,34,20,15,6,1,0,0,0,0,0,0,0] := exact_coefficients
  unfold hurwitz
  rw [hc]
  decide

theorem negative_minor : det 4 hurwitz < 0 := by rw [fourth_minor]; decide

#print axioms simple
#print axioms vertices_exact
#print axioms complement_correct
#print axioms mem_cliques
#print axioms no_duplicate_sets
#print axioms exact_coefficients
#print axioms every_size_bound
#print axioms fourth_minor
#print axioms negative_minor
end MinOrderWitnessDirector
