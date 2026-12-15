import Std

namespace WOWII395aAgent17.CubicBaseCriterion

abbrev V10 := Fin 10
abbrev V13 := Fin 13
abbrev M10 := Fin 1024
abbrev M13 := Fin 8192

def hEdges : List (Nat × Nat) := [
  (0,2),(0,4),(0,6),(1,5),(1,6),(1,8),(2,5),(2,7),
  (3,6),(3,8),(3,9),(4,7),(4,8),(5,9),(7,9)]
def fEdges : List (Nat × Nat) := hEdges.filter (fun e => e != (5,9))
def qEdges : List (Nat × Nat) := [
  (0,2),(0,4),(0,6),(1,5),(1,6),(1,8),(2,5),(2,7),
  (3,6),(3,8),(3,9),(4,7),(4,8),(7,9),
  (5,10),(10,11),(11,12),(12,9)]
def k33Edges : List (Nat × Nat) :=
  (List.range 3).flatMap (fun i => (List.range 3).map (fun j => (i,j+3)))
def k33MinusEdge : List (Nat × Nat) := k33Edges.filter (fun e => e != (0,3))
def adjFrom (edges : List (Nat × Nat)) (u v : Nat) : Bool :=
  edges.contains (u,v) || edges.contains (v,u)
def adjH (u v : V10) : Bool := adjFrom hEdges u.val v.val
def adjF (u v : V10) : Bool := adjFrom fEdges u.val v.val
def adjK33F (u v : Fin 6) : Bool := adjFrom k33MinusEdge u.val v.val
def adjQ (u v : V13) : Bool := adjFrom qEdges u.val v.val

def vertices10 : List V10 := List.ofFn (fun i : Fin 10 => i)
def masks10 : List M10 := List.ofFn (fun i : Fin 1024 => i)
def vertices13 : List V13 := List.ofFn (fun i : Fin 13 => i)
def masks13 : List M13 := List.ofFn (fun i : Fin 8192 => i)
def vertices6 : List (Fin 6) := List.ofFn (fun i : Fin 6 => i)
def masks6 : List (Fin 64) := List.ofFn (fun i : Fin 64 => i)

def selected10 (mask : M10) (v : V10) : Bool :=
  ((mask.val / 2 ^ v.val) % 2) == 1
def selected13 (mask : M13) (v : V13) : Bool :=
  ((mask.val / 2 ^ v.val) % 2) == 1
def selected6 (mask : Fin 64) (v : Fin 6) : Bool :=
  ((mask.val / 2 ^ v.val) % 2) == 1
def selectedCountH (v : V10) (mask : M10) : Nat :=
  (vertices10.filter (fun w => adjH v w && selected10 mask w)).length
def selectedCountF (v : V10) (mask : M10) : Nat :=
  (vertices10.filter (fun w => adjF v w && selected10 mask w)).length
def selectedCountK33F (v : Fin 6) (mask : Fin 64) : Nat :=
  (vertices6.filter (fun w => adjK33F v w && selected6 mask w)).length
def selectedCountQ (v : V13) (mask : M13) : Nat :=
  (vertices13.filter (fun w => adjQ v w && selected13 mask w)).length
def selectedSize10 (mask : M10) : Nat :=
  (vertices10.filter (selected10 mask)).length
def selectedSize13 (mask : M13) : Nat :=
  (vertices13.filter (selected13 mask)).length
def selectedSize6 (mask : Fin 64) : Nat :=
  (vertices6.filter (selected6 mask)).length

def dissH (mask : M10) : Bool :=
  vertices10.all (fun v =>
    if selected10 mask v then decide (selectedCountH v mask ≤ 1) else true)
def dissF (mask : M10) : Bool :=
  vertices10.all (fun v =>
    if selected10 mask v then decide (selectedCountF v mask ≤ 1) else true)
def dissK33F (mask : Fin 64) : Bool :=
  vertices6.all (fun v =>
    if selected6 mask v then decide (selectedCountK33F v mask ≤ 1) else true)
def rootExemptQ (mask : M13) : Bool :=
  vertices13.all (fun v =>
    if v.val != 11 && selected13 mask v == false then
      decide (2 ≤ selectedCountQ v mask) else true)
def rootOneQ (mask : M13) : Bool :=
  vertices13.all (fun v =>
    if selected13 mask v == false then
      decide ((if v.val == 11 then 1 else 2) ≤ selectedCountQ v mask) else true)
def rootTwoQ (mask : M13) : Bool :=
  vertices13.all (fun v =>
    if selected13 mask v == false then decide (2 ≤ selectedCountQ v mask) else true)

def witnessQ : M13 := 5259
def witnessF : M10 := 884

theorem old_hypothesis_alpha_h :
    ∀ mask ∈ masks10, dissH mask = true → selectedSize10 mask ≤ 5 := by
  native_decide
theorem old_hypothesis_edge_transversal :
    ∀ mask ∈ masks10, dissH mask = true → selectedSize10 mask = 5 →
      (selected10 mask ⟨5, by decide⟩ || selected10 mask ⟨9, by decide⟩) = true := by
  native_decide
theorem old_hypothesis_witness :
    ∃ mask ∈ masks10, dissH mask = true ∧ selectedSize10 mask = 5 := by
  native_decide
theorem deleted_edge_alpha_six :
    ∀ mask ∈ masks10, dissF mask = true → selectedSize10 mask ≤ 6 := by
  native_decide
theorem deleted_edge_witness :
    ∃ mask ∈ masks10, dissF mask = true ∧ selectedSize10 mask = 6 := by
  native_decide
theorem deleted_edge_explicit_witness :
    dissF witnessF = true ∧ selectedSize10 witnessF = 6 := by
  native_decide
theorem q_root_exempt_lower :
    ∀ mask ∈ masks13, rootExemptQ mask = true → 6 ≤ selectedSize13 mask := by
  native_decide
theorem q_root_one_lower :
    ∀ mask ∈ masks13, rootOneQ mask = true → 6 ≤ selectedSize13 mask := by
  native_decide
theorem q_root_two_lower :
    ∀ mask ∈ masks13, rootTwoQ mask = true → 6 ≤ selectedSize13 mask := by
  native_decide
theorem q_witness_valid : rootExemptQ witnessQ = true := by
  native_decide
theorem q_witness_root_one : rootOneQ witnessQ = true := by
  native_decide
theorem q_witness_root_two : rootTwoQ witnessQ = true := by
  native_decide
theorem q_witness_size : selectedSize13 witnessQ = 6 := by
  native_decide
theorem q_neighborhood_independent :
    adjQ ⟨5, by decide⟩ ⟨9, by decide⟩ = false ∧
    adjQ ⟨5, by decide⟩ ⟨11, by decide⟩ = false ∧
    adjQ ⟨9, by decide⟩ ⟨11, by decide⟩ = false := by
  native_decide
theorem corrected_k33_alpha :
    ∀ mask ∈ masks6, dissK33F mask = true → selectedSize6 mask ≤ 3 := by
  native_decide
theorem corrected_k33_edge_transversal :
    ∀ mask ∈ masks6, dissK33F mask = true → selectedSize6 mask = 3 →
      (selected6 mask ⟨0, by decide⟩ || selected6 mask ⟨3, by decide⟩) = true := by
  native_decide
theorem corrected_k33_witness :
    ∃ mask ∈ masks6, dissK33F mask = true ∧ selectedSize6 mask = 3 := by
  native_decide

#print axioms old_hypothesis_alpha_h
#print axioms old_hypothesis_edge_transversal
#print axioms deleted_edge_alpha_six
#print axioms q_root_exempt_lower
#print axioms q_witness_valid
#print axioms corrected_k33_edge_transversal

end WOWII395aAgent17.CubicBaseCriterion
