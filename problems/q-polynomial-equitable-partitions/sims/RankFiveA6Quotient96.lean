import Std

namespace RankFiveA6Quotient96

def dot (x y : List Int) : Int := (List.zipWith (· * ·) x y).foldl (· + ·) 0

def orthStep (v q : List Int) : List Int :=
  let a := dot q q
  let b := dot q v
  List.zipWith (fun x y => a*x-b*y) v q

def prim (v : List Int) : List Int :=
  let g := v.foldl (fun g x => Nat.gcd g x.natAbs) 0
  if g = 0 then v else v.map (fun x => x / (Int.ofNat g))

def basis (p : List Int) : List (List Int) :=
  (List.range 6).foldl (fun qs d =>
    qs ++ [prim (qs.foldl orthStep (p.map (fun x => x^d)))]) []

def diag (p l : List Int) : Int × Int :=
  (List.zip l (basis p)).foldl (fun (n,d) (e,q) =>
    let a := dot q q
    let b := e*q.head!^2
    (n*a+b*d,d*a)) (0,1)

def nonintegral (p l : List Int) : Bool :=
  let (n,d) := diag p l
  d != 0 && n % d != 0

set_option maxRecDepth 10000
set_option maxHeartbeats 0
theorem case1 : nonintegral [-5, -2, 0, 1, 2, 4] [145, 50, -18, 17, 0, -8] = true := by decide
theorem case2 : nonintegral [-4, -2, -1, 0, 2, 5] [145, 50, -18, 17, 0, -8] = true := by decide
theorem case3 : nonintegral [-8, -5, -2, 1, 4, 10] [175, 12, 6, 22, 10, -9] = true := by decide
theorem case4 : nonintegral [-8, -5, -2, 1, 4, 10] [160, -19, -17, 5, 1, 16] = true := by decide
theorem case5 : nonintegral [-8, -5, -2, 1, 4, 10] [178, -22, -8, 8, 16, -14] = true := by decide
theorem case6 : nonintegral [-8, -5, -2, 1, 4, 10] [140, -39, 19, -15, 1, -4] = true := by decide
theorem case7 : nonintegral [-10, -4, -1, 2, 5, 8] [175, 12, 6, 22, 10, -9] = true := by decide
theorem case8 : nonintegral [-10, -4, -1, 2, 5, 8] [160, -19, -17, 5, 1, 16] = true := by decide
theorem case9 : nonintegral [-10, -4, -1, 2, 5, 8] [178, -22, -8, 8, 16, -14] = true := by decide
theorem case10 : nonintegral [-10, -4, -1, 2, 5, 8] [140, -39, 19, -15, 1, -4] = true := by decide
theorem case11 : nonintegral [-10, -7, -1, 2, 5, 11] [145, 2, 26, 17, -10, -8] = true := by decide
theorem case12 : nonintegral [-11, -5, -2, 1, 7, 10] [145, 2, 26, 17, -10, -8] = true := by decide
theorem case13 : nonintegral [-34, -19, -4, 11, 20, 26] [133, -32, 20, -19, -2, 10] = true := by decide
theorem case14 : nonintegral [-26, -20, -11, 4, 19, 34] [133, -32, 20, -19, -2, 10] = true := by decide
theorem case15 : nonintegral [-10, -4, 2, 3, 4, 5] [159, -37, -11, 23, 7, -3] = true := by decide
theorem case16 : nonintegral [-5, -4, -3, -2, 4, 10] [159, -37, -11, 23, 7, -3] = true := by decide
theorem case17 : nonintegral [-87, -31, -3, 15, 25, 81] [145, 50, -18, 17, 0, -8] = true := by decide
theorem case18 : nonintegral [-81, -25, -15, 3, 31, 87] [145, 50, -18, 17, 0, -8] = true := by decide

#print axioms case1
#print axioms case18
end RankFiveA6Quotient96
