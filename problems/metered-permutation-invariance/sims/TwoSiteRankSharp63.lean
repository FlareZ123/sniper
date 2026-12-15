import Std

namespace TwoSiteRankSharp63

def siteCategory (y : Nat) : Nat :=
  if y < 3 then 0 else if y = 3 then 1 else if y = 4 then 2 else 3

def categoryCode (c : Nat) : Nat :=
  if c = 0 then 76 else if c = 1 then 131 else if c = 2 then 132 else 72

def weightedSites : Nat → List Nat → Nat
  | _, [] => 0
  | i, x :: xs => (i + 3) * (x + 2) + weightedSites (i + 1) xs

def weightedHigh : Nat → List Nat → Nat
  | _, [] => 0
  | i, x :: xs => (i + 5) * (x + 1) + weightedHigh (i + 1) xs

def weightedContextV : Nat → List Nat → Nat
  | _, [] => 0
  | i, c :: cs => (i + 1) * categoryCode c + weightedContextV (i + 1) cs

def weightedContextW : Nat → List Nat → Nat
  | _, [] => 0
  | i, c :: cs => (i + 2) * categoryCode c + weightedContextW (i + 1) cs

def vFactor (s V : List Nat) : Nat :=
  1 + (weightedSites 0 V + weightedContextV 0 s) % 13

def wFactor (s H : List Nat) : Nat :=
  1 + (weightedHigh 0 H + weightedContextW 0 s) % 17

def context (q : List Nat) : List Nat := q.map siteCategory

def localSites (q : List Nat) (c : Nat) : List Nat :=
  q.filter (fun y => siteCategory y == c)

def vacancies (q : List Nat) : List Nat :=
  (List.range 8).filter (fun y => !(q.contains y))

def gapAfter (y : Nat) : List Nat → Nat
  | [] => 8 - y
  | z :: zs => if z > y then z - y else gapAfter y zs

def gap (q : List Nat) (y : Nat) : Nat := gapAfter y (vacancies q)

def transfer (q : List Nat) : Nat :=
  let vs := vacancies q
  (vs.map fun y =>
    let successor := q.drop 1 ++ [y]
    gap q y * vFactor (context successor) (localSites successor 0) *
      wFactor (context successor) (localSites successor 3)).sum

def lowTuple : Nat → List Nat
  | 0 => [0, 1]
  | 1 => [0, 2]
  | 2 => [1, 0]
  | 3 => [1, 2]
  | 4 => [2, 0]
  | _ => [2, 1]

def highTuple : Nat → List Nat
  | 0 => [5, 6]
  | 1 => [5, 7]
  | 2 => [6, 5]
  | 3 => [6, 7]
  | 4 => [7, 5]
  | _ => [7, 6]

def det3 (a b c d e f g h i : Int) : Int :=
  a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)

def det4
    (a00 a01 a02 a03
     a10 a11 a12 a13
     a20 a21 a22 a23
     a30 a31 a32 a33 : Int) : Int :=
  a00 * det3 a11 a12 a13 a21 a22 a23 a31 a32 a33
  - a01 * det3 a10 a12 a13 a20 a22 a23 a30 a32 a33
  + a02 * det3 a10 a11 a13 a20 a21 a23 a30 a31 a33
  - a03 * det3 a10 a11 a12 a20 a21 a22 a30 a31 a32

def m00 : Int := transfer (lowTuple 0 ++ highTuple 0)
def m01 : Int := transfer (lowTuple 0 ++ highTuple 1)
def m02 : Int := transfer (lowTuple 0 ++ highTuple 2)
def m03 : Int := transfer (lowTuple 0 ++ highTuple 3)
def m10 : Int := transfer (lowTuple 1 ++ highTuple 0)
def m11 : Int := transfer (lowTuple 1 ++ highTuple 1)
def m12 : Int := transfer (lowTuple 1 ++ highTuple 2)
def m13 : Int := transfer (lowTuple 1 ++ highTuple 3)
def m20 : Int := transfer (lowTuple 2 ++ highTuple 0)
def m21 : Int := transfer (lowTuple 2 ++ highTuple 1)
def m22 : Int := transfer (lowTuple 2 ++ highTuple 2)
def m23 : Int := transfer (lowTuple 2 ++ highTuple 3)
def m30 : Int := transfer (lowTuple 3 ++ highTuple 0)
def m31 : Int := transfer (lowTuple 3 ++ highTuple 1)
def m32 : Int := transfer (lowTuple 3 ++ highTuple 2)
def m33 : Int := transfer (lowTuple 3 ++ highTuple 3)

def witnessMinor : Int :=
  det4 m00 m01 m02 m03 m10 m11 m12 m13 m20 m21 m22 m23 m30 m31 m32 m33

theorem m00_value : m00 = 572 := by decide
theorem m01_value : m01 = 308 := by decide
theorem m02_value : m02 = 510 := by decide
theorem m03_value : m03 = 314 := by decide
theorem m10_value : m10 = 291 := by decide
theorem m11_value : m11 = 457 := by decide
theorem m12_value : m12 = 243 := by decide
theorem m13_value : m13 = 434 := by decide
theorem m20_value : m20 = 413 := by decide
theorem m21_value : m21 = 203 := by decide
theorem m22_value : m22 = 369 := by decide
theorem m23_value : m23 = 221 := by decide
theorem m30_value : m30 = 287 := by decide
theorem m31_value : m31 = 447 := by decide
theorem m32_value : m32 = 240 := by decide
theorem m33_value : m33 = 419 := by decide

theorem witness_columns_independent (x0 x1 x2 x3 : Int)
    (h0 : m00*x0 + m01*x1 + m02*x2 + m03*x3 = 0)
    (h1 : m10*x0 + m11*x1 + m12*x2 + m13*x3 = 0)
    (h2 : m20*x0 + m21*x1 + m22*x2 + m23*x3 = 0)
    (h3 : m30*x0 + m31*x1 + m32*x2 + m33*x3 = 0) :
    x0 = 0 ∧ x1 = 0 ∧ x2 = 0 ∧ x3 = 0 := by
  rw [m00_value, m01_value, m02_value, m03_value,
      m10_value, m11_value, m12_value, m13_value,
      m20_value, m21_value, m22_value, m23_value,
      m30_value, m31_value, m32_value, m33_value] at h0 h1 h2 h3
  omega

theorem transfer_minor_value : witnessMinor = 6396 := by decide

theorem transfer_minor_nonzero : witnessMinor ≠ 0 := by
  rw [transfer_minor_value]
  decide

end TwoSiteRankSharp63
