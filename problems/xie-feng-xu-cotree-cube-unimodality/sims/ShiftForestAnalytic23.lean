import Std

/-! Rational endpoint inequalities for the all-order forest proof. All
variables are quantified; these are not finite numerical samples. -/
namespace ShiftForestAnalytic23

def aa (r : Rat) : Rat := -4*r*r+4*r+8
def bb (r : Rat) : Rat := 9*r*r*r+30*r*r+32*r+16
def lo (r j : Rat) : Rat := aa r*j*j-bb r*j+16*r*r+28*r+8
def hi (r j : Rat) : Rat := aa r*j*j+(-r*r*r+2*r*r-16)*j+8*r*r-4*r-24

theorem aa_lower (r : Rat) (h0 : 0 ≤ r) (h4 : r ≤ 4/3) : (56/9:Rat) ≤ aa r := by
  have p : 0 ≤ 4-3*r := by grind
  have q : 0 ≤ 3*r+1 := by grind
  have hp := Rat.mul_nonneg p q
  have h := Rat.mul_nonneg (show (0:Rat) ≤ 4/9 by grind) hp
  unfold aa
  grind

theorem bb_upper (r : Rat) (h0 : 0 ≤ r) (h4 : r ≤ 4/3) : bb r ≤ 400/3 := by
  have p : 0 ≤ 4/3-r := by grind
  have h2 := Rat.mul_nonneg h0 h0
  have q2 := Rat.mul_nonneg (show (0:Rat) ≤ 9 by grind) h2
  have q1 := Rat.mul_nonneg (show (0:Rat) ≤ 42 by grind) h0
  have q : 0 ≤ 9*r*r+42*r+88 := by grind
  have h := Rat.mul_nonneg p q
  unfold bb
  grind

theorem lo_positive (r j : Rat) (h0 : 0 ≤ r) (h4 : r ≤ 4/3) (hj : 22 ≤ j) : 0 < lo r j := by
  have j0 : 0 ≤ j := by grind
  have jj := Rat.mul_nonneg j0 j0
  have rr := Rat.mul_nonneg h0 h0
  have a := Rat.mul_le_mul_of_nonneg_right (aa_lower r h0 h4) jj
  have b := Rat.mul_le_mul_of_nonneg_right (bb_upper r h0 h4) j0
  have c := Rat.mul_nonneg (show (0:Rat) ≤ 16 by grind) rr
  have d := Rat.mul_nonneg (show (0:Rat) ≤ 28 by grind) h0
  have q : 0 ≤ (56/9:Rat)*j-400/3 := by grind
  have p := Rat.mul_nonneg q j0
  unfold lo
  grind

theorem hi_positive (r j : Rat) (h0 : 0 ≤ r) (h4 : r ≤ 4/3) (hj : 22 ≤ j) : 0 < hi r j := by
  have j0 : 0 ≤ j := by grind
  have jj := Rat.mul_nonneg j0 j0
  have rr := Rat.mul_nonneg h0 h0
  have t : 0 ≤ 2-r := by grind
  have b0 := Rat.mul_nonneg rr t
  have b1 := Rat.mul_nonneg b0 j0
  have a := Rat.mul_le_mul_of_nonneg_right (aa_lower r h0 h4) jj
  have u := Rat.mul_nonneg (show (0:Rat) ≤ 2 by grind)
    (Rat.mul_nonneg (show 0 ≤ (2*r-1/2)*(2*r-1/2) by
      rcases Rat.le_total (a:=0) (b:=2*r-1/2) with h | h
      · exact Rat.mul_nonneg h h
      · have hh : 0 ≤ -(2*r-1/2) := by grind
        have := Rat.mul_nonneg hh hh
        grind) (show (0:Rat) ≤ 1 by grind))
  have q : 0 ≤ (56/9:Rat)*j-16 := by grind
  have p := Rat.mul_nonneg q (show 0 ≤ j-22 by grind)
  have p0 := Rat.mul_nonneg (show (0:Rat) ≤ 56/9 by grind) j0
  unfold hi
  grind

theorem mean_lower_bridge (n nu : Rat) (hn : 0 ≤ n) (_hnu : 0 ≤ nu)
    (_hm : nu ≤ n/2) (m : Rat)
    (hfirst : n/2-nu/3 ≤ m) (hsecond : 7*n/10-49*nu/55 ≤ m) :
    8/5*(n/3-4*nu/15) ≤ m := by
  by_cases h : 5*n ≤ 14*nu
  · grind
  · grind

theorem upper_rank (j m : Rat) (hlo : 8*j/5 < m) (hhi : m ≤ 7*(j-1)/4) :
    35/3 < j := by grind

theorem upper_endpoint_lo (j : Rat) (hj : 12 ≤ j) :
    0 < (2*j+1-8*j/5)*(8*j/5-(307*j/200-5/4))-(3/5)*(8*j/5) := by
  have hd : 0 ≤ j-12 := by grind
  have h2 := Rat.mul_nonneg hd hd
  have hq := Rat.mul_nonneg (show (0:Rat) ≤ 13/500 by grind) h2
  have hl := Rat.mul_nonneg (show (0:Rat) ≤ 229/1000 by grind) hd
  grind

theorem upper_endpoint_hi (j : Rat) (hj : 12 ≤ j) :
    0 < (2*j+1-7*(j-1)/4)*(7*(j-1)/4-(307*j/200-5/4))-(3/5)*(7*(j-1)/4) := by
  have hd : 0 ≤ j-12 := by grind
  have h2 := Rat.mul_nonneg hd hd
  have hq := Rat.mul_nonneg (show (0:Rat) ≤ 43/800 by grind) h2
  have hl := Rat.mul_nonneg (show (0:Rat) ≤ 113/160 by grind) hd
  grind

-- A concave quadratic is above the affine interpolation of its endpoints.
theorem concave_quadratic (a b c L U x t : Rat)
    (ha : a ≤ 0) (h0 : 0 ≤ t) (h1 : t ≤ 1) (hx : x = (1-t)*L+t*U) :
    (1-t)*(a*L*L+b*L+c)+t*(a*U*U+b*U+c) ≤ a*x*x+b*x+c := by
  have ht : 0 ≤ 1-t := by grind
  have hsq : 0 ≤ (U-L)*(U-L) := by
    rcases Rat.le_total (a:=0) (b:=U-L) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(U-L) := by grind
      have := Rat.mul_nonneg h' h'
      grind
  have hq := Rat.mul_nonneg (show 0 ≤ -a by grind) (Rat.mul_nonneg (Rat.mul_nonneg h0 ht) hsq)
  rw [hx]
  have heq : a*((1-t)*L+t*U)*((1-t)*L+t*U)+b*((1-t)*L+t*U)+c - ((1-t)*(a*L*L+b*L+c)+t*(a*U*U+b*U+c)) = -a*(t*(1-t)*((U-L)*(U-L))) := by grind
  grind

theorem upper_log_integer_comparison : (2:Nat)^400 * 107^107 * 200^200 * 3^93 < 307^307 * 7^93 := by decide +kernel

#print axioms aa_lower
#print axioms bb_upper
#print axioms lo_positive
#print axioms hi_positive
#print axioms mean_lower_bridge
#print axioms upper_rank
#print axioms upper_endpoint_lo
#print axioms upper_endpoint_hi
#print axioms concave_quadratic
#print axioms upper_log_integer_comparison
end ShiftForestAnalytic23
