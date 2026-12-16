import Std

-- Integer polynomial identities used after clearing denominators.
theorem bernoulli_square (y p : Int) (h : y = 0 ∨ y = 1) :
    (y-p)^2 = p*(1-p)+(1-2*p)*(y-p) := by
  rcases h with h | h <;> subst y <;> grind

theorem triple_jump (a b c da db dc : Int) :
    (a+da)*(b+db)*(c+dc)-a*b*c =
    da*b*c+a*db*c+a*b*dc+da*db*c+da*b*dc+a*db*dc+da*db*dc := by
  grind

theorem cubic_rate_cancel (t p B : Int) (h : p = 1-t) :
    p*B*t*((t-p)-t*t) = -p*p*p*t*B := by
  subst p
  grind

theorem covariance_difference (p t theta : Int) (h : p = 1-t) :
    p*t*(1+theta)-p*t*(1+t*theta)=p*p*t*theta := by
  subst p
  grind

theorem birth_expansion (p a b c : Int) :
    (p+a)*(p+b)*(p+c) =
    p*p*p+p*p*(a+b+c)+p*(a*b+a*c+b*c)+a*b*c := by
  grind

theorem survival_recenter (n i x d : Int) :
    (n-i)*(x-d)-(n-i-1)*x = x-(n-i)*d := by
  grind
