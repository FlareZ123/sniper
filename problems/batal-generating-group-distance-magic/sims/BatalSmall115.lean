import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace BatalSmall115

-- Literal graph row convention: bit j denotes adjacency to label j+1.
def sumLabels (n r : Nat) : Nat := ((List.range n).map (fun j => if r.testBit j then j+1 else 0)).sum

def opts (n k : Nat) : List Nat := (List.range (2^n)).filter (fun r => sumLabels n r == k)
def allowed (p : List Nat) (r : Nat) : Bool :=
  !r.testBit p.length && (List.range p.length).all (fun j => r.testBit j == p[j]!.testBit p.length)

def extend (os : List Nat) (p : List Nat) : Nat → List (List Nat)
| 0 => [p]
| t+1 => (os.filter (allowed p)).flatMap (fun r => extend os (p++[r]) t)

def graphs (n k : Nat) : List (List Nat) := extend (opts n k) [] n

def ValidExtension (os : List Nat) (p : List Nat) : List Nat → Prop
| [] => True
| r::rs => r ∈ os ∧ allowed p r = true ∧ ValidExtension os (p++[r]) rs

theorem extend_complete (os p rs : List Nat) (h : ValidExtension os p rs) :
    p++rs ∈ extend os p rs.length := by
  induction rs generalizing p with
  | nil => simp [extend]
  | cons r rs ih =>
    obtain ⟨hr,ha,ht⟩ := h
    simp only [List.length_cons, extend, List.mem_flatMap]
    refine ⟨r,List.mem_filter.mpr ⟨hr,ha⟩,?_⟩
    have he := ih (p++[r]) ht
    simpa [List.append_assoc] using he

def GraphOk (n k : Nat) (rows : List Nat) : Prop := rows.length = n ∧
  ∀ i : Fin n, rows[i.val]! < 2^n ∧ rows[i.val]!.testBit i.val = false ∧
    sumLabels n rows[i.val]! = k ∧ ∀ j : Fin n, rows[i.val]!.testBit j.val = rows[j.val]!.testBit i.val


-- Every valid adjacency matrix is visited by the recursive search.
theorem valid_extension (n k : Nat) (p rs : List Nat) (h : GraphOk n k (p++rs)) :
    ValidExtension (opts n k) p rs := by
  induction rs generalizing p with
  | nil => trivial
  | cons r rs ih =>
    have hi : p.length < n := by have := h.1; simp at this; omega
    have hlen : p.length < (p++r::rs).length := by simp
    have he : (p++r::rs)[p.length]! = r := by
      rw [List.getElem!_eq_getElem?_getD, List.getElem?_append_right (by omega)]
      simp
    have hp := h.2 ⟨p.length,hi⟩
    simp only [he] at hp
    refine ⟨List.mem_filter.mpr ⟨List.mem_range.mpr hp.1,by simpa using hp.2.2.1⟩, ?_, ?_⟩
    · simp only [allowed, Bool.and_eq_true, Bool.not_eq_true', hp.2.1, List.all_eq_true, true_and]
      intro j hj
      have hj' := List.mem_range.mp hj
      have hjn : j < n := by omega
      have hjlen : j < (p++r::rs).length := by simp; omega
      have hj_eq : (p++r::rs)[j]! = p[j]! := by
        simp [List.getElem!_eq_getElem?_getD, List.getElem?_append_left hj']
      have hh := hp.2.2.2 ⟨j,hjn⟩
      simpa [hj_eq] using hh
    · apply ih (p++[r]); simpa [List.append_assoc] using h

theorem graphs_complete (n k : Nat) (rs : List Nat) (h : GraphOk n k rs) : rs ∈ graphs n k := by
  have h' : GraphOk n k ([]++rs) := by simpa using h
  have he := extend_complete (opts n k) [] rs (valid_extension n k [] rs h')
  simpa [graphs,h.1] using he

#print axioms extend_complete
#print axioms valid_extension
#print axioms graphs_complete
end BatalSmall115
