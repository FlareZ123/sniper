import Std
namespace PosetFano99

def count (n : Nat) : Nat := ((List.range 14).filter (fun j => n.testBit j)).length
-- Two copies of each Fano line: translates of {0,1,3} mod 7.
def block (i : Nat) : Nat :=
  ((List.range 14).filter (fun j =>
    let x := j / 2
    x == i || x == (i+6)%7 || x == (i+4)%7)).foldl (fun s j => s + 2^j) 0

def low (i : Nat) : Nat := 3 * 2^(2*i)

def high (i : Nat) : Nat := (block i) ^^^ (low i)

theorem incidenceSizes : (List.range 7).all (fun i =>
    count (block i) == 6 && count (low i) == 2 && count (high i) == 4 &&
    (high i &&& low i) == 0 && (high i ||| low i) == block i) = true := by decide

theorem pointDegrees : (List.range 14).all (fun j =>
    ((List.range 7).filter (fun i => (block i).testBit j)).length == 3) = true := by decide

theorem pairOverlap : (List.range 7).all (fun i => (List.range 7).all (fun j =>
    i == j || (count (block i &&& block j) == 2 &&
      (count (low i &&& block j) == 0 || count (low i &&& block j) == 2) &&
      (count (low j &&& block i) == 0 || count (low j &&& block i) == 2)))) = true := by decide

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def cHigh (i : Nat) : Nat := if i ≤ 3 then choose (4-i) (3-i) else 0
def cLow (j : Nat) : Nat := if j ≤ 1 then choose (2-j) (1-j) else 0

def coverBound (i j : Nat) : Nat :=
  let t := 2^(i+j)
  cHigh i * (cLow j * min t 16 + min t 8) + cLow j * min t 2 + 1 -
    (if i == 2 && j == 1 then 4 else 0)

theorem localCoverTable : (List.range 5).all (fun i => (List.range 3).all (fun j => coverBound i j ≤ 31)) = true := by decide

theorem exceptionalCover : (2 * 8 + 2 + 1 + (8 + 8 - 4) : Nat) = 31 := by decide

theorem sharedHighCover : (3*3*4*4*4 - 2*3*1*3*4 : Nat) = 504 := by decide

theorem bounds : (31*2^8+14 : Nat) < 8195 ∧ (504*2^4+14 : Nat) < 8195 ∧
    (5*2^10+14 : Nat) < 8195 ∧ (2^14+7-1)/2 = 8195 ∧ 2^13-1+3=8194 := by decide

-- Product-family arithmetic, independent of any graph matching theorem.
theorem productGap (k : Nat) (hk : k ≥ 1) :
    16391*k - 1 = 2*(8195*k-1)+(k+1) := by omega
#print axioms incidenceSizes
#print axioms pointDegrees
#print axioms pairOverlap
#print axioms localCoverTable
#print axioms exceptionalCover
#print axioms sharedHighCover
#print axioms bounds
#print axioms productGap
end PosetFano99
