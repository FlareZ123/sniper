import Std

namespace TwoSiteRankSharp63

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

def witnessMinor : Int :=
  det4
    572 308 510 314
    291 457 243 434
    413 203 369 221
    287 447 240 419

theorem witnessMinor_value : witnessMinor = 6396 := by decide

theorem witnessMinor_nonzero : witnessMinor ≠ 0 := by
  rw [witnessMinor_value]
  decide

end TwoSiteRankSharp63
