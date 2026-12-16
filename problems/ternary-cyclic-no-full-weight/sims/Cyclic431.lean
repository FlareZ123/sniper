import Std

/-! Exact arithmetic certificate for Li--Yuan (arXiv:2607.02239v1),
    Conjectures 4.1 and 4.2, at prime length 431.
    No mathlib or native reflection is needed. The manuscript proves the
    general DFT/ideal correspondence and the eigenvector-to-period bridge. -/
namespace Cyclic431
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def n : Nat := 431
def f : Nat := 43
def r : Nat := 10
def reps : Array Nat := #[1,5,7,11,13,19,23,31,35,47]
def period : Array Nat := #[2,2,2,2,0,1,1,2,0,2]
-- The value 10 marks residue zero; all other labels are zero-based.
def labels : Array Nat := #[
  10,0,0,0,0,1,0,2,0,0,1,3,0,4,2,1,0,2,0,5,1,2,3,6,0,5,4,0,2,3,
  1,7,0,3,2,8,0,4,5,4,1,5,2,8,3,1,6,9,0,1,5,2,4,6,0,0,2,5,3,5,
  1,5,7,2,0,7,3,8,2,6,8,4,0,2,4,5,5,7,4,8,1,0,5,8,2,8,8,3,3,7,
  1,3,6,7,9,6,0,3,1,3,5,9,2,7,4,8,6,9,0,1,0,4,2,2,5,3,3,4,5,1,
  1,6,5,5,7,6,2,7,0,8,7,7,3,9,8,1,2,4,6,6,8,9,4,9,0,0,2,1,4,0,
  5,3,5,2,7,2,4,1,8,6,1,4,0,3,5,0,8,8,2,5,8,5,8,3,3,9,3,5,7,6,
  1,2,3,5,6,7,7,7,9,2,6,4,0,4,3,7,1,1,3,8,5,8,9,7,2,6,7,6,4,1,
  8,9,6,4,9,9,0,0,1,2,0,3,4,1,2,5,2,6,5,0,3,7,3,8,4,4,5,8,1,9,
  1,2,6,0,5,5,5,2,7,8,6,4,2,5,7,8,0,8,8,3,7,3,7,6,3,3,9,7,8,9,
  1,4,2,3,4,1,6,5,6,7,8,7,9,1,4,6,9,9,0,1,0,3,2,2,1,6,4,3,0,8,
  5,5,3,9,5,6,2,5,7,7,2,4,4,7,1,8,8,7,6,6,1,9,4,9,0,2,3,1,5,6,
  0,7,8,4,8,9,2,0,5,2,8,4,5,8,8,3,3,6,3,7,9,4,3,1,5,7,7,1,6,9,
  1,3,2,6,3,8,5,9,6,5,7,4,7,8,7,6,9,9,2,1,6,7,4,9,0,2,4,8,3,6,
  7,4,1,7,1,9,3,6,8,9,5,4,8,6,9,1,7,9,2,8,6,4,7,9,6,9,4,6,1,9,
  8,4,9,9,6,9,4,9,9,9,9
]
def label (x : Nat) : Nat := labels[x % n]!
def pow3 (j : Nat) : Nat := Nat.rec 1 (fun _ z => 3*z % n) j
def orbit (i : Nat) : List Nat := (List.range f).map (fun j => reps[i]! * pow3 j % n)
def e (k : Nat) : Nat := if k % n == 0 then f % 3 else period[label (n - k % n)]!
def reps0 : List Nat := 0 :: reps.toList
def conv (i k : Nat) : Nat := ((orbit i).map (fun j => e ((k+n-j)%n))).foldl (· + ·) 0 % 3

def primeCheck : Bool := (List.range (n-2)).all (fun k => n % (k+2) != 0)
def orderCheck : Bool := pow3 f == 1 && (List.range (f-1)).all (fun j => pow3 (j+1) != 1)
def partitionCheck : Bool := labels.size == n && reps.size == r && label 0 == r &&
  (List.range (n-1)).all (fun j => label (j+1) < r) &&
  (List.range r).all (fun i => (orbit i).all (fun j => j != 0 && label j == i)) &&
  (List.range r).all (fun i => (orbit i).eraseDups.length == f) && r*f == n-1

theorem prime_check : primeCheck = true := by decide
theorem order_check : orderCheck = true := by decide
theorem partition_check : partitionCheck = true := by decide

-- The coefficient of E_i e at representative k is p_i e_k.
-- Both sides are invariant under multiplication of k by 3 (analytic proof).
def eigenRowCheck (i : Nat) : Bool := reps0.all (fun k => conv i k == period[i]! * e k % 3)
theorem eigen_0 : eigenRowCheck 0 = true := by decide
theorem eigen_1 : eigenRowCheck 1 = true := by decide
theorem eigen_2 : eigenRowCheck 2 = true := by decide
theorem eigen_3 : eigenRowCheck 3 = true := by decide
theorem eigen_4 : eigenRowCheck 4 = true := by decide
theorem eigen_5 : eigenRowCheck 5 = true := by decide
theorem eigen_6 : eigenRowCheck 6 = true := by decide
theorem eigen_7 : eigenRowCheck 7 = true := by decide
theorem eigen_8 : eigenRowCheck 8 = true := by decide
theorem eigen_9 : eigenRowCheck 9 = true := by decide

def P (i j : Nat) : Nat := period[label (reps[i]! * reps[j]!)]!
def dft0 (s : Array Nat) : Nat := (1+f*s.toList.foldl (· + ·) 0)%3
def dft (s : Array Nat) (i : Nat) : Nat := (1+((List.range r).map (fun j => P i j * s[j]!)).foldl (· + ·) 0)%3
def mask (s : Array Nat) : Nat := ((List.range r).filter (fun i => dft s i != 0)).foldl (fun m i => m + 2^i) 0

def seedSigns : List (Array Nat) := [
  #[2,2,1,2,1,2,1,2,2,2],
  #[2,2,1,2,1,1,1,2,1,1],
  #[2,2,2,2,2,2,2,1,1,1],
  #[2,2,1,1,2,1,1,1,1,2],
  #[2,2,1,1,1,2,1,1,2,1],
  #[2,2,1,2,2,2,1,2,2,1],
  #[1,1,2,1,1,1,1,2,2,2]
]
def seedMasks : List Nat := seedSigns.map mask
def seedCheck : Bool := seedSigns.all (fun s => s.size == r && s.toList.all (fun a => a == 1 || a == 2) && dft0 s == 0)
theorem seed_check : seedCheck = true := by decide
theorem seed_masks : seedMasks = [55,59,71,86,109,124,186] := by decide

-- Dilation of frequency indices by reps[a] modulo n.
def dilate (a m : Nat) : Nat := ((List.range r).filter (fun j => m.testBit j)).foldl
  (fun t j => t + 2^(label (reps[a]! * reps[j]!))) 0

def smallMasks : List Nat := (seedMasks.flatMap (fun m => (List.range r).map (fun a => dilate a m))).eraseDups

def covered (m : Nat) : Bool := smallMasks.any (fun w => (m &&& w) == w)
def fullMasks : List Nat := (List.range (2^r)).filter covered

def exactMasks : List Nat := [55,482,782,651,188,620,345,453,817,722,59,227,908,587,692,110,361,468,789,914,71,298,278,169,408,609,90,645,928,596,86,424,282,673,581,109,331,662,234,796,555,115,913,436,964,124,457,666,738,812,527,307,849,181,454,186,229,905,595,740,334,809,348,535,434]
theorem small_masks_exact : smallMasks = exactMasks := by
  unfold smallMasks
  rw [seed_masks]
  decide
theorem small_mask_count : smallMasks.length = 65 := by rw [small_masks_exact]; decide
theorem full_mask_count : fullMasks.length = 501 := by
  unfold fullMasks covered
  rw [small_masks_exact]
  decide

def weight (m : Nat) : Nat := ((List.range r).filter (fun j => m.testBit j)).length

theorem four_coset_witness : weight 86 = 4 := by decide
theorem predicted_count : ((List.range 1024).filter (fun m => weight m <= 5)).length = 638 := by decide
theorem count_contradiction : 2^10 - 501 < 638 := by decide

#print axioms prime_check
#print axioms order_check
#print axioms partition_check
#print axioms eigen_0
#print axioms eigen_9
#print axioms seed_masks
#print axioms small_mask_count
#print axioms full_mask_count
#print axioms four_coset_witness
#print axioms predicted_count
#print axioms count_contradiction
end Cyclic431
