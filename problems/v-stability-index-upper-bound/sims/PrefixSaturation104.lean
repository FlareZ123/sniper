import Std
namespace PrefixSaturation104

-- Cyclic interval boundary: exact size of the interval minus its translate.
-- The geometric counting bridge is in the manuscript.
theorem interval_boundary (g l x : Int)
    (hg : 0 < g) (hl : 0 <= l) (hlg : l <= g)
    (hx : 0 <= x) (hxg : x <= g) :
    l - max 0 (l-x) - max 0 (l-(g-x)) = min (min x (g-x)) (min l (g-l)) := by
  omega

theorem small_boundary_phase (g l x : Int)
    (hL : 3 <= l) (hC : 3 <= g-l) (hx : 1 <= x) (hxg : x < g)
    (hb : l-max 0 (l-x)-max 0 (l-(g-x)) <= 2) :
    x=1 \/ x=2 \/ x=g-1 \/ x=g-2 := by
  rw [interval_boundary g l x (by omega) (by omega) (by omega) (by omega) (by omega)] at hb
  omega

-- In the c=1 residual, m_v=2 gives at least a two-unit remainder deficit.
theorem private_overrun (Q f f0 E : Int)
    (hQ : 1 <= Q) (hf : 0 <= f) (hf0 : f0 < Q) (hE : E < Q)
    (h : Q+f-f0<E) :
    2 <= f0-f /\ 2 <= Q-1-f := by omega

-- A low relation at j >= J would always have left slope.
theorem large_j_left (P Q I J e e0 f f0 i j : Int)
    (hP : 0 < P) (hQ : 0 < Q) (hI : 1 <= I) (hJ : 1 <= J)
    (he : 0 <= e) (he0 : e0 < P) (hf : f<f0)
    (hi : 1 <= i) (hiI : i <= I-1) (hj : J<=j)
    (hB : 0 < Q*J+f-f0) :
    P*i <= P*I+e-e0-1 /\
    (P*i)*(Q*J+f-f0) <= (Q*j)*(P*I+e-e0) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hiI (show 0<=P by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hj (show 0<=Q by omega)
  rw [Int.mul_sub, Int.mul_one] at h1
  have hx : P*i <= P*I+e-e0-1 := by omega
  have hY : Q*J+f-f0 <= Q*j := by omega
  have hA : 0<=P*I+e-e0 := by
    have hp := Int.mul_le_mul_of_nonneg_left hI (show 0<=P by omega)
    simp at hp; omega
  have hm := Int.mul_le_mul_of_nonneg_right (show P*i<=P*I+e-e0 by omega) (show 0<=Q*J+f-f0 by omega)
  have hm' := Int.mul_le_mul_of_nonneg_left hY hA
  rw [Int.mul_comm (P*I+e-e0) (Q*j)] at hm'
  exact ⟨hx, Int.le_trans hm hm'⟩

-- I=2x and J=2, slope failure forces a deficit costing > P*x*r/Q.
theorem double_ratio_deficit (P Q x r de delta : Int)
    (hP : 0<P) (hQ : 0<Q) (hx : 1<=x) (hr : 2<=r)
    (hd : -de<=delta)
    (hs : (P*x)*(2*Q-r) > Q*(2*P*x+delta)) :
    2*P < Q*de := by
  have hQd := Int.mul_le_mul_of_nonneg_left hd (show 0<=Q by omega)
  rw [Int.mul_neg] at hQd
  have hp := Int.mul_le_mul_of_nonneg_left hx (show 0<=P by omega)
  have hpx : P<=P*x := by simpa using hp
  have hp2 := Int.mul_le_mul_of_nonneg_right hpx (show 0<=r by omega)
  have hr2 := Int.mul_le_mul_of_nonneg_left hr (show 0<=P by omega)
  have hcomm : P*x*(2*Q)=Q*(2*P*x) := by ac_rfl
  rw [Int.mul_sub, Int.mul_add, hcomm] at hs
  have hpr : P*2<=P*x*r := Int.le_trans hr2 hp2
  rw [Int.mul_comm P 2] at hpr
  omega

-- The a=2 residual: j>=2 and I=2 force a deficit >P/2.
theorem short_a_deficit (P Q j r de delta : Int)
    (hP : 0<P) (hQ : 0<Q) (hj : 2<=j) (hr : 0<=r) (hd : -de<=delta)
    (hs : P*(Q*(j+1)-r) > (Q*j)*(2*P+delta)) : P < 2*de := by
  by_cases hh : P < 2*de
  · exact hh
  · have hdelta : 0<=P+delta := by omega
    have hjm := Int.mul_le_mul_of_nonneg_right hj hdelta
    have h1 : P<=j*(P+delta) := by
      have h2 : P<=2*(P+delta) := by omega
      exact Int.le_trans h2 hjm
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0<=Q by omega)
    have h2' : Q*P <= (Q*j)*(P+delta) := by simpa [Int.mul_assoc] using h2
    have h3 := Int.mul_nonneg (show 0<=P by omega) hr
    have hsplit : P*(Q*(j+1)-r) = (Q*j)*P+Q*P-P*r := by
      simp only [Int.mul_add, Int.mul_sub, Int.mul_one]
      rw [Int.mul_comm P (Q*j),Int.mul_comm P Q]
    have hright : (Q*j)*(2*P+delta) = (Q*j)*P+(Q*j)*(P+delta) := by
      rw [show 2*P+delta=P+(P+delta) by omega,Int.mul_add]
    rw [hsplit,hright] at hs
    omega

-- In the exceptional minus-two phase, I=3 and j>=2, left slope is automatic.
theorem minus_two_left (P Q j r delta : Int)
    (hP : 0<P) (hQ : 0<Q) (hj : 2<=j) (hr : 0<=r) (hd : -P<delta) :
    P*(Q*(j+1)-r) <= (Q*j)*(3*P+delta) := by
  have h1 : P<=j*(2*P+delta) := by
    have hj' := Int.mul_le_mul_of_nonneg_right (show 1<=j by omega) (show 0<=2*P+delta by omega)
    simp at hj'
    omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0<=Q by omega)
  have h2' : Q*P <= (Q*j)*(2*P+delta) := by simpa [Int.mul_assoc] using h2
  have h3 := Int.mul_nonneg (show 0<=P by omega) hr
  have hsplit : P*(Q*(j+1)-r) = (Q*j)*P+Q*P-P*r := by
    simp only [Int.mul_add, Int.mul_sub, Int.mul_one]
    rw [Int.mul_comm P (Q*j),Int.mul_comm P Q]
  have hright : (Q*j)*(3*P+delta) = (Q*j)*P+(Q*j)*(2*P+delta) := by
    rw [show 3*P+delta=P+(2*P+delta) by omega,Int.mul_add]
  rw [hsplit,hright]
  omega

theorem reversed_surplus (P Q a b g beta e f : Int) :
    P*a+e+Q*b+f-(P*(g-beta+1)+Q*beta-2) =
    P*(a+b-g+1)-(Q-P)*(beta-1-b)-(P-1-e)-(Q-1-f) := by
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_one]
  omega

theorem reversed_surplus_bound (P Q a b g beta e f : Int)
    (hpq : P<=Q) (hb : b<=beta-1) :
    P*a+e+Q*b+f-(P*(g-beta+1)+Q*beta-2) <=
    P*(a+b-g+1)-(P-1-e)-(Q-1-f) := by
  rw [reversed_surplus]
  have hn := Int.mul_nonneg (show 0<=Q-P by omega) (show 0<=beta-1-b by omega)
  omega

theorem improved_asc (k R S T n m l : Int)
    (h : k+2*n<=S+T+1)
    (hD : S+T-R <= max m (2*m-2-l)) :
    k<R+max m (2*m-2-l)+2-2*n := by omega

theorem four_block_exact (P n de df : Int)
    (hP : 4<=P) (hn : 3<=n) (hd : 3<=de) (hf : 2<=df) :
    max 4 (8-de-df)+2-2*n <= 0 := by omega

#print axioms interval_boundary
#print axioms small_boundary_phase
#print axioms private_overrun
#print axioms large_j_left
#print axioms double_ratio_deficit
#print axioms short_a_deficit
#print axioms minus_two_left
#print axioms reversed_surplus
#print axioms reversed_surplus_bound
#print axioms improved_asc
#print axioms four_block_exact
end PrefixSaturation104
