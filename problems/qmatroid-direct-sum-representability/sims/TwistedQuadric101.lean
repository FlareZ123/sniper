import Std

/-! Finite certificates for twisted quadric covers. All arithmetic is in the
literal polynomial quotient of F_p[T], encoded in base p. The analytic text
proves why these conditions imply disjoint cover images and representability.
No external field axiom or native_decide is used. -/
namespace TwistedQuadric101
set_option maxRecDepth 100000
set_option maxHeartbeats 0

structure Spec where
  p : Nat
  h : Nat
  low : List Nat
  deriving Repr

def size (s : Spec) : Nat := s.p ^ s.h

def digit (s : Spec) (a i : Nat) : Nat := a / s.p^i % s.p

def add (s : Spec) (a b : Nat) : Nat :=
  if s.h == 1 then (a+b)%s.p else
  (List.range s.h).foldl (fun z i => z + ((digit s a i + digit s b i)%s.p)*s.p^i) 0

def neg (s : Spec) (a : Nat) : Nat :=
  if s.h == 1 then (s.p-a%s.p)%s.p else
  (List.range s.h).foldl (fun z i => z + ((s.p-digit s a i)%s.p)*s.p^i) 0

def sub (s : Spec) (a b : Nat) : Nat := add s a (neg s b)

def scale (s : Spec) (a k : Nat) : Nat :=
  (List.range s.h).foldl (fun z i => z + ((digit s a i*k)%s.p)*s.p^i) 0

def mulX (s : Spec) (a : Nat) : Nat :=
  let t := digit s a (s.h-1)
  let correction := (List.range s.h).foldl
    (fun z i => z+((s.p - (t * s.low[i]?.getD 0)%s.p)%s.p)*s.p^i) 0
  add s ((a*s.p)%size s) correction

def mul (s : Spec) (a b : Nat) : Nat :=
  if s.h == 1 then a*b%s.p else
  (List.range s.h).reverse.foldl (fun z i => add s (mulX s z) (scale s a (digit s b i))) 0

def powLoop (s : Spec) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, y => y
  | k+1, a, n, y => if n == 0 then y else
      powLoop s k (mul s a a) (n/2) (if n%2==1 then mul s a y else y)

def fpow (s : Spec) (a n : Nat) : Nat := powLoop s 20 a n 1

def sq (s : Spec) (a : Nat) : Nat := mul s a a

def nonzeroSquare (s : Spec) (a : Nat) : Bool :=
  a != 0 && (List.range (size s)).any (fun b => sq s b == a)

def nonsquare (s : Spec) (a : Nat) : Bool := a != 0 && !nonzeroSquare s a

def primeTest (p : Nat) : Bool := p>1 && (List.range p).all (fun k => k<2 || p%k != 0)

-- Check that no monic polynomial of degree at most half divides the modulus.
def smallFieldTest (s : Spec) : Bool := primeTest s.p && s.h>=2 &&
  s.low.length==s.h && (List.range (s.h/2)).all (fun k =>
    let j := k+1
    (List.range (s.p^j)).all (fun code =>
      let t : Spec := ⟨s.p,j,(List.range j).map (fun i => digit s code i)⟩
      let x := if j==1 then (s.p - code)%s.p else s.p
      (List.range s.h).reverse.foldl (fun z i => add t (mul t z x) (s.low[i]?.getD 0)) 1 != 0))

def fieldTest (s : Spec) : Bool :=
  if s.h==1 then primeTest s.p else smallFieldTest s

def plusCheck (s : Spec) (x v : Nat) : Bool :=
  x != 0 && nonzeroSquare s (sub s 1 x) && nonsquare s v &&
  nonsquare s (add s x v) && nonsquare s (add s (sq s x) (mul s (4%s.p) v))

def minusCheck (s : Spec) (c a : Nat) : Bool :=
  let c2 := sq s c
  c != 0 && c != 1 && c != neg s 1 &&
  a != 0 && a != 1 && a != neg s 1 && a != c2 && a != neg s c2 && a != neg s c &&
  nonzeroSquare s (sub s (sq s (sub s c 1)) (mul s (4%s.p) a)) &&
  nonzeroSquare s (add s (sq s (add s c 1)) (mul s (4%s.p) a)) &&
  nonzeroSquare s (add s (sq s (sub s c2 1)) (mul s (4%s.p) (sq s (add s a c))))

def primeSpec (p : Nat) : Spec := ⟨p,1,[]⟩

def plusRows : List (Spec × Nat × Nat) := [
 (primeSpec 7,4,6), (primeSpec 11,7,6), (primeSpec 13,2,5),
 (primeSpec 17,2,5), (primeSpec 19,3,15), (primeSpec 23,6,5),
 (⟨5,2,[1,1]⟩,2,7)]

def minusRows : List (Spec × Nat × Nat) := [
 (primeSpec 13,5,5), (primeSpec 17,4,6), (primeSpec 19,2,13),
 (primeSpec 23,2,17), (⟨5,2,[1,1]⟩,2,2), (⟨3,3,[1,0,2]⟩,4,4),
 (primeSpec 29,2,6), (primeSpec 31,3,16), (primeSpec 37,2,16),
 (primeSpec 41,2,29), (primeSpec 43,2,23), (primeSpec 47,2,10),
 (⟨7,2,[1,0]⟩,2,10), (primeSpec 53,2,15), (primeSpec 59,2,11),
 (primeSpec 61,2,10), (primeSpec 67,2,2), (primeSpec 71,2,12),
 (primeSpec 73,2,7), (primeSpec 79,2,9), (⟨3,4,[1,0,1,1]⟩,3,14),
 (primeSpec 83,2,10), (primeSpec 89,2,3), (primeSpec 97,2,11),
 (primeSpec 101,2,24), (primeSpec 103,2,8), (primeSpec 107,2,13),
 (primeSpec 109,2,16), (primeSpec 113,2,22), (⟨11,2,[1,0]⟩,2,2),
 (⟨5,3,[1,0,1]⟩,2,9), (primeSpec 127,2,2), (primeSpec 131,2,6),
 (primeSpec 137,2,2)]

def checkPlusRows : Bool := plusRows.all (fun (s,x,v) => fieldTest s && plusCheck s x v)
def checkMinusRows : Bool := minusRows.all (fun (s,c,a) => fieldTest s && minusCheck s c a)

-- Exhaustive finite arithmetic for the bounded odd-field exceptions to the
-- character-sum thresholds; the table explicitly lists every prime power.
theorem plus_certificate : checkPlusRows = true := by decide
#print axioms plus_certificate

theorem minus_certificate : checkMinusRows = true := by decide
#print axioms minus_certificate

-- Independently enumerate odd prime powers below 139 to prove table coverage.
def ppBelow (lo hi : Nat) : List Nat :=
  ((List.range hi).filter (fun p => p%2==1 && primeTest p)).flatMap
    (fun p => ((List.range 8).map (fun h => p^(h+1))).filter (fun q => lo<=q && q<hi))

theorem plus_coverage : (ppBelow 7 27).all (fun q => q==9 || plusRows.any (fun t => size t.1==q)) = true := by decide
#print axioms plus_coverage

theorem minus_coverage : (ppBelow 13 139).all (fun q => minusRows.any (fun t => size t.1==q)) = true := by decide
#print axioms minus_coverage

-- Check the strict character-sum count inequalities with no rounding of roots.
theorem plus_cutoff (q : Nat) (hq : 27<=q) : 15<q ∧ 4*q<(q-15)*(q-15) := by
  constructor
  · omega
  · have h1 : 12 <= q-15 := by omega
    have h2 : (q-15)*12 <= (q-15)*(q-15) := Nat.mul_le_mul_left _ h1
    omega
#print axioms plus_cutoff

theorem minus_cutoff (q : Nat) (hq : 139<=q) : 67<q ∧ 36*q<(q-67)*(q-67) := by
  constructor
  · omega
  · have h1 : 72 <= q-67 := by omega
    have h2 : (q-67)*72 <= (q-67)*(q-67) := Nat.mul_le_mul_left _ h1
    omega
#print axioms minus_cutoff

-- The distinct cyclic list S exhausts the roots of T^n-1. For the
-- projective transformation, give every image explicitly and check by
-- multiplication, avoiding large exponent computations inside the kernel.
def twistCheck (s : Spec) (q d a c ab g : Nat) (xs ys : List Nat) : Bool :=
  q*q == size s && d>0 && (size s-1)%d == 0 && smallFieldTest s &&
  fpow s c q == c && fpow s a q == ab && add s (mul s a ab) c != 0 &&
  let n := (size s-1)/d
  xs.length == n && xs.head? == some 1 && decide xs.Nodup &&
  xs.all (fun x => x>0 && x<size s) &&
  (xs.zip (xs.drop 1 ++ [1])).all (fun (x,y) => mul s x g == y) &&
  ys.length == n+2 && ys.all (fun y => y>0 && y<size s && !xs.contains y) &&
  (List.zip (0::xs) ys).all (fun (x,y) =>
    let den := sub s (mul s c x) ab
    den != 0 && mul s den y == add s (mul s a x) 1) &&
  c != 0 && mul s c (ys.getLastD 0) == a

theorem extra5_8 : twistCheck ⟨5,2,[1, 1]⟩ 5 8 1 2 1 24
  [1, 24, 5]
  [4, 2, 21, 7, 3] = true := by decide
#print axioms extra5_8
theorem extra11_8 : twistCheck ⟨11,2,[1, 0]⟩ 11 8 14 8 113 56
  [1, 56, 119, 3, 47, 93, 9, 20, 26, 5, 38, 67, 4, 103, 80]
  [14, 41, 2, 48, 112, 82, 72, 17, 12, 68, 94, 24, 16, 91, 107, 64, 87] = true := by decide
#print axioms extra11_8
theorem extra17_12 : twistCheck ⟨17,2,[1, 1]⟩ 17 12 19 2 273 153
  [1, 153, 72, 15, 272, 162, 4, 34, 288, 9, 221, 36, 16, 136, 234, 2, 17, 144, 13, 255, 18, 8, 68, 270]
  [192, 256, 23, 108, 125, 52, 208, 82, 278, 231, 262, 184, 126, 284, 160, 6, 94, 233, 157, 181, 77, 248, 91, 28, 7, 154] = true := by decide
#print axioms extra17_12
theorem extra19_12 : twistCheck ⟨19,2,[1, 0]⟩ 19 12 19 3 342 284
  [1, 284, 204, 302, 267, 12, 311, 130, 185, 316, 11, 46, 287, 263, 49, 18, 96, 176, 78, 113, 7, 69, 250, 195, 64, 8, 334, 93, 117, 331]
  [342, 84, 39, 216, 44, 56, 268, 348, 256, 142, 355, 218, 98, 51, 233, 111, 87, 186, 143, 226, 175, 283, 170, 242, 221, 153, 219, 67, 211, 257, 66, 247] = true := by decide
#print axioms extra19_12
theorem extra19_15 : twistCheck ⟨19,2,[1, 0]⟩ 19 15 21 7 344 109
  [1, 109, 133, 60, 8, 55, 342, 100, 7, 307, 209, 40, 18, 271, 228, 320, 11, 325, 19, 280, 12, 73, 152, 340]
  [296, 62, 75, 164, 98, 256, 88, 156, 146, 163, 193, 312, 30, 166, 125, 246, 39, 51, 350, 207, 184, 199, 48, 222, 27, 212] = true := by decide
#print axioms extra19_15
theorem extra23_16 : twistCheck ⟨23,2,[1, 0]⟩ 23 16 23 10 506 314
  [1, 314, 516, 2, 76, 503, 4, 152, 454, 8, 281, 356, 16, 33, 183, 9, 66, 343, 18, 109, 134, 13, 195, 245, 3, 390, 467, 6, 228, 405, 12, 433, 258]
  [506, 37, 72, 341, 476, 21, 359, 312, 283, 336, 443, 519, 364, 88, 271, 484, 236, 153, 492, 381, 15, 293, 223, 432, 82, 129, 174, 408, 412, 398, 193, 297, 159, 185, 161] = true := by decide
#print axioms extra23_16
theorem extra25_16 : twistCheck ⟨5,4,[1, 0, 1, 1]⟩ 25 16 1 204 1 462
  [1, 462, 371, 92, 480, 25, 560, 118, 102, 364, 604, 57, 601, 201, 443, 230, 503, 155, 373, 236, 322, 59, 20, 43, 472, 315, 553, 500, 304, 185, 140, 382, 109, 490, 124, 421, 138, 251, 614]
  [4, 200, 363, 314, 351, 365, 558, 557, 502, 223, 508, 407, 191, 547, 477, 354, 81, 96, 498, 298, 603, 580, 8, 411, 391, 347, 144, 279, 305, 195, 538, 149, 440, 197, 222, 611, 208, 327, 583, 325, 278] = true := by decide
#print axioms extra25_16

-- Each supplied root y certifies the nonzero-square condition by
-- ss'*(1-y^2)=v, which avoids inversion and exponentiation.
def stripCheck (s : Spec) (t v : Nat) (ys : List Nat) : Bool :=
  smallFieldTest s && s.p==3 && t>=3 && t<size s && v != 0 && v<size s &&
  ys.length==6 && ys.all (fun y => y>0 && y<size s) &&
  let cs := (List.range 3).flatMap (fun i => ((List.range 3).drop i).map (fun j =>
    mul s (add s t i) (add s t j)))
  (cs.zip ys).all (fun (c,y) => c != 0 && mul s c (sub s 1 (sq s y)) == v)

theorem strip243 : stripCheck ⟨3,5,[1,0,0,0,2]⟩ 3 54 [209,201,177,168,215,233] = true := by decide
#print axioms strip243
theorem strip2187 : stripCheck ⟨3,7,[1,0,0,0,0,1,2]⟩ 3 52 [676,2176,2162,1905,1478,216] = true := by decide
#print axioms strip2187

theorem strip_cutoff (q : Nat) (hq : 19683<=q) : 256<q ∧ 129*129*q<(q-256)*(q-256) := by
  constructor
  · omega
  · have h1 : 19427 <= q-256 := by omega
    have h2 : (q-256)*19427 <= (q-256)*(q-256) := Nat.mul_le_mul_left _ h1
    omega
#print axioms strip_cutoff

end TwistedQuadric101
