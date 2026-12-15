import Std.Tactic

namespace PhaseSignedCut69

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a:=0) (b:=x)) with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by simpa using Rat.neg_le_neg hx
    have hh := Rat.mul_nonneg hn hn
    have heq : (-x)*(-x) = x*x := by grind
    rw [← heq]
    exact hh

theorem sq_pos_of_ne_zero (x : Rat) (hx : x ≠ 0) : 0 < x*x := by
  rcases (Rat.le_total (a:=0) (b:=x)) with h | h
  · have hp : 0 < x := Rat.lt_of_le_of_ne h (Ne.symm hx)
    exact Rat.mul_pos hp hp
  · have hn : x < 0 := Rat.lt_of_le_of_ne h hx
    have hp : 0 < -x := by
      have hh := Rat.neg_lt_neg hn
      simpa using hh
    have hh := Rat.mul_pos hp hp
    have heq : (-x)*(-x) = x*x := by grind
    rw [← heq]
    exact hh

theorem oscillatorWeight_positive (u lambda omega : Rat)
    (hunit : lambda*lambda + omega*omega = 1)
    (homega : omega ≠ 0) :
    0 < u*u - 2*lambda*u + 1 := by
  have hs := sq_nonneg (u-lambda)
  have hw := sq_pos_of_ne_zero omega homega
  have hlt : (u-lambda)*(u-lambda) < (u-lambda)*(u-lambda)+omega*omega := by grind
  have hsum : 0 < (u-lambda)*(u-lambda)+omega*omega := by grind
  have heq : u*u - 2*lambda*u + 1 = (u-lambda)*(u-lambda)+omega*omega := by grind
  rw [heq]
  exact hsum

theorem signed_cut_left (u u0 rho : Rat)
    (hu : u < u0) (hrho : 0 < rho) :
    0 < (u0-u)*rho := by
  have hp : 0 < u0-u := by
    have hh := (Rat.add_lt_add_right (a:=u) (b:=u0) (c:=-u)).mpr hu
    grind
  exact Rat.mul_pos hp hrho

theorem signed_cut_right (u u0 rho : Rat)
    (hu : u0 < u) (hrho : rho < 0) :
    0 < (u0-u)*rho := by
  have hp : 0 < -(u0-u) := by
    have hneg : u0-u < 0 := by
      have hh := (Rat.add_lt_add_right (a:=u0) (b:=u) (c:=-u)).mpr hu
      grind
    have hh2 := Rat.neg_lt_neg hneg
    simpa using hh2
  have hn : 0 < -rho := by
    have hh := Rat.neg_lt_neg hrho
    simpa using hh
  have hh := Rat.mul_pos hp hn
  have heq : (-(u0-u))*(-rho) = (u0-u)*rho := by grind
  rw [← heq]
  exact hh

theorem integrating_factor_derivative_kernel_positive
    (u u0 lambda omega rho : Rat)
    (hunit : lambda*lambda + omega*omega = 1)
    (homega : omega ≠ 0)
    (hleft : u < u0) (hrho_left : 0 < rho) :
    0 < (u0-u)*(u*u - 2*lambda*u + 1)*rho := by
  have hw := oscillatorWeight_positive u lambda omega hunit homega
  have hs := signed_cut_left u u0 rho hleft hrho_left
  have hp := Rat.mul_pos hs hw
  have heq : (u0-u)*rho*(u*u - 2*lambda*u + 1) = (u0-u)*(u*u - 2*lambda*u + 1)*rho := by grind
  rw [← heq]
  exact hp

theorem integrating_factor_derivative_kernel_positive_right
    (u u0 lambda omega rho : Rat)
    (hunit : lambda*lambda + omega*omega = 1)
    (homega : omega ≠ 0)
    (hu : u0 < u) (hrho : rho < 0) :
    0 < (u0-u)*(u*u - 2*lambda*u + 1)*rho := by
  have hw := oscillatorWeight_positive u lambda omega hunit homega
  have hs := signed_cut_right u u0 rho hu hrho
  have hp := Rat.mul_pos hs hw
  have heq : (u0-u)*rho*(u*u - 2*lambda*u + 1) = (u0-u)*(u*u - 2*lambda*u + 1)*rho := by grind
  rw [← heq]
  exact hp

theorem wronskian_derivative_identity (c c2 g g2 omega q : Rat)
    (hc : c2 + omega*omega*c = 0)
    (hg : g2 + omega*omega*g = q) :
    c*g2 - c2*g = c*q := by grind

#print axioms oscillatorWeight_positive
#print axioms signed_cut_left
#print axioms signed_cut_right
#print axioms integrating_factor_derivative_kernel_positive_right
#print axioms wronskian_derivative_identity
end PhaseSignedCut69
