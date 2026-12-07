import Std
set_option maxHeartbeats 1000000

-- Increment of the cumulative differentiation shift.
theorem ladder_increment (S j : Rat) :
    2*(j+1)*(S-j-1) - 2*j*(S-j) = 2*(S-2*j-1) := by
  grind

theorem ladder_sum (S i q : Rat) :
    2*i*(S-i) + 2*q*(S-2*i-q) = 2*(i+q)*(S-i-q) := by
  grind

theorem hardy_collapse (S q : Rat) :
    2*q*(S-q)+(S-2*q)*(S-2*q)/2 = S*S/2 := by
  grind

theorem lift_threshold (S : Rat) :
    2*(S-1)+(S-2)*(S-2)/2 = S*S/2 := by
  grind

theorem hardy_condition (n k j : Rat) (hn : 2 <= n) (hk : 0 <= k) :
    2*((n-3)/2+k+j+1)+((n+3)/2-k-2*j) > 0 := by
  grind

theorem sector_continuum (n k : Rat) :
    n*(k-1)+((n+3)/2-k)*((n+3)/2-k)/2 =
      1+(n-1)*(n-1)/8+k*(k+n-3)/2 := by
  grind

theorem axial_next_eigen (n : Rat) :
    -n+6*((n+3)/2-3) = 2*n-9 := by
  grind

theorem axial_continuum_gap (n : Rat) :
    1+(n-1)*(n-1)/8-(n-2) = (n-5)*(n-5)/8 := by
  grind

theorem gap_six : ((6:Rat)-5)*((6:Rat)-5)/8 = 1/8 := by
  grind

theorem gap_seven : ((7:Rat)-5)*((7:Rat)-5)/8 = 1/2 := by
  grind

theorem gap_ge_eight (n : Rat) (hn : 8 <= n) :
    1 <= (n-5)*(n-5)/8 := by
  have h : 0 <= (n-8)*(n-2) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem gap_large_axial (n : Rat) (hn : 10 <= n) :
    n-1 <= 2*n-9 := by
  grind

theorem first_transverse (n : Rat) :
    2*((n+3)/2-1-1) = n-1 := by
  grind

-- Quadratic mode simplification, multiply through by (1+z).
theorem axial_profile (n z : Rat) :
    ((n-3)/2)*(1-z)*(1-z) - (n+1)*(1-z)*(1+z)
       + ((n+1)/2)*(1+z)*(1+z)
      = 2*((n-3)+(n*z-n+2)*(1+z)) := by
  grind

#print axioms ladder_increment
#print axioms ladder_sum
#print axioms hardy_collapse
#print axioms lift_threshold
#print axioms hardy_condition
#print axioms sector_continuum
#print axioms axial_next_eigen
#print axioms axial_continuum_gap
#print axioms gap_six
#print axioms gap_seven
#print axioms gap_ge_eight
#print axioms gap_large_axial
#print axioms first_transverse
#print axioms axial_profile
