import Std

set_option maxHeartbeats 1500000

-- A rank-independent cubic defect bound starts with this exact identity.
theorem profileCubicIdentity (D c H t a' b B M : Int)
    (hH : H+c = D*D*t) (hB : c*B = H+c+a'*b)
    (hF : c*M = (D-1)*(D-2)) :
    D*D*(B-M*t)=B*(3*D-2)+M*a'*b := by grind

-- The positive integer coefficient B-Mt forces D<10B/3.
theorem cubicDeletionBound (D B : Int)
    (hB : 0 < B) (h : D*D < 3*B*D+B*B) : 3*D < 10*B := by
  apply Classical.byContradiction
  intro hn
  have ha : 0 <= 3*D-10*B := by omega
  have h1 : 0 <= (3*D-10*B)*(3*D-10*B) := Int.mul_nonneg ha ha
  have h2 : 0 <= (3*D-10*B)*B := Int.mul_nonneg ha (by omega)
  have h3 : 0 < B*B := Int.mul_pos hB hB
  have he : 9*(D*D-3*B*D-B*B) = (3*D-10*B)*(3*D-10*B)+11*((3*D-10*B)*B)+B*B := by grind
  grind

-- The two odd-power factors cannot both be nontrivial while c,D are coprime.
-- Bezout coefficients for D,c are explicit assumptions.
theorem oddRootObstruction (D c L M B A X u v : Int)
    (hD : D % 2 = 1) (hL : 1 < L) (hpar : L % 2 = M % 2)
    (h1 : B*L*M=2*D) (h2 : (A-X)*L*L=2*c)
    (hBez : u*D+v*c=1) : False := by
  have he : L*(u*B*M+v*(A-X)*L)=2 := by grind
  have hh : L ∣ (2:Int) := ⟨u*B*M+v*(A-X)*L, by omega⟩
  have hle : L <= 2 := Int.le_of_dvd (by decide : (0:Int)<2) hh
  have hL2 : L = 2 := by omega
  have hM : M % 2 = 0 := by omega
  have hMv : M = 2*(M/2) := by omega
  have h4 : 4*(B*(M/2)) = 2*D := by grind
  omega

-- A square root in the localized quadratic order forces t=1.
theorem squareRootObstruction (A B X c t D : Int)
    (hc : 0<c) (ht : 1<=t) (hb : 1<=B)
    (hn : A*A-t*c*B*B=X*X)
    (hs : A*A+t*c*B*B=X*X+2*c)
    (hlin : 2*A*B=2*D) : t=1 ∧ B=1 ∧ A=D := by
  have hp : c*(t*B*B-1)=0 := by grind
  have hne : c ≠ 0 := by omega
  have hprod : t*B*B=1 := by
    have h0 := Int.mul_eq_zero.mp hp
    omega
  have hb2 : 1<=B*B := by
    have h0 : 0<=B*(B-1) := Int.mul_nonneg (by omega) (by omega)
    grind
  have htB : t <= t*B*B := by
    have h0 : 0 <= t*(B*B-1) := Int.mul_nonneg (by omega) (by omega)
    grind
  have ht1 : t=1 := by omega
  have hb1 : B=1 := by
    have heq : B*B=1 := by grind
    have hz : (B-1)*(B+1)=0 := by grind
    rcases Int.mul_eq_zero.mp hz with hleft | hright <;> omega
  grind

-- A fourth root would make the square-root linear numerator even.
theorem fourthRootObstruction (A B : Int) (h : 2*A*B=1) : False := by
  have hh : 2*(A*B)=1 := by grind
  omega

-- Positive odd D and odd square root of H differ by at least two.
theorem squareDefectGap (D X c : Int) (hX : 0<X) (hD : D>=X+2)
    (h : c=D*D-X*X) : c>=4*X+4 := by
  have hp : 0<=(D-X-2)*(D+X+2) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms profileCubicIdentity
#print axioms cubicDeletionBound
#print axioms oddRootObstruction
#print axioms squareRootObstruction
#print axioms fourthRootObstruction
#print axioms squareDefectGap
