import Lean

namespace ZeroCrossTransfer1

def E : List Nat := [4,5,8,12]
def U : List Nat := [6,7,9,10,11,13,14,15]
def I : List Nat := [13,14,15]
def hit (w g : Nat) : Nat :=
  ((List.range 4).map (fun i => (w / 2^i % 2) * (g / 2^i % 2))).sum % 2
def gap (d : List Int) (w : Nat) : Int :=
  (U.map (fun g => (hit w g : Int) * (if I.contains g then -1 else 1))).sum +
  ((E.zip d).map (fun (g,t) => (hit w g : Int) * (1-2*t))).sum
def flip (d : List Int) (w : Nat) : List Int :=
  (E.zip d).map fun (g,t) => if hit w g == 1 then 1-t else t
def dFirst : List Int := [-1,1,0,0]
def dSecond : List Int := [0,0,0,0]
def ties (zeroType : Nat) (d : List Int) : List (Nat × Int × Nat × List Int) :=
  (List.range 16).filterMap fun w =>
    if gap d w == 0 then some (w,(flip d w).sum,1-hit w zeroType,flip d w)
    else none

theorem first_gaps :
  (List.range 16).map (gap dFirst) = [0,0,2,0,2,6,4,6,2,2,4,2,8,4,2,4] := by decide
theorem second_gaps :
  (List.range 16).map (gap dSecond) = [0,2,2,2,2,4,4,4,2,4,4,4,8,2,2,2] := by decide
theorem both_first_ties :
  ([8,12].map fun z => ties z dFirst) =
  [[(0,0,1,[-1,1,0,0]), (1,-1,1,[-1,0,0,0]), (3,-1,1,[-1,0,0,0])],
   [(0,0,1,[-1,1,0,0]), (1,-1,1,[-1,0,0,0]), (3,-1,1,[-1,0,0,0])]] := by decide
theorem both_second_ties :
  ([8,12].map fun z => ties z dSecond) =
  [[(0,0,1,[0,0,0,0])],[(0,0,1,[0,0,0,0])]] := by decide

def coeff (terms : List (Int × Nat)) (k : Nat) : Int :=
  ((terms.filter fun t => t.2 == k).map Prod.fst).sum

theorem common_H_polynomial_annihilator :
  ([0,1].map (coeff [(-1,1),(1,1)])) = [0,0] := by decide
theorem right_polynomial_x_sub_one :
  ([0,1].map (coeff [(-1,0),(1,1)])) = [-1,1] := by decide

#print axioms first_gaps
#print axioms second_gaps
#print axioms both_first_ties
#print axioms both_second_ties
#print axioms common_H_polynomial_annihilator
#print axioms right_polynomial_x_sub_one

end ZeroCrossTransfer1
