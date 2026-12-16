import Std

/-! Literal Q8 orientation semantics and a kernel-checked attaining witness.
Vertices are the 8-bit integers; coordinate i is flipped by xor (1 <<< i).
The upper bound is proved analytically in the manuscript, with its scalar
rank arithmetic checked in AntipodalRank40.lean. -/
namespace Hypercube144Agent40

set_option maxRecDepth 20000
set_option maxHeartbeats 0

def vertices : List Nat := List.range 256
def coordinates : List Nat := List.range 8
def neighbor (v i : Nat) : Nat := v ^^^ (1 <<< i)
def odd (v : Nat) : Bool := coordinates.countP (fun i => v.testBit i) % 2 == 1
def syndrome (v : Nat) : Nat :=
  coordinates.foldl (fun s i => if v.testBit i then s ^^^ i else s) 0
def isCode (v : Nat) : Bool := !odd v && syndrome v == 0

-- arc v i = true iff the edge between v and its i-neighbor points away from v.
def codeOrientation (v i : Nat) : Bool :=
  if odd v then isCode (neighbor v i) else !isCode v

def IsOrientation (arc : Nat → Nat → Bool) : Prop :=
  ∀ v, v < 256 → ∀ i, i < 8 → arc v i = !(arc (neighbor v i) i)

def indegree (arc : Nat → Nat → Bool) (v : Nat) : Nat :=
  coordinates.countP (fun i => arc (neighbor v i) i)

def highCount (arc : Nat → Nat → Bool) (k : Nat) : Nat :=
  vertices.countP (fun v => decide (k ≤ indegree arc v))

def validCheck : Bool :=
  vertices.all (fun v => coordinates.all (fun i =>
    decide (neighbor v i < 256) &&
    (neighbor (neighbor v i) i == v) &&
    (codeOrientation v i == !(codeOrientation (neighbor v i) i))))

theorem validCheckPass : validCheck = true := by decide

theorem neighborBoundAndInvolution (v i : Nat) (hv : v < 256) (hi : i < 8) :
    neighbor v i < 256 ∧ neighbor (neighbor v i) i = v := by
  have h := List.all_eq_true.mp validCheckPass v (List.mem_range.mpr hv)
  have h' := List.all_eq_true.mp h i (List.mem_range.mpr hi)
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h'
  exact h'.1

theorem codeOrientationValid : IsOrientation codeOrientation := by
  intro v hv i hi
  have h := List.all_eq_true.mp validCheckPass v (List.mem_range.mpr hv)
  have h' := List.all_eq_true.mp h i (List.mem_range.mpr hi)
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h'
  exact h'.2

theorem attainingHighCount : highCount codeOrientation 7 = 144 := by decide

theorem literalLowerWitness : ∃ arc : Nat → Nat → Bool,
    IsOrientation arc ∧ highCount arc 7 = 144 :=
  ⟨codeOrientation, codeOrientationValid, attainingHighCount⟩

-- Local mixed-parity inequality in the upper-bound proof. The minority
-- parity contains m low vertices. At most floor(9/m) internal edges are
-- incident to some one of them; at least h high neighbors remain.
theorem localMixedCases : (List.range 10).all (fun m =>
    if 2 ≤ m then
      let h := 8 - 9 / m
      decide (h * (h-1) / 2 > h + m - 1)
    else true) = true := by decide

theorem localMixedInequality (m : Nat) (hm : 2 ≤ m) (hm' : m ≤ 9) :
    let h := 8 - 9 / m
    h * (h-1) / 2 > h + m - 1 := by
  have h := List.all_eq_true.mp localMixedCases m (List.mem_range.mpr (by omega))
  simpa [hm] using h

#print axioms validCheckPass
#print axioms neighborBoundAndInvolution
#print axioms codeOrientationValid
#print axioms attainingHighCount
#print axioms literalLowerWitness
#print axioms localMixedCases
#print axioms localMixedInequality
end Hypercube144Agent40
