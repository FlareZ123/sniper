import Std

namespace SerreGlobal7

-- A,B,C are consecutive elementary coefficients of the four-deleted list.
def E (A B C s t : Rat) : Rat := A + B*(s+t) + C*s*t

theorem four_delete (A B C i a b j : Rat) :
    E A B C b j * E A B C i a - E A B C a j * E A B C i b =
      (b-a)*(j-i)*(A*C-B*B) := by
  unfold E
  grind

-- Laguerre inequality after cancellation of the derivative factorials.
theorem newton_discriminant (A B C r : Rat) (hr : 1 < r)
    (hLag : r*(A*C) <= (r-1)*(B*B)) : A*C <= B*B := by
  by_cases h : A*C <= 0
  · have hh := Rat.mul_nonneg (show 0 <= B*B by
      by_cases hb : 0 <= B
      · exact Rat.mul_nonneg hb hb
      · have hb' : 0 <= -B := by grind
        have hs := Rat.mul_nonneg hb' hb'
        grind) (show 0 <= (1:Rat) by decide)
    grind
  · have hp : 0 < A*C := by grind
    have hb2 : 0 <= B*B := by
      by_cases hb : 0 <= B
      · exact Rat.mul_nonneg hb hb
      · have hb' : 0 <= -B := by grind
        have hs := Rat.mul_nonneg hb' hb'
        grind
    apply Classical.byContradiction
    intro hn
    have hd : 0 < A*C-B*B := by grind
    have hr1 : 0 < r-1 := by grind
    have hm := Rat.mul_pos hr1 hd
    grind

theorem anti_monge (A B C i a b j : Rat)
    (h1 : a <= b) (h2 : i <= j) (hN : A*C <= B*B) :
    E A B C b j * E A B C i a <= E A B C a j * E A B C i b := by
  have h := four_delete A B C i a b j
  have h3 : 0 <= b-a := by grind
  have h4 : 0 <= j-i := by grind
  have h5 : 0 <= B*B-A*C := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg h3 h4) h5
  grind

-- Reverse ordering gives the very same inequality.
theorem anti_monge_reverse (A B C i a b j : Rat)
    (h1 : b <= a) (h2 : j <= i) (hN : A*C <= B*B) :
    E A B C b j * E A B C i a <= E A B C a j * E A B C i b := by
  have h := four_delete A B C i a b j
  have h3 : 0 <= a-b := by grind
  have h4 : 0 <= i-j := by grind
  have h5 : 0 <= B*B-A*C := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg h3 h4) h5
  grind

-- Opposite-extreme stationarity: positive gaps, one Lagrange correction.
theorem stationary_low (dx dy c L U X Y : Rat)
    (hX : L*dx*X=dy+c) (hY : U*dy*Y=dx) :
    (L*U*X*Y-1)*dx*dy = c*dx := by grind

theorem stationary_high (dx dy c L U X Y : Rat)
    (hX : L*dx*X=dy) (hY : U*dy*Y=dx+c) :
    (L*U*X*Y-1)*dx*dy = c*dy := by grind

-- If P=1+c/d then P is positive and strictly decreases in d>0.
theorem reciprocal_order (c d e P Q : Rat)
    (hc : 0 < c) (hd : 0 < d) (he : d < e)
    (hP : (P-1)*d=c) (hQ : (Q-1)*e=c) :
    0 < Q ∧ Q < P := by
  have he' : 0 < e := by grind
  have hQpos : 0 < Q-1 := by
    apply Classical.byContradiction
    intro hn
    have hnon : 0 <= 1-Q := by grind
    have hp := Rat.mul_nonneg hnon (show 0 <= e by grind)
    grind
  have hprod := Rat.mul_pos hc (show 0 < e-d by grind)
  have heq : (P-Q)*d*e = c*(e-d) := by grind
  have hPQ : Q < P := by
    apply Classical.byContradiction
    intro hn
    have hnon : 0 <= Q-P := by grind
    have hp := Rat.mul_nonneg (Rat.mul_nonneg hnon (show 0 <= d by grind)) (show 0 <= e by grind)
    grind
  exact ⟨by grind,hPQ⟩

-- Four products ordered in opposite directions cannot both hold.
theorem product_contradiction (p q r s : Rat)
    (hq : 0 < q) (hs : 0 < s) (hpq : q < p) (hrs : s < r)
    (hm : p*r <= q*s) : False := by
  have hr : 0 < r := by grind
  have h1 := Rat.mul_lt_mul_of_pos_right hpq hr
  have h2 := Rat.mul_lt_mul_of_pos_left hrs hq
  grind

-- Multiplying two nonnegative four-deletion inequalities and regrouping
-- yields the product inequality for the stationary P_ij.
theorem multiply_anti_monge (a b c d u v w z L U : Rat)
    (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (hd : 0 <= d)
    (hu : 0 <= u) (hv : 0 <= v) (hw : 0 <= w) (hz : 0 <= z)
    (h1 : a*b <= c*d) (h2 : u*v <= w*z)
    (hL : 0 <= L) (hU : 0 <= U) :
    (L*U*a*u)*(L*U*b*v) <= (L*U*c*w)*(L*U*d*z) := by
  have hab := Rat.mul_nonneg ha hb
  have hcd := Rat.mul_nonneg hc hd
  have huv := Rat.mul_nonneg hu hv
  have hwz := Rat.mul_nonneg hw hz
  have hfirst := Rat.mul_le_mul_of_nonneg_right h1 huv
  have hsecond := Rat.mul_le_mul_of_nonneg_left h2 hcd
  have hcore : (a*b)*(u*v) <= (c*d)*(w*z) := by grind
  have hLU := Rat.mul_nonneg hL hU
  have hsq := Rat.mul_nonneg hLU hLU
  have hh := Rat.mul_le_mul_of_nonneg_left hcore hsq
  grind

#print axioms four_delete
#print axioms newton_discriminant
#print axioms anti_monge
#print axioms anti_monge_reverse
#print axioms stationary_low
#print axioms stationary_high
#print axioms reciprocal_order
#print axioms product_contradiction
#print axioms multiply_anti_monge
end SerreGlobal7
