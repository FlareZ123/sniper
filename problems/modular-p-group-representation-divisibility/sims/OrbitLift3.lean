import Std

namespace OrbitLift3

private theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hp := Int.mul_nonneg hn hn
    have he : (-x)*(-x) = x*x := by grind
    omega

/-- The arithmetic core of the two-generator orbit/lift estimate.
`n=k+m`; `u` is quotient radical dimension, and `L` is the lift exponent
per bottom dimension. No analytic optimization or finite enumeration is used. -/
theorem quadratic_shadow (n k m u L : Int)
    (hn : 0 ≤ n) (hk : 0 ≤ k) (hm : 0 ≤ m) (hs : n = k+m)
    (hr : 2*n ≤ 7*k) (hu : 0 ≤ u)
    (hg : 2*(m-u) ≤ L) (hd : 3*m-u ≤ 3*L)
    (ha : 3*m ≤ 4*L) :
    25*n*n ≤ (7*k-2*n)*(7*k-2*n) + 98*k*L + 49*u*u := by
  let D := (7*k-2*n)*(7*k-2*n)+98*k*L+49*u*u-25*n*n
  have hD : 0 ≤ D := by
    by_cases h1 : 14*k ≤ 9*n
    · have hA : 80*k*m + 18*m*m ≤ 100*k*L + 50*u*u := by
        by_cases hu1 : 5*u ≤ 3*m
        · have hp := Int.mul_nonneg hk (show 0 ≤ L-2*(m-u) by omega)
          have hq := Int.mul_nonneg (show 0 ≤ 3*m-5*u by omega)
             (show 0 ≤ 20*k-3*m-5*u by omega)
          have he : 100*k*L+50*u*u-80*k*m-18*m*m =
              100*(k*(L-2*(m-u)))+2*((3*m-5*u)*(20*k-3*m-5*u)) := by grind
          omega
        · have hp := Int.mul_nonneg hk (show 0 ≤ 3*L-3*m+u by omega)
          have hq := Int.mul_nonneg (show 0 ≤ 5*u-3*m by omega)
             (show 0 ≤ 15*u+9*m-10*k by omega)
          have he : 3*(100*k*L+50*u*u-80*k*m-18*m*m) =
              100*(k*(3*L-3*m+u))+2*((5*u-3*m)*(15*u+9*m-10*k)) := by grind
          omega
      have hp := Int.mul_nonneg hm (show 0 ≤ 7*k-2*n by omega)
      have he : 50*D = 49*(100*k*L+50*u*u-80*k*m-18*m*m)+84*(m*(7*k-2*n)) := by
        dsimp [D]
        subst n
        grind
      omega
    · by_cases h2 : 13*k ≤ 9*n
      · have hp := Int.mul_nonneg hk (show 0 ≤ 3*L-3*m+u by omega)
        have hsq := sq_nonneg (3*u-k)
        have he : 18*k*L+9*u*u-18*k*m+k*k = 6*(k*(3*L-3*m+u))+(3*u-k)*(3*u-k) := by grind
        have hA : 0 ≤ 18*k*L+9*u*u-18*k*m+k*k := by omega
        have hp' := Int.mul_nonneg (show 0 ≤ 14*k-9*n by omega) (show 0 ≤ 9*n-13*k by omega)
        have hq := Int.mul_nonneg hn (show 0 ≤ 6*n-5*k by omega)
        have he' : -182*(70*k*k-90*k*n+27*n*n) = 70*((14*k-9*n)*(9*n-13*k))+126*(n*(6*n-5*k)) := by grind
        have hB : 0 ≤ -(70*k*k-90*k*n+27*n*n) := by omega
        have he'' : 9*D = 49*(18*k*L+9*u*u-18*k*m+k*k)-7*(70*k*k-90*k*n+27*n*n) := by
          dsimp [D]
          subst n
          grind
        omega
      · have hA : 24*k*m+9*m*m ≤ 32*k*L+16*u*u := by
          by_cases hu1 : 3*m ≤ 4*u
          · have hp := Int.mul_nonneg hk (show 0 ≤ 4*L-3*m by omega)
            have hq := Int.mul_nonneg (show 0 ≤ 4*u-3*m by omega) (show 0 ≤ 4*u+3*m by omega)
            have he : 32*k*L+16*u*u-24*k*m-9*m*m = 8*(k*(4*L-3*m))+(4*u-3*m)*(4*u+3*m) := by grind
            omega
          · have hp := Int.mul_nonneg hk (show 0 ≤ 3*L-3*m+u by omega)
            have hq := Int.mul_nonneg (show 0 ≤ 3*m-4*u by omega) (show 0 ≤ 8*k-9*m-12*u by omega)
            have he : 3*(32*k*L+16*u*u-24*k*m-9*m*m) = 32*(k*(3*L-3*m+u))+(3*m-4*u)*(8*k-9*m-12*u) := by grind
            omega
        have hp := Int.mul_nonneg hm (show 0 ≤ 15*n-7*k by omega)
        have he : 16*D = 49*(32*k*L+16*u*u-24*k*m-9*m*m)+7*(m*(15*n-7*k)) := by
          dsimp [D]
          subst n
          grind
        omega
  dsimp [D] at hD
  omega

/-- Rounding r=ceil(2n/7), and replacing half-squares by the
actual triangular and binomial exponents, loses at most (84n+36)/98. -/
theorem rounded_exponent (n r k m u L E : Int)
    (hn : 0 ≤ n) (hk : 0 ≤ k) (hm : 0 ≤ m) (hs : n = k+m)
    (hr : r ≤ k) (hr0 : 0 ≤ r) (hr1 : 2*n ≤ 7*r)
    (hr2 : 7*r ≤ 2*n+6) (hu : 0 ≤ u) (hun : u ≤ n)
    (hg : 2*(m-u) ≤ L) (hd : 3*m-u ≤ 3*L) (ha : 3*m ≤ 4*L)
    (hE : (k-r)*(k-r+1)+2*k*L+u*(u-1) ≤ 2*E) :
    25*n*n ≤ 98*E+84*n+36 := by
  have hc := quadratic_shadow n k m u L hn hk hm hs (by omega) hu hg hd ha
  let a := k-r
  let b := 7*r-2*n
  have ha0 : 0 ≤ a := by dsimp [a]; omega
  have han : a ≤ n := by dsimp [a]; omega
  have hb0 : 0 ≤ b := by dsimp [b]; omega
  have hb6 : b ≤ 6 := by dsimp [b]; omega
  have hp := Int.mul_nonneg ha0 (show 0 ≤ 6-b by omega)
  have hq := Int.mul_nonneg hb0 (show 0 ≤ 6-b by omega)
  have he : (7*k-2*n)*(7*k-2*n)-49*(k-r)*(k-r+1) = 14*(a*b)+b*b-49*a := by
    dsimp [a,b]
    grind
  have hp' : a*b ≤ 6*a := by
    have he' : a*(6-b) = 6*a-a*b := by grind
    omega
  have hq' : b*b ≤ 6*b := by
    have he' : b*(6-b) = 6*b-b*b := by grind
    omega
  have hround : (7*k-2*n)*(7*k-2*n) ≤ 49*((k-r)*(k-r+1))+35*n+36 := by
    have he' : 49*(k-r)*(k-r+1) = 49*((k-r)*(k-r+1)) := by grind
    omega
  have hu' : 49*u*u = 49*(u*(u-1))+49*u := by grind
  have hkL : 98*k*L = 49*(2*k*L) := by grind
  omega

#print axioms quadratic_shadow
#print axioms rounded_exponent
end OrbitLift3
