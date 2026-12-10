import Std

set_option warningAsError true
namespace AxisDeficiency100

-- A common prime-axis diagonal is forced to be r or r-n.
theorem bounded_multiple (n r v : Int) (hn : 0 < n)
    (_hr : 0 <= r) (hrn : r < n) (hv : -r <= v ∧ v <= r)
    (hd : n ∣ r-v) : v=r ∨ v=r-n := by
  obtain ⟨q,hq⟩ := hd
  have h0 : 0 <= r-v := by omega
  have h2 : r-v < 2*n := by omega
  have hq0 : 0 <= q := by
    by_cases h : 0 <= q
    · exact h
    · have hqneg : q < 0 := by omega
      have hp : n*q < 0 := Int.mul_neg_of_pos_of_neg hn hqneg
      omega
  have hq2 : q < 2 := by
    by_cases h : q < 2
    · exact h
    · have ht : 2 <= q := by omega
      have hp : n*2 <= n*q := Int.mul_le_mul_of_nonneg_left ht (by omega)
      omega
  have hcases : q=0 ∨ q=1 := by omega
  rcases hcases with h | h <;> simp [h] at hq <;> omega

-- Two distinct common diagonals force one to attain the principal value.
theorem distinct_common_diagonals (n r v w : Int) (hn : 0 < n)
    (hr : 0 <= r) (hrn : r < n) (hv : -r <= v ∧ v <= r)
    (hw : -r <= w ∧ w <= r) (hdv : n ∣ r-v) (hdw : n ∣ r-w)
    (hne : v ≠ w) : v=r ∨ w=r := by
  rcases bounded_multiple n r v hn hr hrn hv hdv with h | h
  · exact Or.inl h
  · rcases bounded_multiple n r w hn hr hrn hw hdw with h' | h'
    · exact Or.inr h'
    · omega

-- Equal adjacent products and equal distance-two products force
-- equality of four positive magnitudes (integer version of the scalar identity).
theorem four_magnitudes (a b c d : Int) (ha : 0<a) (hb : 0<b)
    (_hc : 0<c) (hd : 0<d) (h1 : a*b=b*c) (h2 : b*c=c*d)
    (h3 : a*c=b*d) : a=b ∧ b=c ∧ c=d := by
  have hAC : a=c := by
    have h : b*(a-c)=0 := by grind
    rcases Int.mul_eq_zero.mp h with h | h <;> omega
  have hBD : b=d := by
    have h : c*(b-d)=0 := by grind
    rcases Int.mul_eq_zero.mp h with h | h <;> omega
  have hsq : (a-b)*(a+b)=0 := by grind
  rcases Int.mul_eq_zero.mp hsq with h | h <;> omega

-- A degree-two mixed line and a degree-three product with distinct slopes
-- are independent: the scalar determinant is the slope difference.
theorem slope_det (a b x y : Int) (h1 : a+b*x=0)
    (h2 : a+b*y=0) (hne : x≠y) : a=0 ∧ b=0 := by
  have hh : b*(x-y)=0 := by grind
  rcases Int.mul_eq_zero.mp hh with h | h
  · subst b; simp at h1; exact ⟨h1,rfl⟩
  · omega

-- If the square-slope numerator and denominator have coprime sum
-- with a primary modulus, the two row equations force k-eta divisible by it.
theorem square_slope_rows (P a b r t eta v w B u q : Int)
    (hv : P ∣ r-v) (hw : P ∣ r-w) (hB : P ∣ t-B)
    (h1 : b*b*(v-eta)+a*a*B=0)
    (h2 : b*b*B+a*a*(w-eta)=0)
    (hBez : u*(a*a+b*b)+q*P=1) : P ∣ r+t-eta := by
  obtain ⟨i,hi⟩ := hv
  obtain ⟨j,hj⟩ := hw
  obtain ⟨l,hl⟩ := hB
  refine ⟨u*(b*b*i+a*a*j+(a*a+b*b)*l)+q*(r+t-eta), ?_⟩
  have he : (a*a+b*b)*(r+t-eta)=P*(b*b*i+a*a*j+(a*a+b*b)*l) := by grind
  calc
    r+t-eta = (u*(a*a+b*b)+q*P)*(r+t-eta) := by rw [hBez,Int.one_mul]
    _ = P*(u*(b*b*i+a*a*j+(a*a+b*b)*l)+q*(r+t-eta)) := by grind

-- Weighted two-eigenvalue variance identity, the gap bound's scalar core.
theorem spectral_gap_identity (a b x y : Int) :
    (a+b)*(a*x*x+b*y*y)-a*b*(x-y)*(x-y)=(a*x+b*y)*(a*x+b*y) := by grind

-- Four-term Cauchy identity; the six squares give the trace-gap bound.
theorem four_trace_identity (a b c d : Int) :
    4*(a*a+b*b+c*c+d*d)-(a+b-c-d)*(a+b-c-d) =
    (a-b)*(a-b)+(a+c)*(a+c)+(a+d)*(a+d)+
    (b+c)*(b+c)+(b+d)*(b+d)+(c-d)*(c-d) := by grind

-- Exact trace equalities force the indicated progression, and subtracting
-- the two determinant congruences forces the squared shift to vanish modulo P.
theorem determinant_square (P l1 l2 l3 l4 l5 : Int)
    (ht1 : l1+l2=l3+l4) (ht2 : l2+l3=l4+l5)
    (hd1 : P ∣ l1*l2-l3*l4) (hd2 : P ∣ l2*l3-l4*l5) :
    P ∣ (l3-l1)*(l3-l1) := by
  obtain ⟨i,hi⟩ := hd1
  obtain ⟨j,hj⟩ := hd2
  refine ⟨j-i, ?_⟩
  have he1 : l4=l1+l2-l3 := by omega
  have he2 : l5=2*l3-l1 := by omega
  grind

-- A multiple strictly between -n and n is zero.
theorem small_signed_multiple (n v : Int) (hn : 0<n)
    (hv : -n<v ∧ v<n) (hd : n ∣ v) : v=0 := by
  obtain ⟨q,hq⟩ := hd
  have h0 : q < 1 := by
    by_cases h : q<1
    · exact h
    · have hp : n*1 <= n*q := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
  have h1 : -1 < q := by
    by_cases h : -1<q
    · exact h
    · have hp : n*q <= n*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
  have hq0 : q=0 := by omega
  simp [hq0] at hq
  exact hq

#print axioms bounded_multiple
#print axioms distinct_common_diagonals
#print axioms four_magnitudes
#print axioms slope_det
#print axioms square_slope_rows
#print axioms spectral_gap_identity
#print axioms four_trace_identity
#print axioms determinant_square
#print axioms small_signed_multiple
end AxisDeficiency100
