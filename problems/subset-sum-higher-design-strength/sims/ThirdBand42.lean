import Std

namespace ThirdBand42

-- Six times the three-layer scalar, for a single active residue present
-- in all three correction layers.  Multiplication by g is left outside.
theorem residueThree (p m b : Int) :
    6 * (3*p + 3*b) - 3*(m-1)*(p+2*b) + (m-1)*(m-2)*b =
    3*p*(7-m) + b*(m*m - 9*m + 26) := by grind

-- The first absent third-layer residue, a=r+1, in the interior band.
theorem residueInterior (p m : Int) :
    6*(3*p) - 3*(m-1)*p = 3*p*(7-m) := by grind

-- The difference between the two extreme active residues, all m >= 9.
theorem residueGap (p m : Int) (hp : p >= 7) (hm : m >= 9) :
    (p-2)*(m*m-9*m+26) > 6*(2*p+4) := by
  have h1 : (m-9)*m >= 0 := Int.mul_nonneg (by omega) (by omega)
  have h2 : (p-2)*((m-9)*m) >= 0 := Int.mul_nonneg (by omega) h1
  grind

-- Polynomial identity in the proper prime-power lift signal.
-- Here L B=(m-1-L) C and k+1=d(q L+u).
theorem liftSignal (L B C m q u : Int)
    (h : L*B=(m-1-L)*C) :
    L*(B*u-C*(q-u)) = C*(m*u-(q*L+u)) := by grind

-- After subtracting the raw part and dividing the Fourier identity by N.
-- We keep all rational denominators cleared.
theorem topSignal (L B C N q u s : Int)
    (h : L*B=(N-1-L)*C) :
    L*((B-s*(L+1))*u-(C+s*L)*(q-u)) =
    C*(N*u-(q*L+u))-s*L*(q*L+u) := by grind

-- Outside coset mass: simple polynomial margin after sqrt(k)<=k/12.
theorem cosetMargin (k : Int) (hk : k >= 144) :
    6*(k+1)*(4*k-41) > 10*k*k + 720*k + 480 := by
  have h : (k-144)*k >= 0 := Int.mul_nonneg (by omega) (by omega)
  grind

-- Three or four omitted rows; divisibility obstruction at the top lift L=1.
theorem threeLengths (k p : Int) :
    (k-p+1)+(k-2*p+1)+(k-3*p+1) = 3*(k+1)-6*p := by omega
theorem fourLengths (k p : Int) :
    (k-p+1)+(k-2*p+1)+(k-3*p+1)+(k-4*p+1) = 4*(k+1)-10*p := by omega

-- Exact integer scalar bound used in the exhaustive remainder.
-- If (x-2)*C >= 6*B, then 2 times the scalar numerator is at least
-- (x-1)*(x-2)*C (the nonnegative A term is retained).
theorem scalarBound (x A B C : Int) (hx : x >= 2) (ha : A >= 0)
    (h : (x-2)*C >= 6*B) :
    2*(6*A-3*(x-1)*B+(x-1)*(x-2)*C) >= (x-1)*(x-2)*C := by
  have hh : (x-1)*((x-2)*C-6*B) >= 0 := Int.mul_nonneg (by omega) (by omega)
  grind

end ThirdBand42

#print axioms ThirdBand42.residueThree
#print axioms ThirdBand42.residueInterior
#print axioms ThirdBand42.residueGap
#print axioms ThirdBand42.liftSignal
#print axioms ThirdBand42.topSignal
#print axioms ThirdBand42.cosetMargin
#print axioms ThirdBand42.threeLengths
#print axioms ThirdBand42.fourLengths
#print axioms ThirdBand42.scalarBound
