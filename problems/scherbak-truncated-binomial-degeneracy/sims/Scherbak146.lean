import Std

/- Independent finite certificate for Scherbak's question (not Conj. 3).
   Coefficients and derivative jets are generated from the literal binomial
   definition; the determinant is the recursive cofactor definition. -/
namespace Scherbak146

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def falling (j r : Nat) : Nat :=
  (List.range r).foldl (fun a i => a * (j-i)) 1

def jet (d m r : Nat) (q : Nat) : Int :=
  ((List.range (m+1)).drop r).foldl
    (fun a j => a + (choose d j * falling j r : Nat) * (-1 : Int)^(j-r) * (q : Int)^(d-j)) 0

def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | _+1, [] => 0
  | n+1, h::rows =>
    h.zipIdx.foldl (fun a (v,i) =>
      a + (if i % 2 = 0 then v else -v) *
      det n (rows.map (fun row => row.eraseIdx i))) 0

def wronskian (d : Nat) (ms : List Nat) (q : Nat) : Int :=
  det ms.length ((List.range ms.length).map (fun r => ms.map (fun m => jet d m r q)))

-- Derivative of the Wronskian: differentiating any nonlast row
-- duplicates the next row, so only the last-row replacement survives.
def derivativeWronskian (d : Nat) (ms : List Nat) (q : Nat) : Int :=
  det ms.length (((List.range (ms.length-1)) ++ [ms.length]).map
    (fun r => ms.map (fun m => jet d m r q)))

-- Source-admissible flag, two adjacent zero intermediate determinants,
-- repeated fourth determinant, nonzero full determinant at the same point.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rankFourLiteralWitness :
  let q : Nat := 3
  0 ≤ (1 : Nat) ∧ 1 < 2 ∧ 2 < 3 ∧ 3 < 5 ∧ 5 < 9 ∧
  1 < q ∧
  wronskian 9 [1,2,3] q = 0 ∧
  wronskian 9 [1,2,3,5] q = 0 ∧
  derivativeWronskian 9 [1,2,3,5] q = 0 ∧
  wronskian 9 [1,2,3,5,9] q ≠ 0 := by decide

-- A smaller-degree independent witness, in rank five rather than four.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rankFiveLiteralWitness :
  let q : Nat := 2
  0 ≤ (1 : Nat) ∧ 1 < 2 ∧ 2 < 3 ∧ 3 < 4 ∧ 4 < 6 ∧ 6 < 8 ∧
  1 < q ∧
  wronskian 8 [1,2,3,4] q = 0 ∧
  wronskian 8 [1,2,3,4,6] q = 0 ∧
  derivativeWronskian 8 [1,2,3,4,6] q = 0 ∧
  wronskian 8 [1,2,3,4,6,8] q ≠ 0 := by decide

#print axioms rankFourLiteralWitness
#print axioms rankFiveLiteralWitness
end Scherbak146

namespace Scherbak146
-- Cleared discriminant of the entire one-gap (excess-two) family.
theorem oneGapDiscriminant (b K d : Int) :
  (d*(b+1)*(K-b)+(d-b)*(b-1)*K)^2 - 4*(b*K*(K-b))*(b*d*(d-b)) =
    b^2*(d-K)*(d*((b+1)^2-4*K)-(b-1)^2*K) := by
  grind

-- In the admissible range, the other discriminant factors cannot vanish.
theorem oneGapDoubleIff (b K d : Int) (hb : 2 ≤ b) (_hK : b < K) (hd : K < d) :
  ((d*(b+1)*(K-b)+(d-b)*(b-1)*K)^2 - 4*(b*K*(K-b))*(b*d*(d-b)) = 0) ↔
    d*((b+1)^2-4*K)=(b-1)^2*K := by
  rw [oneGapDiscriminant]
  have hb' : b ≠ 0 := by omega
  have hd' : d ≠ K := by omega
  have hsq : b^2 ≠ 0 := by
    rw [Int.pow_succ, Int.pow_succ, Int.pow_zero, Int.one_mul]
    exact Int.mul_ne_zero hb' hb'
  simp [Int.mul_eq_zero, Int.sub_eq_zero, hsq, hd']

#print axioms oneGapDiscriminant
#print axioms oneGapDoubleIff
end Scherbak146

namespace Scherbak146
-- An infinite family of admissible integral zero-discriminant parameters.
theorem evenGapFamily (t : Int) (ht : 2 ≤ t) :
  let b := 2*t
  let K := t*(t+1)
  let d := (b-1)^2*K
  2 ≤ b ∧ b < K ∧ K < d ∧ d*((b+1)^2-4*K)=(b-1)^2*K := by
  dsimp only
  have p1 : 0 < t*(t-1) := Int.mul_pos (by omega) (by omega)
  have p2 : 0 < t*(t+1) := Int.mul_pos (by omega) (by omega)
  have p3 : 0 < (2*t)*(2*t-2) := Int.mul_pos (by omega) (by omega)
  have p4 : 0 < ((2*t)*(2*t-2))*(t*(t+1)) := Int.mul_pos p3 p2
  refine ⟨by omega, ?_, ?_, ?_⟩
  · have h : t*(t+1)-2*t = t*(t-1) := by grind
    omega
  · have h : (2*t-1)^2*(t*(t+1))-t*(t+1) = ((2*t)*(2*t-2))*(t*(t+1)) := by grind
    omega
  · grind
#print axioms evenGapFamily
end Scherbak146
