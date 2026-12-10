import Std
set_option autoImplicit false
namespace Q1Core90

def a (q h : Rat) : Rat := (1-2*q)*(q-h/2)

def f (x h : Rat) : Rat := (1-x)*(x-h)

-- The zero-sum resistance quadratic form gives this affine identity.
theorem star_affine (t u h Q C c B E : Rat)
    (hC : C != 0) (hE : E*C=1)
    (he : f (t+u) h=E+a u h*(1-2*c*E)+B+(u-Q)*(u-Q)) :
    a u h*c+C*(Q-t)*u =
      (1+C*B+C*(t*t-(1+h)*t+h/2+Q*Q))/2 := by
  unfold f a at *
  grind

-- Exact difference after subtracting the equal-degree physical conductance.
theorem mixed_difference (u t h cu ct G extra : Rat)
    (hcu : (1-t-u)*cu=1) (hct : (1-2*t)*ct=1)
    (he : a u h*cu+G*u=a t h*(ct+extra)+G*t) :
    a t h*extra=(u-t)*(1+G-(u-h/2)*cu) := by
  unfold a at *
  grind

-- A higher-degree neighbor (smaller reciprocal) cannot supply a positive increment.
theorem higher_impossible (u t A bracket : Rat)
    (hut : u < t) (hA : 0 < A) (hb : 0 <= bracket)
    (he : A=(u-t)*bracket) : False := by
  have hn : 0 <= (t-u)*bracket := Rat.mul_nonneg (by grind) hb
  grind

-- Key rational bound: (D-2)k(k-2) > Dk-D-k when D>k>=3.
theorem denominator_margin (D k : Rat) (hk : 3 <= k) (hD : k < D) :
    D*k-D-k < (D-2)*k*(k-2) := by
  have h1 : 0 < k*k-3*k+1 := by
    have hh : 0 <= k*(k-3) := Rat.mul_nonneg (by grind) (by grind)
    grind
  have h2 : 0 < (D-k)*(k*k-3*k+1) := Rat.mul_pos (by grind) h1
  have h3 : 0 <= k*(k-2)*(k-3) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  grind

-- Exact comparison of r equal-neighbors with the largest possible r=k-1.
theorem r_maximum (k r B Z : Rat)
    (hr : r <= k-1) (hZ : 0 <= Z) (hb : B+(k-1)*Z < 1) :
    r*(1+(k-r-1)*Z-B) <= (k-1)*(1-B) := by
  have hh : 0 <= (k-1-r)*Z := Rat.mul_nonneg (by grind) hZ
  have hh' : 0 <= (k-r-1)*(1-B-r*Z) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Exact positive endpoint interpolation, without a numerical range check.
theorem positive_interpolation (D k R B endpoint : Rat)
    (hD : 2 < D) (hk : 1 <= k) (hk' : k <= D-1)
    (hR : 0 < R) (he : 0 < endpoint)
    (hend : endpoint=(D-1)*R-(D-2)*(1-B)) :
    (k-1)*(1-B)<k*R := by
  have h1 : 0 <= (D-1-k)*R := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 <= (k-1)*endpoint := Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 < (D-1-k)*R+(k-1)*endpoint := by
    by_cases h : k=1
    · have hp : 0 < (D-2)*R := Rat.mul_pos (by grind) hR
      grind
    · have hp : 0 < (k-1)*endpoint := Rat.mul_pos (by grind) he
      grind
  have hEq : (D-1-k)*R+(k-1)*endpoint=(D-2)*(k*R-(k-1)*(1-B)) := by
    rw [hend]
    grind
  by_cases hn : (k-1)*(1-B)<k*R
  · exact hn
  · have h4 : 0 <= (D-2)*((k-1)*(1-B)-k*R) :=
      Rat.mul_nonneg (by grind) (by grind)
    grind

-- Multiplying out the exact two endpoint identities (positive denominators in text).
theorem endpoint_identity (D s R B : Rat)
    (hR : R*(D*(s-1)-2)=(D-2)*(s-1))
    (hB : B*(D-2)*(D*(s-1)-2)=D*s-D-s) :
    ((D-1)*R-(D-2)*(1-B))*(D*(s-1)-2)=2*D+s-6 := by
  grind

-- With all core neighbors of degree D, the scalar equality is impossible.
theorem equal_core_impossible (D s k : Int)
    (hs : 3 <= s) (hD : s < D) (_hk : 1 <= k) (hk' : k < D)
    (he : (k+1)*(2*D-k)*(s-2)=D*(D*(s-1)-2)) : False := by
  have h1 : 0 <= (D-k)*(D-k-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : (k+1)*(2*D-k) <= D*(D+1) := by grind
  have h3 : 0 < D*(D-s) := Int.mul_pos (by omega) (by omega)
  have h4 : 0 <= (D*(D+1)-(k+1)*(2*D-k))*(s-2) :=
    Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms star_affine
#print axioms mixed_difference
#print axioms higher_impossible
#print axioms denominator_margin
#print axioms r_maximum
#print axioms positive_interpolation
#print axioms endpoint_identity
#print axioms equal_core_impossible
end Q1Core90
