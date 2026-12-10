import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Equal earliest F exponents. The order k is large enough that no
-- denominator below 2k can hit it through a nontrivial multiple.
theorem equal_pole_geometry (M s B c a b d r t ai bj : Int)
    (hM : M=s+B+c) (hD : a+b=s+d) (hbal : 2*b=B+d)
    (hr : r=M-s+a) (hc : 0<c) (hd : 0<d) (hbd : d<b)
    (hs : B<=s) (ht : 0<=t) (hat : a+t<s)
    (hai : a<=ai) (hai' : ai<s) (hbj : b<=bj) (hbj' : bj<B) :
    let k := r+t
    r=M-B+b ∧ r=s+c+b ∧ a>=b ∧
    s<k ∧ 0<k ∧ k<M ∧ 2*k<2*M ∧ 2*M<3*k ∧
    M+ai<2*k ∧ M+bj<2*k ∧
    M-ai<k ∧ M-bj<k ∧ ai+bj<k+k := by omega

-- If the left or right F factor hits this order, its central denominator
-- is strictly smaller than the order; thus no extra coincident pole.
theorem central_left_window (M s B c a t bj r : Int)
    (hM : M=s+B+c) (hr : r=M-s+a) (hc : 0<c) (hb : bj<B) :
    a+t+bj<r+t := by omega

theorem central_right_window (M s B c b t ai r : Int)
    (hM : M=s+B+c) (hr : r=M-B+b) (hc : 0<c) (ha : ai<s) :
    ai+b+t<r+t := by omega

-- A nonzero nonnegative exponent less than twice the order is a
-- multiple exactly when it is the order itself.
theorem multiple_once (k e z : Int) (hk : 0<k) (he : 0<e)
    (he' : e<2*k) (h : e=k*z) : z=1 ∧ e=k := by
  have p : 0<z := by
    by_cases hn : 0<z
    · exact hn
    · have zz : 0<=-z := by omega
      have hprod := Int.mul_nonneg (show 0<=k by omega) zz
      grind
  have q : z<2 := by
    by_cases hn : z<2
    · exact hn
    · have zz : 0<=z-2 := by omega
      have hprod := Int.mul_nonneg (show 0<=k by omega) zz
      grind
  have hz : z=1 := by omega
  subst z
  simp_all

-- If a first unaligned gap t is expressed as two smaller aligned gaps,
-- the alignment is impossible. The other cases are the two endpoints.
theorem first_unaligned_sum (H t v delta : Nat) (hv : v<=t) (hD : delta<=t)
    (h : v+delta=t) (ht : ¬ H∣t)
    (hv' : v<t → H∣v) (hD' : delta<t → H∣delta)
    (hD'' : H∣delta) : v=t ∧ delta=0 := by
  by_cases hvlt : v<t
  · have hdiv : H∣v+delta := Nat.dvd_add (hv' hvlt) hD''
    rw [h] at hdiv
    exact False.elim (ht hdiv)
  · omega

-- If k/g = ord and d/g = q, then k>d implies q<ord.
theorem quotient_order_bound (k d g ord q P : Nat)
    (hg : 0<g) (hk : k=g*ord) (hd : d=g*q) (h : d<k)
    (ho : ord<P) : q<P := by
  by_cases hn : q<P
  · exact hn
  · have hq : ord<=q := by omega
    have hmul := Nat.mul_le_mul_left g hq
    omega

-- Given a common first off-lattice digit in A and B, the first-order
-- discrepancy in B/A cancels. This identity is in a polynomial ring;
-- the analytic proof applies its integral unit factors modulo x^(t+1).
theorem common_digit_ratio (A0 B0 z A B : Int)
    (hA : A=A0+z) (hB : B=B0+z) : B*A0-A*B0=z*(A0-B0) := by grind

-- The high-order product F can be omitted from the projected relation.
theorem projected_identity (A B A2 B2 F J : Int) :
    (A-B*J)*F-B*A2-A*B2*J = (A*F-B*A2)-(B*F+A*B2)*J := by grind

#print axioms equal_pole_geometry
#print axioms central_left_window
#print axioms central_right_window
#print axioms multiple_once
#print axioms first_unaligned_sum
#print axioms quotient_order_bound
#print axioms common_digit_ratio
#print axioms projected_identity
