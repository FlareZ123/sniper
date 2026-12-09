import Std

namespace ThreeColorCounterexample

/-- The first, second, and third colors occupy the successive groups of four. -/
def endpoints (e : Fin 12) : Nat × Nat :=
  ([(0,1),(2,3),(4,5),(6,7), (1,2),(3,4),(5,6),(7,0),
    (0,2),(1,3),(4,6),(5,7)] : List (Nat × Nat))[e.val]!

def incidence (v : Fin 8) : List Nat :=
  ([[0,7,8], [0,4,9], [1,4,8], [1,5,9],
    [2,5,10], [2,6,11], [3,6,10], [3,7,11]] : List (List Nat))[v.val]!

-- The incidence table is faithful to the endpoint table.
 theorem incidence_exact : ∀ (v : Fin 8) (e : Fin 12),
    e.val ∈ incidence v ↔ (endpoints e).1 = v.val ∨ (endpoints e).2 = v.val := by decide

 theorem simple_edges : ∀ e : Fin 12,
    (endpoints e).1 < 8 ∧ (endpoints e).2 < 8 ∧ (endpoints e).1 ≠ (endpoints e).2 := by decide

 theorem distinct_edges : ∀ e f : Fin 12, e ≠ f →
    endpoints e ≠ endpoints f ∧
    endpoints e ≠ ((endpoints f).2,(endpoints f).1) := by decide

 theorem three_perfect_colors : ∀ (v : Fin 8) (c : Fin 3),
    ((incidence v).filter (fun i => i / 4 == c.val)).length = 1 := by decide

-- The first eight edges are the spanning cycle (therefore one connected component).
 theorem spanning_cycle : ∀ v : Fin 8, ∃ e : Fin 8,
    endpoints (e.castLE (by decide : 8 ≤ 12)) = (v.val, (v.val+1)%8) := by decide

def bit (m : BitVec 12) (i : Nat) : Nat := if m.getLsbD i then 1 else 0
 theorem bit_bound (m : BitVec 12) (i : Nat) : bit m i ≤ 1 := by simp [bit]; split <;> decide

/-- Validity for an arbitrary subset of local edges: every vertex is incident to at most one. -/
def valid (m : BitVec 12) : Prop := ∀ v : Fin 8, ((incidence v).map (bit m)).sum ≤ 1

def countA (m : BitVec 12) : Nat := bit m 0 + bit m 1 + bit m 2 + bit m 3
def countB (m : BitVec 12) : Nat := bit m 4 + bit m 5 + bit m 6 + bit m 7
def countC (m : BitVec 12) : Nat := bit m 8 + bit m 9 + bit m 10 + bit m 11

-- Collect the explicit linear inequalities of the eight vertex capacities.
 theorem capacities (m : BitVec 12) (h : valid m) :
    bit m 0 + bit m 7 + bit m 8 ≤ 1 ∧
    bit m 0 + bit m 4 + bit m 9 ≤ 1 ∧
    bit m 1 + bit m 4 + bit m 8 ≤ 1 ∧
    bit m 1 + bit m 5 + bit m 9 ≤ 1 ∧
    bit m 2 + bit m 5 + bit m 10 ≤ 1 ∧
    bit m 2 + bit m 6 + bit m 11 ≤ 1 ∧
    bit m 3 + bit m 6 + bit m 10 ≤ 1 ∧
    bit m 3 + bit m 7 + bit m 11 ≤ 1 := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have h5 := h 5
  have h6 := h 6
  have h7 := h 7
  change bit m 0 + (bit m 7 + (bit m 8 + 0)) ≤ 1 at h0
  change bit m 0 + (bit m 4 + (bit m 9 + 0)) ≤ 1 at h1
  change bit m 1 + (bit m 4 + (bit m 8 + 0)) ≤ 1 at h2
  change bit m 1 + (bit m 5 + (bit m 9 + 0)) ≤ 1 at h3
  change bit m 2 + (bit m 5 + (bit m 10 + 0)) ≤ 1 at h4
  change bit m 2 + (bit m 6 + (bit m 11 + 0)) ≤ 1 at h5
  change bit m 3 + (bit m 6 + (bit m 10 + 0)) ≤ 1 at h6
  change bit m 3 + (bit m 7 + (bit m 11 + 0)) ≤ 1 at h7
  omega

-- If C is unused, an AB-perfect matching is monochromatic.
 theorem zeroC (m : BitVec 12) (h : valid m) (hc : countC m = 0) :
    countA m + countB m ≤ 4 ∧
    (countA m + countB m = 4 → countA m = 4 ∨ countB m = 4) := by
  rcases capacities m h with ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩
  unfold countA countB countC at *
  have hb := bit_bound m 0
  constructor
  · omega
  · intro hs
    omega

-- A C-edge uses two vertices of one parity, leaving at most two AB-edges.
 theorem oneC (m : BitVec 12) (h : valid m) (hc : countC m = 1) :
    countA m + countB m ≤ 2 := by
  rcases capacities m h with ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩
  unfold countA countB countC at *
  omega

/-- No matching in two disjoint copies realizes (3,3,1). -/
 theorem noTarget (m₀ m₁ : BitVec 12) (h₀ : valid m₀) (h₁ : valid m₁) :
    ¬ (countA m₀ + countA m₁ = 3 ∧ countB m₀ + countB m₁ = 3 ∧
       countC m₀ + countC m₁ = 1) := by
  intro ⟨ha,hb,hc⟩
  have split : (countC m₀ = 0 ∧ countC m₁ = 1) ∨ (countC m₀ = 1 ∧ countC m₁ = 0) := by omega
  rcases split with ⟨h0,h1⟩ | ⟨h0,h1⟩
  · have ⟨hcap, hmono⟩ := zeroC m₀ h₀ h0
    have hsmall := oneC m₁ h₁ h1
    have heq : countA m₀ + countB m₀ = 4 := by omega
    rcases hmono heq with he | he <;> omega
  · have ⟨hcap, hmono⟩ := zeroC m₁ h₁ h1
    have hsmall := oneC m₀ h₀ h0
    have heq : countA m₁ + countB m₁ = 4 := by omega
    rcases hmono heq with he | he <;> omega

-- A global edge is (copy,localEdge). Both endpoints have the same copy.
def globalEndpoints (e : Fin 2 × Fin 12) : (Nat × Nat) × (Nat × Nat) :=
  ((e.1.val,(endpoints e.2).1), (e.1.val,(endpoints e.2).2))
 theorem no_cross_edges (e : Fin 2 × Fin 12) :
    (globalEndpoints e).1.1 = (globalEndpoints e).2.1 := rfl

#print axioms incidence_exact
#print axioms simple_edges
#print axioms distinct_edges
#print axioms three_perfect_colors
#print axioms spanning_cycle
#print axioms noTarget
end ThreeColorCounterexample
