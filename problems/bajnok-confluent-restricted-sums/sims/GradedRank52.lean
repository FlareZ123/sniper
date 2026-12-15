import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option warningAsError true

namespace GradedRank52

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | a::xs, k+1 => (choose xs k).map (a::·) ++ choose xs (k+1)

def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a::xs => (perms xs).flatMap fun w => (List.range (w.length+1)).map fun i => w.insertIdx i a

def inversions : List Nat → Nat
  | [] => 0
  | a::xs => (xs.countP (· < a)) + inversions xs

def signed (xs : List Nat) (n : Nat) : Int :=
  if inversions xs % 2 = 0 then Int.ofNat n else -(Int.ofNat n)

-- L^ell coefficient on the increasing wedge basis. The determinant of
-- exp(tJ) on the wedge gives the signed multinomial formula for ell! times
-- its coefficient of t^ell. Only nonnegative factorial arguments contribute.
def path (u v : List Nat) : Int :=
  if v.sum < u.sum then 0 else
    let ell := v.sum - u.sum
    ((perms u).map fun w =>
      if (List.zipWith (fun a b => decide (a ≤ b)) w v).all id then
        signed w (fact ell / ((List.zipWith (fun a b => fact (b-a)) w v).prod))
      else 0).sum

-- P_j v0 and Q_j v0, via the signed replacement of the largest index
-- m-1 by m-j, omitting repeated-index wedges. The grading determines the
-- exponent before and after the replacement uniquely.
def insertSorted (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::insertSorted a bs

def pq (m h j : Nat) (v : List Nat) : Int × Int :=
  let u := List.range h
  let d := h*(m-h)
  if v.sum ≠ u.sum + d + 1 - j then (0,0) else
  let zs := (choose (List.range (m-1)) (h-1)).filter fun z => !(z.contains (m-j))
  let P := (zs.map fun z =>
    let before := z ++ [m-1]
    let after := insertSorted (m-j) z
    let sg : Int := if (z.countP (m-j < ·)) % 2 = 0 then 1 else -1
    path u before * sg * path after v).sum
  (P,path u v)

def minor (a b : Int × Int) : Nat := (a.1*b.2-a.2*b.1).natAbs

def minorGCD : List (Int × Int) → Nat
  | [] => 0
  | a::xs => (xs.map (minor a)).foldl Nat.gcd (minorGCD xs)

def witnessGCD (m h j : Nat) (vs : List (List Nat)) : Nat := minorGCD (vs.map (pq m h j))

-- New six-element cases, enough for independence except q=11, j=5.
theorem m6j3 : witnessGCD 6 3 3 [[1,4,5],[2,3,5]] = 1134 := by decide
theorem m6j4 : witnessGCD 6 3 4 [[0,4,5],[1,3,5]] = 400 := by decide
theorem m6j5 : witnessGCD 6 3 5 [[0,3,5],[1,2,5],[1,3,4]] = 110 := by decide
theorem m6j6 : witnessGCD 6 3 6 [[0,2,5],[0,3,4]] = 168 := by decide

-- Independent recheck of all five rank exceptions from A11's all-size proof.
theorem m7j6 : witnessGCD 7 3 6 [[0,4,6],[1,3,6]] = 26754 := by decide
theorem m8h3j8 : witnessGCD 8 3 8 [[0,4,7],[0,5,6],[1,3,7]] = 3264 := by decide
theorem m9j8 : witnessGCD 9 3 8 [[0,6,8],[1,5,8],[1,6,7],[2,4,8],[3,5,6]] = 191862 := by decide
theorem m8h4j6 : witnessGCD 8 4 6 [[0,4,6,7],[1,3,6,7],[1,4,5,7]] = 565488 := by decide
theorem m8h4j8 : witnessGCD 8 4 8 [[0,2,6,7],[0,3,5,7],[0,4,5,6],[1,2,5,7]] = 14688 := by decide

theorem factorizations :
  1134 = 2*3^4*7 ∧ 400 = 2^4*5^2 ∧ 110 = 2*5*11 ∧ 168 = 2^3*3*7 ∧
  26754 = 2*3*7^3*13 ∧ 3264 = 2^6*3*17 ∧ 191862 = 2*3^3*11*17*19 ∧
  565488 = 2^4*3^3*7*11*17 ∧ 14688 = 2^5*3^3*17 := by decide

#print axioms m6j3
#print axioms m6j4
#print axioms m6j5
#print axioms m6j6
#print axioms m7j6
#print axioms m8h3j8
#print axioms m9j8
#print axioms m8h4j6
#print axioms m8h4j8
#print axioms factorizations

end GradedRank52
