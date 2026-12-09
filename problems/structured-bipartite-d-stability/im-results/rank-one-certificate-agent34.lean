import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace DStabilityCertificate

abbrev Matrix := List (List Int)

-- Laplace expansion with fuel equal to the matrix order.
def detAux : Nat → Matrix → Int
  | 0, _ => 1
  | _ + 1, [] => 1
  | n + 1, row :: rows =>
    (List.range row.length).foldl
      (fun acc j => acc + (if j % 2 = 0 then 1 else -1) * row[j]! *
        detAux n (rows.map (fun r => r.eraseIdx j))) 0

def det (M : Matrix) : Int := detAux M.length M
def subset (n mask : Nat) : List Nat :=
  (List.range n).filter (fun i => mask.testBit i)
def principal (M : Matrix) (S : List Nat) : Matrix :=
  S.map (fun i => S.map (fun j => M[i]![j]!))
def principalMinors (M : Matrix) : List Int :=
  ((List.range (2 ^ M.length)).drop 1).map
    (fun mask => det (principal M (subset M.length mask)))
def coeff (M : Matrix) (k : Nat) : Int :=
  (List.range (2 ^ M.length)).foldl
    (fun acc mask => let S := subset M.length mask
      if S.length = k then acc + det (principal M S) else acc) 0
def hurwitz3 (M : Matrix) : Int :=
  let a := coeff M 1
  let b := coeff M 2
  let c := coeff M 3
  let d := coeff M 4
  a * b * c - c * c - a * a * d

-- Exactly 1000 times B for rho=1/2 and w=(499/500,1/200), v=(1,1/2).
def B : Matrix :=
  [[1000,500,-998,-998],
   [500,1000,-5,-5],
   [-1000,-1000,1000,500],
   [-500,-500,500,1000]]
def scaled : Matrix :=
  (B.zip [6000,1,300,15]).map (fun (r,d) => r.map (d * ·))

theorem all_principal_minors_positive :
    (principalMinors B).all (fun x => x > 0) = true := by decide
theorem unscaled_coefficients :
    [coeff B 1, coeff B 2, coeff B 3, coeff B 4] =
    [4000,3995500,1495500000,186375000000] := by decide
theorem unscaled_second_hurwitz_positive :
    coeff B 1 * coeff B 2 - coeff B 3 > 0 := by decide
theorem unscaled_third_hurwitz_positive : hurwitz3 B > 0 := by decide
theorem scaled_third_hurwitz_negative : hurwitz3 scaled < 0 := by decide

#print axioms all_principal_minors_positive
#print axioms unscaled_coefficients
#print axioms unscaled_second_hurwitz_positive
#print axioms unscaled_third_hurwitz_positive
#print axioms scaled_third_hurwitz_negative

end DStabilityCertificate
