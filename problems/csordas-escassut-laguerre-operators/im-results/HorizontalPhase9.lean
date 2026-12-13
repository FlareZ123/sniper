import Std

namespace HorizontalPhase9

private theorem sq_nonneg (u : Rat) : 0 <= u*u := by
  rcases Rat.le_total (a := 0) (b := u) with hp | hm
  · exact Rat.mul_nonneg hp hp
  · have hn : 0 <= -u := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

/-- Homogeneous phase PSD forces the discriminant inequality, including
    the degenerate diagonal case. Rational algebra only. -/
theorem psd_discriminant (a b c : Rat) (ha : 0 <= a)
    (h : ∀ X Y : Rat, 0 <= a*X*X+b*X*Y+c*Y*Y) : b*b <= 4*a*c := by
  by_cases hz : a = 0
  · subst a
    have hh := h (-(c+1)) b
    have hbs := sq_nonneg b
    have he : 0 * (-(c+1)) * (-(c+1)) + b * (-(c+1)) * b + c*b*b = -(b*b) := by grind
    rw [he] at hh
    grind
  · have hap : 0 < a := by grind
    have hh := h b (-2*a)
    have hp : 0 <= a*(4*a*c-b*b) := by grind
    by_cases hn : b*b <= 4*a*c
    · exact hn
    · have hpos : 0 < a*(b*b-4*a*c) := Rat.mul_pos hap (by grind)
      grind

/-- Polar phase identity: expansion of g'=u cos-v sin and g''. -/
theorem polar_identity (u v up vp C S : Rat) (h : C*C+S*S=1) :
    (u*C-v*S)*(u*C-v*S) - C*((u*u+up-v*v)*C-(2*u*v+vp)*S)
      = v*v-up*C*C+vp*C*S := by grind

/-- Poisson kernel difference numerator. -/
theorem kernel_difference_numerator (a A B : Rat) :
    A*(a*a+B*B)-B*(a*a+A*A) = (B-A)*(A*B-a*a) := by grind

/-- Cross-multiplied compact-interval lower bound for K_s. -/
theorem kernel_lower (s x : Rat) (_hs : 0 <= s)
    (hx : -s <= x ∧ x <= s) : s*s+x*x <= 2*s*s := by
  have h := Rat.mul_nonneg (show 0 <= s-x by grind) (show 0 <= s+x by grind)
  grind

/-- Numerator bound for the derivative of K_s. -/
theorem kernel_derivative_bound (s a : Rat) :
    -(a*a+s*s) <= a*a-s*s ∧ a*a-s*s <= a*a+s*s := by
  have ha := sq_nonneg a
  have hs := sq_nonneg s
  grind

/-- Squared modulus difference of g+i g' and g-i g'. -/
theorem phase_corner_difference (a b c d : Rat) :
    (a-d)*(a-d)+(b+c)*(b+c)-((a+d)*(a+d)+(b-c)*(b-c))
      = -4*(a*d-b*c) := by grind

/-- Scaled squared-root-spectrum gap formula. -/
theorem square_gap (T d : Rat) : (T+d)*(T+d)-T*T = 2*T*d+d*d := by grind

/-- Abstract trimmed-mass concentration: after a bounded near head, the
    tail mass is bounded by K times a scale, and a retained max controls it. -/
theorem concentration (M K c total maxv scale : Rat) (hc : 0 < c)
    (hK : 0 <= K) (h1 : total <= M*maxv+K*scale)
    (h2 : c*scale <= maxv) : c*total <= (c*M+K)*maxv := by
  have hA := Rat.mul_nonneg (show 0 <= c by grind) (show 0 <= M*maxv+K*scale-total by grind)
  have hB := Rat.mul_nonneg hK (show 0 <= maxv-c*scale by grind)
  grind

#print axioms psd_discriminant
#print axioms polar_identity
#print axioms kernel_difference_numerator
#print axioms kernel_lower
#print axioms kernel_derivative_bound
#print axioms phase_corner_difference
#print axioms square_gap
#print axioms concentration
end HorizontalPhase9
