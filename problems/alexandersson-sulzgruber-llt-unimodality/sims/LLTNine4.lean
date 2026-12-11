import Std

namespace LLTNine4
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Vertices are 0,...,8, with the displayed topological order.
def parents : List (List Nat) :=
  [[], [], [1], [1], [0,1,2,3], [0,1,2,3], [0,1,2,3], [2,3,6], [0,1,2,3]]

def arcs : List (Nat × Nat) :=
  (parents.zipIdx).flatMap (fun (ps,v) => ps.map (fun u => (u,v)))

def topological : Bool := arcs.all (fun (u,v) => u < v && v < 9)

theorem graph_check : topological = true ∧ arcs.length = 21 ∧ arcs.Nodup := by decide

def inSecond (mask v : Nat) : Bool := (mask / (2^v)) % 2 == 1

def sizeSecond (mask : Nat) : Nat := ((List.range 9).filter (inSecond mask)).length

def internalDegree (mask v : Nat) : Nat :=
  ((parents[v]!).filter (fun u => inSecond mask u == inSecond mask v)).length

def forwardDegree (mask : Nat) : Nat :=
  (arcs.filter (fun (u,v) => !inSecond mask u && inSecond mask v)).length

def valid (mask : Nat) : Bool :=
  sizeSecond mask == 6 && (inSecond mask 0 != inSecond mask 1) &&
  (List.range 7).all (fun i => 0 < internalDegree mask (i+2))

def validMasks : List Nat := (List.range 512).filter valid

theorem valid_masks_check : validMasks = [190,222,238,318,414,430,462,497] := by decide

-- For each non-source vertex, select a nonempty set of internal incoming
-- arcs, removing one factor q; every forward arc is independently optional.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

abbrev Poly := List Nat

def mul (a b : Poly) : Poly :=
  (List.range (a.length + b.length - 1)).map fun j =>
    ((List.range (j+1)).map fun i => a[i]! * b[j-i]!).sum

def binomial (c : Nat) : Poly := (List.range (c+1)).map (choose c)

def nonemptyIncoming (d : Nat) : Poly := (List.range d).map (fun i => choose d (i+1))

def row (mask : Nat) : Poly :=
  (List.range 7).foldl (fun f i => mul f (nonemptyIncoming (internalDegree mask (i+2))))
    (binomial (forwardDegree mask))

def coeff (j : Nat) : Nat := (validMasks.map (fun mask => (row mask)[j]!)).sum

def normalized : Poly := (List.range 15).map coeff

def target : Poly := [163,878,2125,3145,3437,3418,3547,3564,3021,2003,1001,364,91,14,1]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_normalized : normalized = target := by decide

-- Independently, the four analytic block types give
-- t^14 + 3 t^3 A_2 A_3^2 + (3 t^2 + t^3) A_3^3.
def analytic (j : Nat) : Nat :=
  let a2 := nonemptyIncoming 2
  let a3 := nonemptyIncoming 3
  let p := mul a2 (mul a3 a3)
  let r := mul a3 (mul a3 a3)
  choose 14 j + 3*(mul (binomial 3) p)[j]! +
    3*(mul (binomial 2) r)[j]! + (mul (binomial 3) r)[j]!

theorem analytic_check : (List.range 15).map analytic = target := by decide

theorem valley : coeff 4 = 3437 ∧ coeff 5 = 3418 ∧ coeff 6 = 3547 := by
  have h := exact_normalized
  have h4 := congrArg (fun x : Poly => x[4]!) h
  have h5 := congrArg (fun x : Poly => x[5]!) h
  have h6 := congrArg (fun x : Poly => x[6]!) h
  exact ⟨h4,h5,h6⟩

-- The actual polynomial has seven initial zero coefficients.
def fullCoeff (j : Nat) : Nat := if j < 7 then 0 else coeff (j-7)

theorem not_unimodal : ¬ ∃ m : Nat,
    (∀ i : Nat, i < m → fullCoeff i ≤ fullCoeff (i+1)) ∧
    (∀ i : Nat, m ≤ i → fullCoeff (i+1) ≤ fullCoeff i) := by
  intro ⟨m, inc, dec⟩
  obtain ⟨h4,h5,h6⟩ := valley
  by_cases hm : 11 < m
  · have h := inc 11 hm
    change coeff 4 ≤ coeff 5 at h
    omega
  · have h := dec 12 (by omega)
    change coeff 6 ≤ coeff 5 at h
    omega

#print axioms graph_check
#print axioms valid_masks_check
#print axioms exact_normalized
#print axioms analytic_check
#print axioms valley
#print axioms not_unimodal
end LLTNine4
