import Std

namespace Agent48.Fixed321

/-- The number of ordered pairs in the suffix forming a 123 with first value a. -/
def pairsAfter (a : Nat) : List Nat → Nat
  | [] => 0
  | b :: bs => (if a < b then bs.countP (fun c => b < c) else 0) + pairsAfter a bs

/-- Literal classical occurrences (strict inequalities, increasing positions). -/
def count123 : List Nat → Nat
  | [] => 0
  | a :: as => pairsAfter a as + count123 as

def prefPairs (p : List Nat) (s : List Nat) : Nat :=
  (p.map (fun a => pairsAfter a s)).sum

/-- Scan left to right, charging the middle entry of each triple exactly once. -/
def middleScan (p : List Nat) : List Nat → Nat
  | [] => 0
  | b :: bs => p.countP (fun a => a < b) * bs.countP (fun c => b < c) +
                middleScan (b :: p) bs

theorem prefPairs_cons_suffix (p : List Nat) (b : Nat) (bs : List Nat) :
    prefPairs p (b :: bs) =
      p.countP (fun a => a < b) * bs.countP (fun c => b < c) + prefPairs p bs := by
  induction p with
  | nil => simp [prefPairs]
  | cons a p ih =>
    simp only [prefPairs, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    simp only [pairsAfter, List.countP_cons, decide_eq_true_eq]
    by_cases h : a < b
    · simp [h, Nat.add_mul]; omega
    · simp [h]; omega

theorem middleScan_correct_general (p s : List Nat) :
    middleScan p s = prefPairs p s + count123 s := by
  induction s generalizing p with
  | nil =>
    induction p with
    | nil => simp [middleScan, count123, prefPairs, pairsAfter]
    | cons a p hp => simpa [middleScan, count123, prefPairs, pairsAfter] using hp
  | cons b bs ih =>
    rw [middleScan, ih, prefPairs_cons_suffix, count123]
    simp only [prefPairs, List.map_cons, List.sum_cons]
    omega

theorem middleScan_literal (s : List Nat) : middleScan [] s = count123 s := by
  simp [middleScan_correct_general, prefPairs]

theorem cap_cost (a b r : Nat) :
    (min a (r+1) * b ≤ r ↔ a*b ≤ r) := by
  by_cases h : a ≤ r+1
  · simp [Nat.min_eq_left h]
  · have hh : r+1 ≤ a := by omega
    rw [Nat.min_eq_right hh]
    by_cases hb : b = 0
    · simp [hb]
    · have h1 : 1 ≤ b := by omega
      have h2 := Nat.mul_le_mul_left (r+1) h1
      have h3 := Nat.mul_le_mul_right b hh
      simp only [Nat.mul_one] at h2
      omega

theorem cap_cost_exact (a b r : Nat) (h : a*b ≤ r) : min a (r+1) * b = a*b := by
  by_cases ha : a ≤ r+1
  · simp [Nat.min_eq_left ha]
  · by_cases hb : b = 0
    · simp [hb]
    · have h1 : 1 ≤ b := by omega
      have h2 := Nat.mul_le_mul_left a h1
      simp only [Nat.mul_one] at h2
      omega

-- Exact integer arithmetic certificate for the independently enumerated counts.
def counts8 : List Int := [0,0,0,0,0,0,24,260,2389,18096,120197,730182,4158993,22555348,117666162,594734142,2928042741,14099059425,66613246311,309610759498,1418664576445,6419748595126,28732550148622,127348286412346,559551599501744,2439581886004399]

-- Integral generalized binomial coefficients by exact factorial division.
def chooseFast (n k : Nat) : Nat :=
  ((List.range k).foldl (fun s i => s * (n-i)) 1) /
  ((List.range k).foldl (fun s i => s * (i+1)) 1)

def ibinomFast (a : Int) (b : Nat) : Int :=
  if a ≥ 0 then Int.ofNat (chooseFast a.toNat b)
  else (-1 : Int)^b * Int.ofNat (chooseFast ((-a).toNat+b-1) b)

def transformFast (counts : List Int) (k : Int) (m : Nat) : Int :=
  ((List.range (m+1)).map fun n => counts[n]! * ibinomFast (k-2*Int.ofNat n) (m-n)).sum

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem degree_obstruction_arithmetic : transformFast counts8 7 25 = -2 := by decide


def counts7 : List Int := [0, 0, 0, 0, 0, 4, 32, 320, 2544, 17357, 107194, 616449, 3357324, 17513013, 88211386, 431654797, 2061823804, 9649284793, 44378608890, 201071580333, 899293238364, 3976973488739, 17414618917290, 75596105867595, 325646307292636, 1393246785700607, 5924704945526210, 25057649958362459]
def laurent7 : List Int := [0, 0, 0, 0, 0, 0, -3, -119, 1079, -4095, 9096, -13284, 13397, -9341, 4035, -189, -1516, 1776, -1445, 979, -515, 131, 80, -108, 51, -7, -3, 1]

def transformPolynomial (counts : List Int) (k : Int) (m : Nat) : List Int :=
  (List.range (m+1)).map (transformFast counts k)

def shiftedPolynomial (counts : List Int) (k : Int) (m : Nat) : List Int :=
  let t := transformPolynomial counts k m
  (List.range (m+1)).map fun j =>
    ((List.range (m+1-j)).map fun d => t[j+d]! * Int.ofNat (chooseFast (j+d) j) * (-1 : Int)^d).sum

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem laurent7_arithmetic : shiftedPolynomial counts7 12 27 = laurent7 := by decide

def prodRange (a : Int) (m : Nat) : Int :=
  (List.range m).foldl (fun s i => s * (a + Int.ofNat i)) 1

def poleNumerator (n : Int) : Int :=
  ((List.range 22).map fun i =>
    let k := Int.ofNat i - 6
    laurent7[i+6]! * k * prodRange (2*n-6) i * prodRange (n+k+1) (21-i)).sum

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem pole_at_five_arithmetic : poleNumerator 5 = 194632160654131200000 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem pole_at_six_arithmetic : poleNumerator 6 = 9809460896968212480000 := by decide

#print axioms laurent7_arithmetic
#print axioms pole_at_five_arithmetic
#print axioms pole_at_six_arithmetic

#print axioms middleScan_literal
#print axioms cap_cost
#print axioms cap_cost_exact
#print axioms degree_obstruction_arithmetic
end Agent48.Fixed321
