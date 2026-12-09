import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ThreeHighMixed77

def crt (b x : Nat) : Nat := if x % 2 == b then x else x + 5

theorem cancel7 : (List.range 2).all (fun b => (List.range 5).all (fun x =>
  (((10-crt b x)%10 <= 7) == !(x == (if b == 1 then 1 else 2))))) = true := by decide

theorem cancel5 : (List.range 2).all (fun b => (List.range 5).all (fun x =>
  (((10-crt b x)%10 <= 5) ==
   !(x == (if b == 1 then 1 else 2) || x == (if b == 1 then 3 else 4))))) = true := by decide

theorem independent_binary_triples :
  ((List.range 12).flatMap (fun a => (List.range 12).flatMap (fun b =>
   (List.range 12).filter (fun c => a < b && b < c &&
      ((a+4) ^^^ (b+4) ^^^ (c+4)) != 0)))).length = 204 := by decide

theorem multiplicity_counts : 204*3*126=77112 ∧ 204*3*84=51408 := by decide

-- A high odd span of dimension <= 2 has total truncated degree <=8.
-- Adding two high labels in a good triple already exceeds that budget.
theorem two_plane_capacity (a b c : Nat) (h : 7 <= a+b+c) :
  ¬ (a+b+c+2 <= 2*4) := by omega

def digit (a j : Nat) : Nat := (a / 5^j) % 5

def ys : List Nat := [1,5,125,131,25,111,163,150,0,0,0,0]
def factors : List Nat := [125,131,111,163,150,131]
-- The good triple (4,6,7) adds e1 and e4 and one further y7.
-- High exponents (3,3,2,0), together with e1,e4, leave (0,1,2,3).
def coefficient : Nat :=
  (2 * (List.range 4096).foldl (fun s a =>
    let choices := (List.range 6).map (fun i => (a >>> (2*i)) &&& 3)
    if choices.count 0 == 0 && choices.count 1 == 1 &&
       choices.count 2 == 2 && choices.count 3 == 3 then
      s + (List.range 6).foldl (fun p i => p * digit factors[i]! choices[i]!) 1
    else s) 0) % 5

theorem rejected_cover : coefficient = 2 := by decide

def dualWords : List Nat := [0,2730,3276,1638,3855,1445,963,2409,4080,1370,828,2454,255,2645,3123,1689]
def weight (m : Nat) : Nat := (List.range 12).foldl (fun s j => s + ((m >>> j) &&& 1)) 0

theorem unique_class : (dualWords.all (fun d =>
  (weight (13 ^^^ d) >= 3) && ((weight (13 ^^^ d) != 3) || d == 0))) = true := by decide

#print axioms cancel7
#print axioms cancel5
#print axioms independent_binary_triples
#print axioms multiplicity_counts
#print axioms two_plane_capacity
#print axioms rejected_cover
#print axioms unique_class
end ThreeHighMixed77
