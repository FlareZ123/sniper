import Std

namespace CenteredSchur60

-- Integer Horner composition P(w-1), ascending coefficients.
def shifted : List Int → List Int
  | [] => []
  | a :: as =>
    let q := shifted as
    let r := List.zipWith (· + ·) (q.map (fun x => -x) ++ [0]) (0 :: q)
    (r.headD 0 + a) :: r.tail

def scaled (p q : Int) (a : List Int) : List Int :=
  let n := a.length - 1
  a.zipIdx |>.map (fun (x,i) => x * p^i * q^(n-i))

def reduced (a : List Int) : List Int :=
  let l := a.getLastD 0
  let c := a.headD 0
  let b := List.zipWith (fun x y => l*x-c*y) a.tail a.reverse.tail
  let g := b.foldl (fun g x => Nat.gcd g x.natAbs) 0
  b.map (fun x => x / Int.ofNat g)

def schur : Nat → List Int → Bool
  | 0, a => a.length == 1 && a.headD 0 != 0
  | k+1, a => decide ((a.headD 0).natAbs < (a.getLastD 0).natAbs) && schur k (reduced a)

def check (p q : Int) (a : List Int) : Bool :=
  let b := scaled p q (shifted a)
  schur (b.length - 1) b

theorem shift_test : shifted [0,0,6,4,1] = [3,-4,0,0,1] := by decide

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Order 4: 4 distinct centered-polynomial certificates.
def order4 : List (List Int) := [
  [0, 0, 4, 4, 1],
  [0, 1, 5, 4, 1],
  [0, 2, 6, 4, 1],
  [0, 4, 6, 4, 1]
]
theorem order4_schur : (order4.all (check 170 100)) = true := by decide
#print axioms order4_schur

-- Order 5: 15 distinct centered-polynomial certificates.
def order5 : List (List Int) := [
  [0, 0, 3, 8, 5, 1],
  [0, 0, 2, 7, 5, 1],
  [0, 0, 6, 9, 5, 1],
  [0, 1, 4, 8, 5, 1],
  [0, 0, 4, 9, 5, 1],
  [0, 1, 5, 9, 5, 1],
  [0, 0, 7, 10, 5, 1],
  [0, 1, 8, 10, 5, 1],
  [0, 1, 7, 9, 5, 1],
  [0, 2, 7, 10, 5, 1],
  [0, 0, 9, 10, 5, 1],
  [0, 2, 9, 10, 5, 1],
  [0, 1, 10, 10, 5, 1],
  [0, 3, 10, 10, 5, 1],
  [0, 5, 10, 10, 5, 1]
]
theorem order5_schur : (order5.all (check 190 100)) = true := by decide
#print axioms order5_schur

-- Order 6: 41 distinct centered-polynomial certificates.
def order6 : List (List Int) := [
  [0, 0, 0, 8, 12, 6, 1],
  [0, 0, 1, 10, 13, 6, 1],
  [0, 0, 1, 6, 11, 6, 1],
  [0, 0, 2, 8, 12, 6, 1],
  [0, 0, 1, 13, 14, 6, 1],
  [0, 0, 4, 14, 14, 6, 1],
  [0, 0, 2, 11, 13, 6, 1],
  [0, 0, 3, 10, 13, 6, 1],
  [0, 0, 3, 12, 13, 6, 1],
  [0, 1, 5, 10, 12, 6, 1],
  [0, 0, 2, 12, 14, 6, 1],
  [0, 0, 3, 14, 15, 6, 1],
  [0, 0, 5, 15, 14, 6, 1],
  [0, 0, 2, 14, 14, 6, 1],
  [0, 1, 5, 11, 13, 6, 1],
  [0, 0, 3, 13, 14, 6, 1],
  [0, 1, 5, 14, 14, 6, 1],
  [0, 0, 5, 13, 14, 6, 1],
  [0, 0, 9, 18, 15, 6, 1],
  [0, 0, 3, 16, 15, 6, 1],
  [0, 0, 5, 16, 15, 6, 1],
  [0, 0, 8, 16, 14, 6, 1],
  [0, 0, 3, 15, 14, 6, 1],
  [0, 1, 5, 13, 13, 6, 1],
  [0, 1, 6, 13, 14, 6, 1],
  [0, 0, 6, 16, 14, 6, 1],
  [0, 0, 7, 18, 15, 6, 1],
  [0, 0, 5, 18, 15, 6, 1],
  [0, 0, 6, 17, 15, 6, 1],
  [0, 1, 7, 17, 15, 6, 1],
  [0, 0, 9, 16, 15, 6, 1],
  [0, 0, 8, 19, 15, 6, 1],
  [0, 1, 6, 15, 14, 6, 1],
  [0, 1, 5, 16, 14, 6, 1],
  [0, 1, 11, 19, 15, 6, 1],
  [0, 1, 8, 18, 15, 6, 1],
  [0, 0, 10, 19, 15, 6, 1],
  [0, 2, 9, 16, 15, 6, 1],
  [0, 1, 7, 16, 14, 6, 1],
  [0, 2, 9, 18, 15, 6, 1],
  [0, 1, 9, 16, 14, 6, 1]
]
theorem order6_schur : (order6.all (check 214 100)) = true := by decide
#print axioms order6_schur

-- Order 7: 25 distinct centered-polynomial certificates.
def order7 : List (List Int) := [
  [0, 0, 0, 7, 20, 18, 7, 1],
  [0, 0, 0, 6, 19, 18, 7, 1],
  [0, 0, 0, 8, 22, 19, 7, 1],
  [0, 0, 0, 4, 16, 17, 7, 1],
  [0, 0, 1, 7, 16, 17, 7, 1],
  [0, 0, 1, 7, 19, 18, 7, 1],
  [0, 0, 1, 6, 14, 16, 7, 1],
  [0, 0, 2, 9, 17, 17, 7, 1],
  [0, 0, 0, 12, 24, 19, 7, 1],
  [0, 0, 1, 10, 23, 19, 7, 1],
  [0, 0, 1, 8, 20, 18, 7, 1],
  [0, 0, 2, 11, 23, 19, 7, 1],
  [0, 0, 2, 9, 20, 18, 7, 1],
  [0, 0, 2, 10, 19, 18, 7, 1],
  [0, 0, 1, 8, 23, 19, 7, 1],
  [0, 0, 3, 12, 22, 18, 7, 1],
  [0, 1, 6, 15, 20, 17, 7, 1],
  [0, 0, 3, 12, 20, 18, 7, 1],
  [0, 0, 3, 13, 24, 19, 7, 1],
  [0, 0, 2, 10, 22, 19, 7, 1],
  [0, 1, 6, 15, 21, 18, 7, 1],
  [0, 1, 6, 15, 24, 19, 7, 1],
  [0, 0, 4, 15, 23, 19, 7, 1],
  [0, 1, 6, 15, 23, 18, 7, 1],
  [0, 1, 6, 16, 23, 19, 7, 1]
]
theorem order7_schur : (order7.all (check 262 100)) = true := by decide
#print axioms order7_schur

-- Order 8: 12 distinct centered-polynomial certificates.
def order8 : List (List Int) := [
  [0, 0, 0, 2, 13, 28, 23, 8, 1],
  [0, 0, 0, 4, 16, 29, 23, 8, 1],
  [0, 0, 1, 6, 17, 26, 22, 8, 1],
  [0, 0, 1, 7, 20, 29, 23, 8, 1],
  [0, 0, 1, 7, 19, 27, 22, 8, 1],
  [0, 0, 2, 11, 25, 31, 23, 8, 1],
  [0, 0, 2, 11, 25, 34, 24, 8, 1],
  [0, 0, 3, 15, 31, 37, 24, 8, 1],
  [0, 1, 7, 21, 35, 35, 23, 8, 1],
  [0, 0, 3, 15, 31, 35, 24, 8, 1],
  [0, 1, 7, 21, 35, 36, 24, 8, 1],
  [0, 1, 7, 21, 35, 39, 25, 8, 1]
]
theorem order8_schur : (order8.all (check 307 100)) = true := by decide
#print axioms order8_schur

-- Order 9: 7 distinct centered-polynomial certificates.
def order9 : List (List Int) := [
  [0, 0, 0, 4, 20, 41, 48, 30, 9, 1],
  [0, 0, 1, 7, 22, 40, 44, 29, 9, 1],
  [0, 0, 1, 8, 26, 45, 46, 29, 9, 1],
  [0, 0, 2, 13, 36, 55, 51, 30, 9, 1],
  [0, 1, 8, 28, 56, 70, 56, 30, 9, 1],
  [0, 0, 3, 18, 46, 65, 56, 31, 9, 1],
  [0, 1, 8, 28, 56, 70, 57, 31, 9, 1]
]
theorem order9_schur : (order9.all (check 350 100)) = true := by decide
#print axioms order9_schur

-- Order 10: 3 distinct centered-polynomial certificates.
def order10 : List (List Int) := [
  [0, 0, 1, 9, 34, 71, 90, 72, 37, 10, 1],
  [0, 0, 2, 15, 49, 91, 105, 78, 38, 10, 1],
  [0, 1, 9, 36, 84, 126, 126, 84, 38, 10, 1]
]
theorem order10_schur : (order10.all (check 391 100)) = true := by decide
#print axioms order10_schur

-- Order 11: 3 distinct centered-polynomial certificates.
def order11 : List (List Int) := [
  [0, 0, 1, 10, 43, 105, 161, 161, 106, 46, 11, 1],
  [0, 0, 2, 17, 64, 140, 196, 182, 113, 47, 11, 1],
  [0, 1, 10, 45, 120, 210, 252, 210, 120, 47, 11, 1]
]
theorem order11_schur : (order11.all (check 430 100)) = true := by decide
#print axioms order11_schur

-- Order 12: 2 distinct centered-polynomial certificates.
def order12 : List (List Int) := [
  [0, 0, 1, 11, 53, 148, 266, 322, 266, 149, 56, 12, 1],
  [0, 1, 11, 55, 165, 330, 462, 462, 330, 165, 57, 12, 1]
]
theorem order12_schur : (order12.all (check 469 100)) = true := by decide
#print axioms order12_schur

end CenteredSchur60
