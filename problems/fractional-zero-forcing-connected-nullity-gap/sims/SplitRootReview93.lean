import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SplitRootReview93

-- Half H: root 0, a0 p0 b0 c0 at 1..4, a1 p1 b1 c1 at 5..8.
abbrev V := Fin 9

def neighbors : V → List V
  | 0 => [1,4,5,8]
  | 1 => [0,2,3,5]
  | 2 => [1]
  | 3 => [1,4]
  | 4 => [0,3]
  | 5 => [0,1,6,7]
  | 6 => [5]
  | 7 => [5,8]
  | _ => [0,7]

def mem (m : Nat) (v : V) : Bool := m.testBit v.val

def safeAwayRoot (m : Nat) : Bool := (List.finRange 9).all (fun v =>
  v == 0 || mem m v || ((neighbors v).filter (mem m)).length != 1)

def rho (m : Nat) : Nat := ((neighbors 0).filter (mem m)).length

def weight : V → Nat
  | 2 | 6 => 5
  | 3 | 7 => 3
  | 4 | 8 => 2
  | _ => 0

def mass (m : Nat) : Nat := (((List.finRange 9).filter (mem m)).map weight).sum

-- Entire domain of half-membership masks, all 512 patterns, including the root.
theorem rootAbsent_nonempty  : ∀ m : Fin 512, safeAwayRoot m.val = true →
    mem m.val 0 = false → m.val ≠ 0 → 1 ≤ rho m.val := by decide

theorem rootAbsent_one  : ∀ m : Fin 512, safeAwayRoot m.val = true →
    mem m.val 0 = false → rho m.val = 1 → 10 ≤ mass m.val := by decide

theorem rootAbsent_two  : ∀ m : Fin 512, safeAwayRoot m.val = true →
    mem m.val 0 = false → 2 ≤ rho m.val → 12 ≤ mass m.val := by decide

theorem rootPresent  : ∀ m : Fin 512, safeAwayRoot m.val = true →
    mem m.val 0 = true → 6 ≤ mass m.val := by decide

-- Direct integer symmetric matrix for D' attaining nullity at least 3.
-- Left H: matrix with all edge entries one, b/c diagonal one; right H:
-- all edge entries one, a0/p0 diagonal minus one; other diagonals zero.
abbrev W := Fin 18

def left (v : W) : Bool := v.val < 9

def loc (v : W) : V := ⟨v.val % 9, Nat.mod_lt _ (by decide)⟩

def matrix (u v : W) : Int :=
  if u = v then
    if left u then (if loc u ∈ ([3,4,7,8] : List V) then 1 else 0)
    else (if loc u ∈ ([1,2] : List V) then -1 else 0)
  else if left u = left v then
    if loc v ∈ neighbors (loc u) then 1 else 0
  else if loc u = 0 ∧ loc v = 0 then 1 else 0

-- Left kernel basis k0=e_p0-e_b0+e_c0, k1=e_p1-e_b1+e_c1.
-- Right kernel basis x=e_a0+e_p0-e_p1-e_c0, y=e_root-e_b0-e_b1.
-- Left root t0=0, coupling equation says sum of left k-coeffs + right y-coeff=0.
def vec (i : Fin 3) (v : W) : Int :=
  if i = 0 then
    if v ∈ ([2,4,7] : List W) then 1 else if v ∈ ([3,6,8] : List W) then -1 else 0
  else if i = 1 then
    if v ∈ ([10,11] : List W) then 1 else if v ∈ ([15,13] : List W) then -1 else 0
  else
    if v ∈ ([9,3] : List W) then 1 else if v ∈ ([2,4,12,16] : List W) then -1 else 0

theorem symmetric : ∀ u v, matrix u v = matrix v u := by decide

theorem nullvecs : ∀ i u, ((List.finRange 18).map (fun v => matrix u v * vec i v)).sum = 0 := by decide

-- At coordinates 6, 10, 9 the three vectors form a nonsingular diagonal minor.
theorem independence_minor :
    vec 0 6 = -1 ∧ vec 1 6 = 0 ∧ vec 2 6 = 0 ∧
    vec 0 10 = 0 ∧ vec 1 10 = 1 ∧ vec 2 10 = 0 ∧
    vec 0 9 = 0 ∧ vec 1 9 = 0 ∧ vec 2 9 = 1 := by decide

#print axioms rootAbsent_nonempty
#print axioms rootAbsent_one
#print axioms rootAbsent_two
#print axioms rootPresent
#print axioms symmetric
#print axioms nullvecs
#print axioms independence_minor

end SplitRootReview93
