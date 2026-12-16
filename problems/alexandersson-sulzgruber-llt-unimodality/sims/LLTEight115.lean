import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace LLTEight115

def parents : List Nat := [0,1,1,1,11,23,37,13]
def vertices : List Nat := List.range 8
def arcs : List (Nat × Nat) := vertices.flatMap fun v =>
  ((List.range v).filter fun u => (parents[v]!).testBit u).map fun u => (u,v)
def inBlock (b v : Nat) : Bool := b.testBit v
def internal (b v : Nat) : Nat := (arcs.filter fun (u,w) =>
  w == v && (inBlock b u == inBlock b v)).length
def cross (b : Nat) : Nat := (arcs.filter fun (u,v) =>
  !inBlock b u && inBlock b v).length
def size (b : Nat) : Nat := (vertices.filter (inBlock b)).length
def valid (b : Nat) : Bool := size b == 5 &&
  (vertices.filter (fun v => internal b v == 0)).length == 2

def masks : List Nat := (List.range 256).filter valid

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def coeff (p : List Nat) (i : Nat) : Nat := p[i]?.getD 0

def mul (p r : List Nat) : List Nat :=
  (List.range (p.length+r.length-1)).map fun i =>
  ((List.range (i+1)).map fun j => coeff p j * coeff r (i-j)).sum

def binomPoly (d : Nat) : List Nat := (List.range (d+1)).map (choose d)
def internalPoly (d : Nat) : List Nat := if d == 0 then [1] else
  (List.range d).map fun j => choose d (j+1)
def blockPoly (b : Nat) : List Nat :=
  vertices.foldl (fun p v => mul p (internalPoly (internal b v))) (binomPoly (cross b))
def normalized (j : Nat) : Nat := (masks.map fun b => coeff (blockPoly b) j).sum
def shifted (j : Nat) : Nat := if j < 6 then 0 else normalized (j-6)

theorem graph_check : arcs.length = 16 ∧ arcs.Nodup ∧ ∀ e ∈ arcs, e.1 < e.2 ∧ e.2 < 8 := by decide

theorem valid_masks_check : masks = [59,91,103,143,155,157,199,205,248] := by decide

theorem exact_normalized : (List.range 11).map normalized = [59,175,235,231,243,256,210,120,45,10,1] := by decide

theorem valley : shifted 8 = 235 ∧ shifted 9 = 231 ∧ shifted 10 = 243 := by decide

theorem not_unimodal : ¬ ∃ m : Nat,
    (∀ i : Nat, i < m → shifted i ≤ shifted (i+1)) ∧
    (∀ i : Nat, m ≤ i → shifted (i+1) ≤ shifted i) := by
  intro ⟨m, inc, dec⟩
  have hv := valley
  by_cases h : 8 < m
  · have h' := inc 8 h
    change shifted 8 ≤ shifted 9 at h'
    omega
  · have h' := dec 9 (by omega)
    change shifted 10 ≤ shifted 9 at h'
    omega

#print axioms graph_check
#print axioms valid_masks_check
#print axioms exact_normalized
#print axioms valley
#print axioms not_unimodal
end LLTEight115
