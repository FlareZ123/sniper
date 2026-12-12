import Std
namespace OuyangSaturation11

def allowedH (n q x h : Nat) : Bool :=
  h > 0 && h < n && h * ((q+h-1)/h + (x+h-1)/h - 1) ≤ n-1
example : (List.range 12).filter (allowedH 12 9 5) = [5,9,10,11] := by decide
example : (List.range 20).filter (allowedH 20 16 10) = [16,17,18,19] := by decide

def weightA (H U : List Nat) (i : Nat) : Nat :=
  if H.contains i then 0 else if U.contains i then 2 else 1
def weightT (H U : List Nat) (i : Nat) : Nat :=
  if H.contains i then 0 else if U.contains i then 1 else 2
def deficit (p : Nat) (H U : List Nat) (b : Nat) : Nat :=
  ((List.range p).map fun i => weightA H U i - weightT H U ((i+b)%p)).sum
def triples (p : Nat) : List (List Nat) := (List.range p).flatMap fun i =>
  (List.range p).flatMap fun j =>
    ((List.range p).filter fun k => i < j && j < k).map fun k => [i,j,k]
def threes := (triples 11).filter (fun U => U.all (fun i => 2 ≤ i))
example : threes.length = 84 := by decide
example : threes.all (fun U => (List.range 11).any (fun b => deficit 11 [0,1] U b > 3)) = true := by decide

theorem singleton_count_d3 (v w : Int) (hw : 0 ≤ w)
    (ht : 18-v+w = 15) (hd : 24+3*v ≤ 33) : v=3 ∧ w=0 := by omega
theorem singleton_count_d4 (v w : Int) (hw : 0 ≤ w)
    (ht : 32-v+w = 28) (hd : 60+4*v ≤ 76) : v=4 ∧ w=0 := by omega
theorem exact_pivot (s : Int) (hs : 8 ≤ s) (hupper : 12*s ≤ 96) : s=8 := by omega
theorem exact_pivot_d4 (s : Int) (hs : 11 ≤ s) (hupper : 20*s ≤ 220) : s=11 := by omega

#print axioms singleton_count_d3
#print axioms singleton_count_d4
#print axioms exact_pivot
#print axioms exact_pivot_d4
end OuyangSaturation11
