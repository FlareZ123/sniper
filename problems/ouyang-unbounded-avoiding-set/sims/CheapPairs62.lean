import Std.Tactic

/- Scalar certificates for the weighted-pair cutoff and the improved
   finite-group matching bound. No native_decide or additional axioms.
   Graph, group, and counting steps are proved in the accompanying text. -/
namespace CheapPairs62
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- The component around the minimum-cost label contains four fifths of labels. -/
theorem cheapComponent (k t m x : Rat) (hk : 0 < k) (_ht : 0 <= t)
    (htk : t <= k) (hm : 0 <= m) (hm1 : m <= 1) (hx : 0 <= x)
    (hbudget : t*m + (k-t)*(5+x-m) <= k) : 4*k <= 5*t := by
  have h1 : 0 <= (k-t)*x := Rat.mul_nonneg (by grind) hx
  by_cases hh : k <= 2*t
  . have h2 : 0 <= (2*t-k)*m := Rat.mul_nonneg (by grind) hm
    grind
  . have h2 : 0 <= (k-2*t)*(1-m) := Rat.mul_nonneg (by grind) (by grind)
    grind

/-- The exact improved mean translation-defect comparison for either orientation. -/
theorem meanDefect (a b e : Int) (ha : 0 <= a) (hab : a <= b)
    (he : e <= a) :
    a*(b-e)*(2*a-e) >= a*(a-e)*(a+b-e) /\
    b*(a-e)*(2*a-e) >= a*(a-e)*(a+b-e) := by
  have h1 : 0 <= (b-a)*a*a := Int.mul_nonneg (Int.mul_nonneg (by omega) ha) ha
  have h2 : 0 <= (b-a)*(a-e)*(a-e) := Int.mul_nonneg
    (Int.mul_nonneg (by omega) (by omega)) (by omega)
  constructor <;> grind

/-- The intersection-of-fragments grid argument. Nonempty A cap B plus
    |A| <= |B exterior| forces a common exterior and equality in the
    boundary count whenever the exterior boundary also has size at least k. -/
theorem fragmentGrid (a11 a12 a13 a21 a22 a23 a32 a33 k : Int)
    (h11 : 0 < a11) (h33 : 0 <= a33)
    (hA : a21+a22+a23=k) (_hB : a12+a22+a32=k)
    (hI : k <= a12+a21+a22)
    (hsize : a11+a12+a13 <= a13+a23+a33) : 0 < a33 := by
  omega

theorem fragmentBoundary (a12 a21 a22 a23 a32 k : Int)
    (hA : a21+a22+a23=k) (_hB : a12+a22+a32=k)
    (hI : k <= a12+a21+a22) (hE : k <= a23+a32+a22) :
    a12+a21+a22=k := by omega

/-- From the atom block count j >= 2. -/
theorem atomConnectivity (d k m : Int) (_hm : 0 <= m)
    (h : 2*m <= k) (hd : d+1 <= m+k) : 2*(d+1) <= 3*k := by omega

/-- Scalar lift through a proper subgroup (constant C stays unchanged). -/
theorem subgroupCube (k t h n C : Nat) (ht : 4*k <= 5*t)
    (hh : 2*h <= n) (hi : t^3 <= C*h) : k^3 <= C*n := by
  have hp := Nat.pow_le_pow_left ht 3
  rw [Nat.mul_pow, Nat.mul_pow] at hp
  change 64*k^3 <= 125*t^3 at hp
  have hc := Nat.mul_le_mul_left 125 hi
  have hd := Nat.mul_le_mul_right (C*h) (show (125:Nat) <= 128 by decide)
  have he := Nat.mul_le_mul_left (64*C) hh
  have hf : 64*k^3 <= 64*(C*n) := calc
    64*k^3 <= 125*t^3 := hp
    _ <= 125*(C*h) := hc
    _ <= 128*(C*h) := hd
    _ = (64*C)*(2*h) := by grind
    _ <= (64*C)*n := he
    _ = 64*(C*n) := by rw [Nat.mul_assoc]
  omega

/-- Monotonicity of the continuous mean-distance upper bound, in a
    denominator-free form. -/
theorem monotoneNumerator (y z : Rat) (hy : 1 <= y) (hyz : y <= z) :
    0 <= (z-y)*(45*y*z-20) := by
  have h1 : 0 <= y := by grind
  have h2 : 1 <= z := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 h1
  have h4 : 1 <= y*z := by grind
  apply Rat.mul_nonneg (by grind)
  grind

private def p0 (v : Rat) : Rat :=
  2*v^7+212*v^6+9260*v^5+214160*v^4+2778600*v^3+19349552*v^2+58608152*v+20115840
private def p1 (v : Rat) : Rat :=
  4*v^7+433*v^6+19800*v^5+495560*v^4+7322880*v^3+63751644*v^2+301709408*v+595438580
private def p2 (v : Rat) : Rat :=
  4*v^6+420*v^5+18040*v^4+407320*v^3+5112640*v^2+33890504*v+92818560
private def p3 (v : Rat) : Rat :=
  20*v^4+1240*v^3+28820*v^2+297600*v+1152000

private theorem polynomialPositive (v : Rat) (hv : 0 <= v) :
    0 < p0 v /\ 0 < p1 v /\ 0 < p2 v /\ 0 < p3 v := by
  have h2 : 0 <= v^2 := Rat.pow_nonneg hv
  have h3 : 0 <= v^3 := Rat.pow_nonneg hv
  have h4 : 0 <= v^4 := Rat.pow_nonneg hv
  have h5 : 0 <= v^5 := Rat.pow_nonneg hv
  have h6 : 0 <= v^6 := Rat.pow_nonneg hv
  have h7 : 0 <= v^7 := Rat.pow_nonneg hv
  unfold p0 p1 p2 p3
  grind

/-- Exact large-k scalar contradiction after clearing all positive
    denominators. W = 5+(3+x) k(k-1), x in [0,1], k >= 16.
    Equivalent to k(k-x)/(2k-x) > k^3/(4L0)+25L0/k^3,
    where L0 = W/5. -/
theorem largePolynomial (k x : Rat) (hk : 16 <= k) (hx : 0 <= x) (hx1 : x <= 1) :
    let W := 5+(3+x)*k*(k-1)
    (2*k-x)*(5*k^6+20*W^2) < 4*k^4*W*(k-x) := by
  let v := k-16
  have hv : 0 <= v := by dsimp [v]; grind
  obtain hpos := polynomialPositive v hv
  have h0 := hpos.1
  have h1 := Rat.mul_nonneg (Rat.le_of_lt hpos.2.1) hx
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hpos.2.2.1) hx) (show 0 <= 1-x by grind)
  have h3 := Rat.mul_nonneg (Rat.le_of_lt hpos.2.2.2) (show 0 <= x^3 from Rat.pow_nonneg hx)
  dsimp only
  have he : 4*k^4*(5+(3+x)*k*(k-1))*(k-x) -
      (2*k-x)*(5*k^6+20*(5+(3+x)*k*(k-1))^2) =
      p0 v + p1 v*x + p2 v*x*(1-x) + p3 v*x^3 := by
    dsimp [v,p0,p1,p2,p3]
    grind
  grind

/-- Small k uses the full Sidon difference count N >= k^2-k+1. -/
theorem smallCube (k n : Int) (hk : 0 <= k) (hk14 : k <= 14)
    (hn : k*k-k+1 <= n) : k^3 <= 15*n := by
  have h : 0 <= (14-k)*(k*k-k+1) := Int.mul_nonneg (by omega) (by
    by_cases h : k=0
    . simp [h]
    . have h2 := Int.mul_nonneg (a:=k) (b:=k-1) hk (by omega)
      grind)
  grind

/-- Exceptional k=15 checks, exact integer cross-multiplications. -/
theorem exceptionalFifteen :
    327*59 < 224*87 /\ 298*29 < 224*42 := by decide

#print axioms cheapComponent
#print axioms meanDefect
#print axioms fragmentGrid
#print axioms fragmentBoundary
#print axioms atomConnectivity
#print axioms subgroupCube
#print axioms monotoneNumerator
#print axioms largePolynomial
#print axioms smallCube
#print axioms exceptionalFifteen
end CheapPairs62
