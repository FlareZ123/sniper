import Std

namespace ScalarRankTwo103

-- The two-dimensional projective-line count, as an integer identity.
theorem line_count_identity (p k : Nat) (hk : 2 <= k) (hkp : k < p) :
    (p - 1) * (p + 1 - k) = p * (p - k) + (k - 1) := by
  have h1 : p + 1 - k = (p - k) + 1 := by omega
  rw [h1, Nat.mul_add, Nat.mul_one]
  have h2 : (p - 1) * (p - k) + (p - k) = p * (p - k) := by
    calc
      _ = (p - 1) * (p - k) + 1 * (p - k) := by simp
      _ = ((p - 1) + 1) * (p - k) := (Nat.add_mul _ _ _).symm
      _ = p * (p - k) := by congr 1; omega
  omega

theorem line_count_detected (p k : Nat) (hk : 2 <= k) (hkp : k < p) :
    (p - 1) * (p + 1 - k) % p = k - 1 ∧
    (p - 1) * (p + 1 - k) % p ≠ p - 1 := by
  rw [line_count_identity p k hk hkp]
  have h : k - 1 < p := by omega
  have hh : (p * (p - k) + (k - 1)) % p = k - 1 := by
    rw [Nat.add_mod, Nat.mul_mod_right, Nat.zero_add, Nat.mod_mod, Nat.mod_eq_of_lt h]
  constructor
  · exact hh
  · rw [hh]
    omega

-- The two ternary projective-direction configurations used in the proof.
def nz3 : List Nat := [1,2]

def ternaryTripleCount : Nat :=
  (nz3.flatMap fun a => nz3.flatMap fun b => nz3.filter fun c =>
    (a+b+c) % 3 == 0).length

theorem ternary_triple_count : ternaryTripleCount = 2 := by decide

def ternaryFourDirectionsCount : Nat :=
  (nz3.flatMap fun a => nz3.flatMap fun b => nz3.flatMap fun c =>
    nz3.filter fun d => ((a+c+d)%3 == 0) && ((b+c+2*d)%3 == 0)).length

theorem ternary_four_directions_count : ternaryFourDirectionsCount = 0 := by decide

-- Literal 4-coordinate rank-two witness over F3.
def u : List (Nat × Nat) := [(0,0),(1,0),(2,0),(0,1)]
def v : List (Nat × Nat) := [(1,2),(1,0),(1,1),(0,1)]
def dot (x y : Nat × Nat) : Nat := (x.1*y.1+x.2*y.2)%3
def add (x y : Nat × Nat) : Nat × Nat := ((x.1+y.1)%3,(x.2+y.2)%3)
def smul (a : Nat) (x : Nat × Nat) : Nat × Nat := ((a*x.1)%3,(a*x.2)%3)
def tuples : List (List Nat) :=
  ([0,1,2].flatMap fun a => [0,1,2].flatMap fun b =>
    [0,1,2].flatMap fun c => [0,1,2].map fun d => [a,b,c,d])
def support (t : List Nat) : Nat :=
  (List.range 4).foldl (fun j i => j + if t[i]! == 0 then 0 else 2^i) 0
def admissible (t : List Nat) : Bool :=
  let w := (List.range 4).foldl (fun x i => add x (smul t[i]! v[i]!)) (0,0)
  [0,1,2].any fun a => (List.range 4).all fun i =>
    t[i]! == 0 || (a + dot u[i]! w) % 3 == 0
-- Every positive support has exactly one a when admissible, so this is its digit.
def digit (j : Nat) : Nat := (tuples.filter fun t => support t == j && admissible t).length

theorem ternary_witness_digits : (List.range 15 |>.drop 1 |>.map digit) = List.replicate 14 2 := by decide

theorem ternary_witness_final_digit : digit 15 = 0 := by decide

#print axioms line_count_identity
#print axioms line_count_detected
#print axioms ternary_triple_count
#print axioms ternary_four_directions_count
#print axioms ternary_witness_digits
#print axioms ternary_witness_final_digit

end ScalarRankTwo103
