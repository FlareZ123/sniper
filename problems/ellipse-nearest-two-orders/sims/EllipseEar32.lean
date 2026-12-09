import Std

theorem root_gap_identity (M D sx cx sp cp : Int)
    (hx : sx*sx + cx*cx = 1) (hp : sp*sp + cp*cp = 1)
    (hz : M*cx = D*cp) :
    M*M*sx*sx - 9*D*D*sp*sp = M*M - 9*D*D + 8*D*D*cp*cp := by
  have hz2 : (M*cx)*(M*cx) = (D*cp)*(D*cp) := by rw [hz]
  grind

theorem upper_cluster_far (R s c : Int) (h : s*s+c*c=1) :
    R*(1+s)*(1+s)+c*c-4*(R*s*s+c*c)
      = (1-s)*(R*(1+3*s)-3*(1+s)) := by grind

theorem upper_cluster_near (R s c : Int) (h : s*s+c*c=1) :
    R*(1-s)*(1-s)+c*c-4*(R*s*s+c*c)
      = (1+s)*((R-3)-3*(R-1)*s) := by grind

theorem major_tip_difference (R s c : Int) :
    R*(1+s)*(1+s)+c*c-(R*(1-s)*(1-s)+c*c)=4*R*s := by grind

theorem cubic_degenerate (s : Int) : 3*(-s)+(3*s-4*s*s*s) = -4*s*s*s := by grind

#print axioms root_gap_identity
#print axioms upper_cluster_far
#print axioms upper_cluster_near
#print axioms major_tip_difference
#print axioms cubic_degenerate
