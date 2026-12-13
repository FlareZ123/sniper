import Std

namespace FiniteExcess18

-- Arithmetic gates for the all-length reduction and forced search.
theorem firstIndexBound (k E t : Nat)
    (hcover : k + 1 <= E * t) (hmass : t + 1 <= E) :
    k + 1 <= E * (E - 1) := by
  have ht : t <= E - 1 := by omega
  exact Nat.le_trans hcover (Nat.mul_le_mul_left E ht)

theorem wrapLengthGate (L k F : Nat)
    (hk : k < L) (hf : F < L + k) : F <= 2 * L - 2 := by omega

theorem lateBranchTested (m L k F : Nat)
    (hm : F <= m + k) (hL : m < L) : F < L + k := by omega

theorem forcedCopies (old addedAtF addedAtFMinusK : Int)
    (_hneg : old < 0) (hnonneg : 0 <= addedAtFMinusK)
    (h : 0 <= old + addedAtF - 2 * addedAtFMinusK) :
    -old <= addedAtF := by omega

theorem doublingRequired (v prev : Nat)
    (h : v <= 1 + 2 * prev) : v / 2 <= prev := by omega

-- The exact identity D(z) P(z) = (1-z^p)V(z) is checked by
-- finite coefficient convolution.
def coeff (v : List Nat) (i : Nat) : Int :=
  ((v.filter (· == i)).length : Int)

def denominator (v : List Nat) (L i : Nat) : Int :=
  (if i == 0 then 1 else 0) - (if i == L then 1 else 0) +
    coeff v i - (if i == 0 then 0 else coeff v (i-1))

def mergeFuel : Nat → List Nat → List Nat → List Nat
  | 0, xs, ys => xs ++ ys
  | _+1, [], ys => ys
  | _+1, xs, [] => xs
  | n+1, x::xs, y::ys =>
      if x <= y then x :: mergeFuel n xs (y::ys)
      else y :: mergeFuel n (x::xs) ys

def mergePairs : List (List Nat) → List (List Nat)
  | [] => []
  | [xs] => [xs]
  | xs::ys::zs => mergeFuel (xs.length + ys.length) xs ys :: mergePairs zs

def mergeRounds : Nat → List (List Nat) → List Nat
  | 0, xs => xs.flatten
  | _+1, [] => []
  | _+1, [xs] => xs
  | n+1, xs => mergeRounds n (mergePairs xs)

def sortSmall (xs : List Nat) : List Nat :=
  mergeRounds xs.length (xs.map (fun x => [x]))

-- Equality of sorted multisets is coefficientwise polynomial equality:
-- P + VP + z^p V = z^L P + zVP + V.
def cert (L p : Nat) (v w : List Nat) : Bool :=
  let vw := v.flatMap (fun i => w.map (i + ·))
  v.all (· < L) && w.all (· < p) &&
  (sortSmall (w ++ vw ++ v.map (p + ·)) ==
    sortSmall (w.map (L + ·) ++ vw.map (1 + ·) ++ v))

-- All exact survivor profiles; the duplicate indices encode coefficient 2.
def cases : List (Nat × Nat × List Nat × List Nat) := [
  (9, 8, [2,4,6], [2, 5]),
  (8, 6, [2,3,4,5], [2, 3]),
  (16, 15, [3,6,9,12], [3, 7, 11]),
  (25, 24, [4,8,12,16,20], [4, 9, 14, 19]),
  (12, 9, [3,4,5,6,7,8], [3, 4, 5]),
  (15, 14, [2,4,6,8,10,12], [2, 5, 8, 11]),
  (18, 8, [2,4,6,11,13,15], [2, 5]),
  (18, 16, [3,6,8,9,11,14], [3, 7, 8, 12]),
  (18, 16, [4,5,8,9,12,13], [4, 5, 10, 11]),
  (36, 35, [5,10,15,20,25,30], [5, 11, 17, 23, 29]),
  (49, 48, [6,12,18,24,30,36,42], [6, 13, 20, 27, 34, 41]),
  (12, 10, [2,3,4,5,6,7,8,9], [2, 3, 6, 7]),
  (16, 6, [2,3,4,5,10,11,12,13], [2, 3]),
  (16, 12, [4,5,6,7,8,9,10,11], [4, 5, 6, 7]),
  (28, 27, [3,6,9,12,15,18,21,24], [3, 7, 11, 15, 19, 23]),
  (32, 15, [3,6,9,12,19,22,25,28], [3, 7, 11]),
  (32, 30, [4,8,12,15,16,19,23,27], [4, 9, 14, 15, 20, 25]),
  (32, 30, [6,7,12,13,18,19,24,25], [6, 7, 14, 15, 22, 23]),
  (64, 63, [7,14,21,28,35,42,49,56], [7, 15, 23, 31, 39, 47, 55]),
  (11, 40, [2,3,4,4,5,6,6,7,8], [2, 3, 4, 7, 11, 12, 12, 17, 19, 20, 22, 27, 27, 28, 32, 35, 36, 37]),
  (21, 20, [2,4,6,8,10,12,14,16,18], [2, 5, 8, 11, 14, 17]),
  (27, 8, [2,4,6,11,13,15,20,22,24], [2, 5]),
  (27, 24, [6,7,8,12,13,14,18,19,20], [6, 7, 8, 15, 16, 17]),
  (81, 80, [8,16,24,32,40,48,56,64,72], [8, 17, 26, 35, 44, 53, 62, 71]),
  (20, 18, [2,4,6,8,9,10,11,13,15,17], [2, 5, 8, 9, 12, 15]),
  (20, 18, [3,4,6,7,9,10,12,13,15,16], [3, 4, 8, 9, 13, 14]),
  (20, 15, [5,6,7,8,9,10,11,12,13,14], [5, 6, 7, 8, 9]),
  (45, 44, [4,8,12,16,20,24,28,32,36,40], [4, 9, 14, 19, 24, 29, 34, 39]),
  (50, 24, [4,8,12,16,20,29,33,37,41,45], [4, 9, 14, 19]),
  (50, 48, [5,10,15,20,24,25,29,34,39,44], [5, 11, 17, 23, 24, 30, 36, 42]),
  (50, 48, [8,9,16,17,24,25,32,33,40,41], [8, 9, 18, 19, 28, 29, 38, 39]),
  (100, 99, [9,18,27,36,45,54,63,72,81,90], [9, 19, 29, 39, 49, 59, 69, 79, 89]),
  (17, 112, [2,3,4,5,6,8,10,11,12,13,14], [2, 3, 6, 9, 10, 13, 17, 18, 22, 24, 25, 29, 31, 34, 38, 38, 41, 45, 45, 50, 52, 54, 57, 59, 61, 66, 66, 70, 73, 73, 77, 80, 82, 86, 87, 89, 93, 94, 98, 101, 102, 105, 108, 109]),
  (121, 120, [10,20,30,40,50,60,70,80,90,100,110], [10, 21, 32, 43, 54, 65, 76, 87, 98, 109]),
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactPeriodCertificates : cases.all (fun c => cert c.1 c.2.1 c.2.2.1 c.2.2.2) = true := by
  decide

-- A second check of the delayed profile's exact zero-based Brown gaps.
def gaps (v : List Nat) (L n : Nat) : List Int :=
  (List.range n).foldl (fun a i =>
    a ++ [coeff v i - (List.range i).foldl (fun s j =>
      s + denominator v L (j+1) * a[i-j-1]!) 0]) []

def witness := [2,3,4,5,5,6,7,7,8,9,10]

theorem witnessGaps : (gaps witness 13 28).all (0 <= ·) = true ∧
    (gaps witness 13 29)[28]! = -1 := by decide

#print axioms firstIndexBound
#print axioms wrapLengthGate
#print axioms lateBranchTested
#print axioms forcedCopies
#print axioms doublingRequired
#print axioms exactPeriodCertificates
#print axioms witnessGaps

end FiniteExcess18
