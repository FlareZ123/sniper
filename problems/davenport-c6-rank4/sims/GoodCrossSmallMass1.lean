import Lean

namespace HardGoodCross1

def E : List Nat := [4,5,8,12]
def U : List Nat := [6,7,9,10,11,13,14,15]
def Q : List Nat := [6,7]

def hit (w g : Nat) : Nat :=
  ((List.range 4).map (fun i => (w / 2^i % 2) * (g / 2^i % 2))).sum % 2

def gap (w : Nat) : Int :=
  ((U.map (hit w)).sum : Int) - 2 * ((Q.map (hit w)).sum : Int)

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

def sign (n : Nat) : Int := if n % 2 == 0 then 1 else -1

abbrev Row := Nat × Nat × Nat × Int
def cert : List Row := [
  (0,0,0,-2), (0,0,2,2), (0,1,0,-1),
  (0,1,4,1), (1,0,0,3), (1,0,2,-8),
  (1,0,4,5), (1,1,0,-2), (1,1,2,2)]

def col (w i j ell : Nat) (r : Row) : Int :=
  let (a,b,k,_) := r
  sign (hit w 4*a + hit w 5*b + hit w 8*k) *
      (binom a i * binom b j * binom k ell : Nat) +
  sign (hit w 12 + hit w 4*(1-a) + hit w 5*(1-b) + hit w 8*(5-k)) *
      (binom (1-a) i * binom (1-b) j * binom (5-k) ell : Nat)

def columns : List (Nat × Nat × Nat × Nat) :=
  (List.range 16).flatMap fun w =>
    (List.range 2).flatMap fun i =>
      (List.range 2).flatMap fun j =>
        (List.range 6).filterMap fun ell =>
          if gap w + (i+j+ell : Nat) <= 2 then some (w,i,j,ell) else none

def annihilates (c : Nat × Nat × Nat × Nat) : Bool :=
  let (w,i,j,ell) := c
  (cert.map fun r => r.2.2.2 * col w i j ell r).sum == 0

theorem exact_binary_gaps :
    (List.range 16).map gap = [0,3,2,3,1,2,3,2,6,1,0,1,1,2,3,2] := by decide

theorem exact_pool_rows :
    cert.all (fun r =>
      let (a,b,k,_) := r
      a <= 1 && b <= 1 && k <= 5 &&
      ((-(a : Int)+2*b+k == 0) || (-(a : Int)+2*b+k == 2) ||
       (-(a : Int)+2*b+k == 6) || (-(a : Int)+2*b+k == -1) ||
       (-(a : Int)+2*b+k == 1) || (-(a : Int)+2*b+k == 3))) = true := by decide

theorem thirty_seven_columns : columns.length = 37 := by decide

theorem exact_integer_annihilator : columns.all annihilates = true := by decide

theorem nonzero_endpoint :
    (cert.map fun r =>
      let (a,b,k,t) := r
      if a == 0 && b == 0 && k == 0 then t else 0).sum = -2 := by decide

#print axioms exact_binary_gaps
#print axioms exact_pool_rows
#print axioms thirty_seven_columns
#print axioms exact_integer_annihilator
#print axioms nonzero_endpoint

def certOther : List Row := [
  (0,0,0,-2), (0,0,1,3), (0,0,2,2), (0,0,3,-4),
  (0,0,5,1), (0,1,0,-1), (0,1,1,2), (0,1,3,-2), (0,1,4,1)]

abbrev Case := Nat × Nat × Nat × List Nat × List Row
def cases : List Case := [
  (12,4,8,[6,7],cert),
  (12,8,4,[6,7],certOther),
  (4,8,12,[6,10],certOther)]

def gapFor (qs : List Nat) (w : Nat) : Int :=
  ((U.map (hit w)).sum : Int) - 2 * ((qs.map (hit w)).sum : Int)

def colFor (pool neg mid w i j ell : Nat) (r : Row) : Int :=
  let (a,b,k,_) := r
  sign (hit w neg*a + hit w 5*b + hit w mid*k) *
      (binom a i * binom b j * binom k ell : Nat) +
  sign (hit w pool + hit w neg*(1-a) + hit w 5*(1-b) + hit w mid*(5-k)) *
      (binom (1-a) i * binom (1-b) j * binom (5-k) ell : Nat)

def validCase (c : Case) : Bool :=
  let (pool,neg,mid,qs,rs) := c
  (List.range 16).all (fun w => gapFor qs w >= 0) &&
  rs.all (fun r =>
    let (a,b,k,_) := r
    a <= 1 && b <= 1 && k <= 5 &&
    ([-1,0,1,2,3,5,6] : List Int).contains (-(a : Int)+2*b+k)) &&
  (rs.map (fun r =>
    let (a,b,k,t) := r
    if a == 0 && b == 0 && k == 0 then t else 0)).sum == -2 &&
  (List.range 16).all (fun w =>
    (List.range 2).all (fun i =>
      (List.range 2).all (fun j =>
        (List.range 6).all (fun ell =>
          gapFor qs w + (i+j+ell : Nat) > 2 ||
          (rs.map (fun r => r.2.2.2 * colFor pool neg mid w i j ell r)).sum == 0))))

theorem all_three_hard_configurations : cases.all validCase = true := by decide

#print axioms all_three_hard_configurations

end HardGoodCross1


namespace ZeroOutlierSmall1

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
def ties (d : List Int) : List (Nat × Int × Nat × List Int) :=
  (List.range 16).filterMap fun w =>
    if gap d w == 0 then some (w,(flip d w).sum,1-hit w 12,flip d w)
    else none

theorem first_gaps :
  (List.range 16).map (gap dFirst) = [0,0,2,0,2,6,4,6,2,2,4,2,8,4,2,4] := by decide
theorem second_gaps :
  (List.range 16).map (gap dSecond) = [0,2,2,2,2,4,4,4,2,4,4,4,8,2,2,2] := by decide
theorem first_ties : ties dFirst =
    [(0,0,1,[-1,1,0,0]), (1,-1,1,[-1,0,0,0]), (3,-1,1,[-1,0,0,0])] := by decide
theorem second_ties : ties dSecond = [(0,0,1,[0,0,0,0])] := by decide
theorem common_coefficient_annihilator : (-1 : Int)*2+2*1 = 0 := by decide
theorem nonzero_right_side : (-1 : Int)+2 = 1 := by decide

#print axioms first_gaps
#print axioms second_gaps
#print axioms first_ties
#print axioms second_ties
#print axioms common_coefficient_annihilator
#print axioms nonzero_right_side

end ZeroOutlierSmall1

namespace TaggedGoodCross1

def E : List Nat := [4,5,8,12]
def U : List Nat := [6,7,9,10,11,13,14,15]
def hit := HardGoodCross1.hit
def xor4 (a b : Nat) : Nat :=
  ((List.range 4).map fun i => ((a / 2^i % 2 + b / 2^i % 2) % 2) * 2^i).sum
def toggle (q : List Nat) (w : Nat) : List Nat :=
  U.filter fun g => if hit w g == 1 then !(q.contains g) else q.contains g
def flip (d : List Int) (w : Nat) : List Int :=
  (E.zip d).map fun (g,t) => if hit w g == 1 then 1-t else t
def gaps (q : List Nat) (start : Nat) (d : List Int) : List Int :=
  (List.range 16).map fun w =>
    ((toggle (toggle q start) w).length : Int) + (flip d w).sum - 3
def terms (q : List Nat) (start : Nat) (d : List Int) : List (Nat × List Int) :=
  (List.range 16).filterMap fun w =>
    let qs := toggle (toggle q start) w
    let ds := flip d w
    if qs.length == 3 && ds.sum == 0 then some (xor4 start w,ds) else none

theorem saturation_terms :
  terms [6,7,10] 0 [0,0,0,0] = [(0,[0,0,0,0]),(2,[0,0,0,0])] := by decide

theorem terminal_gaps :
  ((gaps [6,7,9] 0 [0,1,-1,0]) ++
   (gaps [6,7,9] 0 [1,0,-1,0]) ++
   (gaps [6,7,9] 5 [0,1,-1,0])).all (fun x => x >= 0) = true := by decide

theorem first_terminal :
  terms [6,7,9] 0 [0,1,-1,0] = [(0,[0,1,-1,0])] := by decide
theorem second_terminal :
  terms [6,7,9] 0 [1,0,-1,0] =
    [(0,[1,0,-1,0]),(5,[0,0,-1,1]),(7,[0,0,-1,1])] := by decide
theorem third_terminal :
  terms [6,7,9] 5 [0,1,-1,0] = [(5,[0,1,-1,0]),(7,[0,1,-1,0])] := by decide

#print axioms saturation_terms
#print axioms terminal_gaps
#print axioms first_terminal
#print axioms second_terminal
#print axioms third_terminal

end TaggedGoodCross1
