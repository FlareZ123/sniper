import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Critical geometry: positive first F corrections are beyond all inner cuts.
theorem first_F_window (M s B c a b d B1 aL bR : Int)
    (hM : M=s+B+c) (hD : a+b=s+d) (hc : 0<c) (hd : 0<d)
    (ha : 0<a) (hb : 0<b) (hb1 : b<=bR) (hb2 : bR<B1)
    (hB : B1<=B) (hs : B<=s) (ha1 : a<=aL) (ha2 : aL<s) :
    s < M-s+a ∧ M-s+a < M ∧ s < M-B+b ∧ M-B+b < M := by omega

-- Pure inverse moments start only at the number of outer cuts.
theorem pure_inverse_window (M f d L B c s aL : Int)
    (hf : 0<f) (hd : 0<d) (hM : M=f*d) (hM' : M=s+B+c)
    (hB : 2*d<B) (hc : 0<c) (ha : aL<s) (hL : f<=L) :
    2*M < L*(M-aL) := by
  have p := Int.mul_nonneg (show 0<=L-f by omega) (show 0<=M-aL-2*d by omega)
  have q := Int.mul_nonneg (show 0<=L-f by omega) (show 0<=d by omega)
  have r := Int.mul_nonneg (show 0<=f-1 by omega) (show 0<=M-aL-2*d-1 by omega)
  grind

-- Two first nonaligned corrections can coincide only at this mass relation.
theorem equal_F_exponents (M s B a b d : Int)
    (hD : a+b=s+d) (h : M-s+a=M-B+b) : 2*b=B+d := by omega

-- The first off-lattice component in the equal case is half the lattice.
theorem half_residue (h r k : Int) (hh : 0<h) (hr : 0<r) (hrh : r<h)
    (he : 2*r=h*k) : k=1 ∧ 2*r=h := by
  have h0 : 0<k := by
    by_cases hk : 0<k
    · exact hk
    · have z := Int.mul_nonneg (show 0<=h by omega) (show 0<= -k by omega)
      grind
  have h1 : k<2 := by
    by_cases hk : k<2
    · exact hk
    · have z := Int.mul_nonneg (show 0<=h by omega) (show 0<= k-2 by omega)
      grind
  have hk : k=1 := by omega
  subst k
  simp at he
  exact ⟨rfl,he⟩

-- In the square lemma, a largest digit strictly below d has its linear
-- square-expansion exponent beyond every square exponent, still below 2d.
theorem square_last_digit (d g t : Nat) (hg : g<d) (ht : t<=g) :
    2*t < d+g ∧ d+g < 2*d := by omega

theorem square_cross_terms (d u v : Nat) (hu : d<=2*u) (huv : u<v) :
    2*d < d+u+v := by omega

-- For the short product case with first gap d/2, a digit at d+g on
-- either side would violate the total degree budget.
theorem short_pair_no_high_gap (d g u v N : Nat) (hg : 2*g=d)
    (hu : g<=u) (hv : g<=v) (hdeg : u+v<N) (hN : N<2*d) :
    u<d+g ∧ v<d+g := by omega

-- The first off-lattice exponent of the inverse square lies strictly
-- below the available B_Q precision.
theorem inverse_square_window (d t N B1 BQ : Nat)
    (hd : 0<d) (ht : 0<t) (htN : t<N) (hN : N+d=B1) (hB : B1<=BQ) :
    min (2*t) (d+t)<BQ ∧ min (2*t) (d+t)<=2*t ∧ min (2*t) (d+t)<=d+t := by omega

theorem long_inner_precision (s BQ B1 d : Nat) (h : BQ+2*B1<=s)
    (hB : 2*d<B1) : BQ+d<s ∧ BQ<s := by omega

-- Literal polynomial simplification of the first off-lattice coefficient.
theorem single_inner_identity (A B A2 B2 hA hB : Int)
    (ha : 2*hA=A*A+A2) (hb : 2*hB=B*B+B2) :
    A+B-2*(hA*B+A*hB)=(A+B)*(1-A*B)-(B*A2+A*B2) := by grind

theorem long_inner_identity (A B A2 B2 hA hB J P : Int)
    (ha : 2*hA=A*A+A2) (hb : 2*hB=B*B+B2) (hp : 1+P=2*A*B) :
    A*P+B*J-2*(hA*B+A*hB*J)=(A-B*J)*(A*B-1)-(B*A2+A*B2*J) := by grind

#print axioms first_F_window
#print axioms pure_inverse_window
#print axioms equal_F_exponents
#print axioms half_residue
#print axioms square_last_digit
#print axioms square_cross_terms
#print axioms short_pair_no_high_gap
#print axioms inverse_square_window
#print axioms long_inner_precision
#print axioms single_inner_identity
#print axioms long_inner_identity
