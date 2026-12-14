import Std

set_option maxHeartbeats 1500000

-- Dirichlet with denominator at most three, using exact integer residues.
theorem threeDenominatorApprox (h r : Int) (hh : 0<h)
    (hr0 : 0<=r) (hr1 : r<h) :
    ∃ n k : Int, 1<=n ∧ n<=3 ∧ -h<=4*(n*r-k*h) ∧ 4*(n*r-k*h)<=h := by
  by_cases h1 : 4*r<=h
  · exact ⟨1,0,by omega,by omega,by omega,by omega⟩
  by_cases h2 : 4*r>=3*h
  · exact ⟨1,1,by omega,by omega,by omega,by omega⟩
  by_cases h3 : 8*r>=3*h
  · by_cases h4 : 8*r<=5*h
    · exact ⟨2,1,by omega,by omega,by omega,by omega⟩
    · exact ⟨3,2,by omega,by omega,by omega,by omega⟩
  · exact ⟨3,1,by omega,by omega,by omega,by omega⟩

-- The odd-root cancellation for v_2(H)=1 or 2 has no parity exception.
theorem evenDefectOddRoot (D c L M B A X k u v : Int)
    (hL : 1<L) (h1 : B*L*M=D) (h2 : (A-k*X)*L*L=c)
    (hBez : u*D+v*c=1) : False := by
  have he : L*(u*B*M+v*(A-k*X)*L)=1 := by grind
  have hd : L ∣ (1:Int) := ⟨u*B*M+v*(A-k*X)*L, by omega⟩
  have hle := Int.le_of_dvd (by decide : (0:Int)<1) hd
  omega

-- Square roots for the one-two-part case would require an odd number to be even.
theorem evenOneSquareRoot (A B X c t : Int)
    (hc : 0<c)
    (hn : A*A-t*c*B*B=X*X)
    (hs : A*A+t*c*B*B=X*X+c) : False := by
  have he : c*(2*t*B*B-1)=0 := by grind
  have hne : c ≠ 0 := by omega
  have hh : 2*t*B*B=1 := by
    have hz := Int.mul_eq_zero.mp he
    omega
  have hp : 2*(t*B*B)=1 := by grind
  omega

-- In the half-integer quadratic order, a fourth root would force AB=1.
theorem halfOrderFourthRoot (A B c Y : Int)
    (ha : 1<=A) (hb : 1<=B) (hc : 1<=c) (hy : 0<Y)
    (hl : 2*A*B=2) (hn : A*A-c*B*B=4*Y*Y) : False := by
  have hAB : A*B=1 := by grind
  have hA : A<=A*B := by
    have h0 : 0<=A*(B-1) := Int.mul_nonneg (by omega) (by omega)
    grind
  have hB : B<=A*B := by
    have h0 : 0<=B*(A-1) := Int.mul_nonneg (by omega) (by omega)
    grind
  have ha1 : A=1 := by omega
  have hb1 : B=1 := by omega
  have hy2 : 0<Y*Y := Int.mul_pos hy hy
  grind

-- Even square H and odd D differ by at least one, in the half-root case.
theorem evenSquareDefectGap (D X c : Int) (hX : 0<X) (hD : D>=X+1) (h : c=D*D-X*X) : c>=2*X+1 := by
  have hp : 0<=(D-X-1)*(D+X+1) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Cofactor conclusion after the fourth-power mismatch estimate.
-- Z stands for K^(12(R+1)-2); H=S*K.
theorem cofactorFromMismatch (H S K A N Z : Int)
    (hH : H=S*K) (hS : 0<S) (hK : 0<K)
    (hlo : H*H<A*A*A*A*N*N*N*N)
    (hhi : A*A*A*A*N*N*N*N<=A*A*A*A*S*K*K*Z) :
    H<A*A*A*A*K*Z := by
  apply Classical.byContradiction
  intro hn
  have he : H*H-A*A*A*A*S*K*K*Z = S*K*(H-A*A*A*A*K*Z) := by grind
  have hSK : 0<=S*K := Int.mul_nonneg (by omega) (by omega)
  have h0 : 0<=S*K*(H-A*A*A*A*K*Z) := Int.mul_nonneg hSK (by omega)
  grind

#print axioms threeDenominatorApprox
#print axioms evenDefectOddRoot
#print axioms evenOneSquareRoot
#print axioms halfOrderFourthRoot
#print axioms evenSquareDefectGap
#print axioms cofactorFromMismatch
