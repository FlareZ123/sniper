import Lean
/-! Scalar arithmetic audit of the conditional order-fifteen two-saving
rigidity lemma. Graph-theoretic premises remain external dependencies. -/
theorem order15_rank_profile
    (rho q e delta s g : Nat)
    (hrho : rho <= 8) (hq : 2 <= q)
    (hdef : rho = e + q) (hratio : 3 * rho <= 4 * e)
    (hdelta : q <= delta) (hs : 2*q <= s)
    (hbudget : e = delta + s + g) :
    rho = 8 ∧ q = 2 ∧ e = 6 ∧ delta = 2 ∧ s = 4 ∧ g = 0 := by
  omega

theorem order15_merger_profile
    (s delta j t0 t1 p : Nat)
    (hs : s = 4) (hd : delta = 2)
    (hspan : p + t0 + t1 = 15 + s - delta)
    (hp : p <= 15)
    (hunit : j = t0 + 2)
    (hcharge : j + t1 <= s)
    (hmark : 2*t0 <= j) :
    p = 15 ∧ t0 + t1 = 2 ∧
      ((t0 = 0 ∧ j = 2 ∧ t1 = 2) ∨
       (t0 = 1 ∧ j = 3 ∧ t1 = 1) ∨
       (t0 = 2 ∧ j = 4 ∧ t1 = 0)) := by
  omega

#print axioms order15_rank_profile
#print axioms order15_merger_profile

theorem saturated_ratio_profile
    (n rho q e delta s g a j t0 t1 p : Nat)
    (hdef : rho = e + q) (hsat : e = 3*q)
    (hdelta : q <= delta) (hs : 2*q <= s)
    (hbudget : e = delta + s + g)
    (ha1 : q <= a) (ha2 : a+q <= s)
    (ha : a = j-t0) (hj : t0 <= j)
    (hspan : p+t0+t1 = n+s-delta)
    (hp : p <= n) (hcharge : j+t1 <= s) :
    rho = 4*q ∧ delta = q ∧ s = 2*q ∧ g = 0 ∧
      a = q ∧ j = t0+q ∧ p = n ∧ t0+t1=q := by
  omega

#print axioms saturated_ratio_profile

theorem near_saturation_hyperforest
    (n p t0 t1 delta s g e q a j : Nat)
    (hp : p <= n)
    (hspan : p+t0+t1+delta = n+s)
    (hj : j = t0+a) (hcharge : j+t1 <= s)
    (ha : q <= a) (hs : a+q <= s)
    (hbudget : e = delta+s+g) :
    n-p <= delta-a ∧ n-p <= e-3*q := by
  omega

#print axioms near_saturation_hyperforest

theorem sharp_stage_saturation
    (n q t0 t1 j s delta e p0 c r0 rho : Nat)
    (hrho : rho=e+q) (hs : s=2*q) (hd : delta=q)
    (hj : j=t0+q) (ht : t0+t1=q)
    (hcount : p0+t0+c+delta=n+s)
    (hrank : r0<=j)
    (hstage : rho+2*s<=e+t0+c+2*r0)
    (hmark : c+j+2*t0<=2*s) :
    c=3*t1 ∧ p0+2*t1=n ∧ r0=j := by
  omega

#print axioms sharp_stage_saturation
