import Std.Tactic

namespace SchneiderTen124
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- The projective two-double-edge configuration has these two positive minors. -/
theorem minorsIdentity (a b d e c f : Rat) :
  (b*f-e*c)*(a*f-d*c) = a*b*f^2 + d*e*c^2 - c*f*(a*e+b*d) := by grind

/-- AM-GM in normalized variables, with a square root supplied as a variable. -/
theorem amgmCross (a b d e z : Rat) (ha : 0 < a) (hb : 0 < b)
    (hd : 0 < d) (he : 0 < e) (hz : 0 ≤ z) (hs : z^2 = a*b*d*e) :
    2*z ≤ a*e+b*d := by
  have h1 : 0 < a*e := Rat.mul_pos ha he
  have h2 : 0 < b*d := Rat.mul_pos hb hd
  have hsq : 0 ≤ (a*e-b*d)^2 := by
    -- Use direct signed square rather than any irrational square roots.
    by_cases h : 0 ≤ a*e-b*d
    · exact Rat.pow_nonneg h
    · have h' : 0 ≤ -(a*e-b*d) := by grind
      have hh := Rat.pow_nonneg (n := 2) h'
      grind
  by_cases hn : 2*z ≤ a*e+b*d
  · exact hn
  · have hp : 0 < 2*z-(a*e+b*d) := by grind
    have hq : 0 < 2*z+(a*e+b*d) := by grind
    have hh := Rat.mul_pos hp hq
    grind

/-- Triangle inequality case: opposite vertical coefficients. -/
theorem oppositeSigns (m n k x y w : Rat) (hm : 0 < m) (hn : 0 < n)
    (hw : 0 < w) (hk : m+n ≤ k) (hx : x < w) (hy : y < w)
    (ht : k*w ≤ m*x+n*y) : False := by
  have h1 := Rat.mul_pos hm (show 0 < w-x by grind)
  have h2 := Rat.mul_pos hn (show 0 < w-y by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ k-(m+n) by grind) (show 0 ≤ w by grind)
  grind

/-- Reverse triangle inequality case: equal signs with the dominant scaled coefficient. -/
theorem sameSigns (m n k x y w : Rat) (hm : 0 < m) (hn : 0 < n)
    (hw : 0 < w) (hk : k ≤ m-n) (hx : w < x) (hy : y < w)
    (ht : m*x-n*y ≤ k*w) : False := by
  have h1 := Rat.mul_pos hm (show 0 < x-w by grind)
  have h2 := Rat.mul_pos hn (show 0 < w-y by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ m-n-k by grind) (show 0 ≤ w by grind)
  grind

/-- Square comparison for the opposite-sign minor product. -/
theorem squareOpposite (m n k z : Rat) (_hm : 0 ≤ m) (_hn : 0 ≤ n)
    (hk : 0 ≤ k) (hz : 2*m*n ≤ z) (hs : k^2 = m^2+n^2+z) : m+n ≤ k := by
  by_cases h : m+n ≤ k
  · exact h
  · have h1 : 0 < m+n-k := by grind
    have h2 : 0 < m+n+k := by grind
    have h3 := Rat.mul_pos h1 h2
    grind

/-- Square comparison for the same-sign minor product. -/
theorem squareSame (m n k z : Rat) (hm : n ≤ m) (_hk : 0 ≤ k)
    (hz : 2*m*n ≤ z) (hs : k^2 = m^2+n^2-z) : k ≤ m-n := by
  by_cases h : k ≤ m-n
  · exact h
  · have h1 : 0 < k-(m-n) := by grind
    have h2 : 0 < k+(m-n) := by grind
    have h3 := Rat.mul_pos h1 h2
    grind

/-- Euler degree count for five antipodal ray pairs: at least two doubled edges. -/
theorem atLeastTwoDoubles (e missing double : Nat)
    (h : e = 12) (h2 : e+missing = 10+double) : 2 ≤ double := by omega

/-- With two interior vertices and a triangular boundary, total interior degree <=7. -/
theorem triangularDisk (e interiorEdges boundaryDiagonal d1 d2 : Nat)
    (he : e = 6) (hi : interiorEdges ≤ 1) (hd : d1+d2+boundaryDiagonal = e+interiorEdges)
    (h1 : 4 ≤ d1) (h2 : 4 ≤ d2) : False := by omega

/-- A quadrilateral disk with two interior vertices of degree >=4 has their common edge,
    no boundary diagonal, and both degrees exactly four. -/
theorem quadrilateralDisk (e interiorEdges boundaryDiagonal d1 d2 : Nat)
    (he : e = 7) (hi : interiorEdges ≤ 1) (hd : d1+d2+boundaryDiagonal = e+interiorEdges)
    (h1 : 4 ≤ d1) (h2 : 4 ≤ d2) :
    interiorEdges=1 ∧ boundaryDiagonal=0 ∧ d1=4 ∧ d2=4 := by omega

#print axioms minorsIdentity
#print axioms amgmCross
#print axioms oppositeSigns
#print axioms sameSigns
#print axioms squareOpposite
#print axioms squareSame
#print axioms atLeastTwoDoubles
#print axioms triangularDisk
#print axioms quadrilateralDisk
end SchneiderTen124
