import Std

namespace BellEventual16

-- Jets of the polynomial product over a list of roots; multiplicities are repeats.
def prod (x : Rat) : List Rat → Rat
  | [] => 1
  | r :: rs => (x-r)*prod x rs

def d1 (x : Rat) : List Rat → Rat
  | [] => 0
  | r :: rs => prod x rs + (x-r)*d1 x rs

def d2 (x : Rat) : List Rat → Rat
  | [] => 0
  | r :: rs => 2*d1 x rs + (x-r)*d2 x rs

def invSum (x : Rat) (rs : List Rat) := (rs.map fun r => (x-r)⁻¹).sum

def invSqSum (x : Rat) (rs : List Rat) := (rs.map fun r => ((x-r)⁻¹)^2).sum

theorem prod_nonzero (x : Rat) (rs : List Rat) (hn : ∀ r ∈ rs, x ≠ r) :
    prod x rs ≠ 0 := by
  induction rs with
  | nil => simp [prod]
  | cons r rs ih =>
    have hr : x ≠ r := hn r (by simp)
    have ht : ∀ a ∈ rs, x ≠ a := by
      intro a ha
      exact hn a (by simp [ha])
    have h := ih ht
    simp only [prod]
    grind

theorem derivative_identity (x : Rat) (rs : List Rat) (hn : ∀ r ∈ rs, x ≠ r) :
    d1 x rs = prod x rs * invSum x rs := by
  induction rs with
  | nil => simp [d1,prod,invSum]
  | cons r rs ih =>
    have hd : x-r ≠ 0 := by have h := hn r (by simp); grind
    have ht : ∀ a ∈ rs, x ≠ a := by
      intro a ha
      exact hn a (by simp [ha])
    have h := ih ht
    have hc := Rat.mul_inv_cancel (x-r) hd
    simp only [d1,prod,invSum,List.map_cons,List.sum_cons] at h ⊢
    grind

theorem second_derivative_identity (x : Rat) (rs : List Rat) (hn : ∀ r ∈ rs, x ≠ r) :
    d2 x rs = prod x rs * ((invSum x rs)^2-invSqSum x rs) := by
  induction rs with
  | nil => simp [d2,prod,invSum,invSqSum] <;> grind
  | cons r rs ih =>
    have hd : x-r ≠ 0 := by have h := hn r (by simp); grind
    have ht : ∀ a ∈ rs, x ≠ a := by
      intro a ha
      exact hn a (by simp [ha])
    have h := ih ht
    have h1 := derivative_identity x rs ht
    have hc := Rat.mul_inv_cancel (x-r) hd
    simp only [d2,prod,invSum,invSqSum,List.map_cons,List.sum_cons] at h h1 ⊢
    grind

-- T(p)=x(p+p'), with derivative evaluated by the product rule.
def next (x : Rat) (rs : List Rat) := x*(prod x rs+d1 x rs)
def nextD (x : Rat) (rs : List Rat) := prod x rs+d1 x rs+x*(d1 x rs+d2 x rs)
def next2 (x : Rat) (rs : List Rat) := x*(next x rs+nextD x rs)

-- The exact identity at each nonzero root of T(p), for any list of roots.
theorem bulk_identity (x : Rat) (rs : List Rat) (hx : x ≠ 0)
    (hn : ∀ r ∈ rs, x ≠ r) (hz : next x rs = 0) :
    next2 x rs = -(x^2)*prod x rs*invSqSum x rs := by
  have hp := prod_nonzero x rs hn
  have h1 := derivative_identity x rs hn
  have h2 := second_derivative_identity x rs hn
  unfold next at hz
  have hsum : invSum x rs = -1 := by grind
  unfold next2 nextD next
  grind

def q (u v t : Rat) := (t-u)^2+v^2

theorem q_expand (u v t : Rat) : q u v t = t^2-2*u*t+(u^2+v^2) := by
  unfold q
  grind

theorem boundary_gap (u v j : Rat) :
    j*q u v (j+1)-(j+1)*q u v j = j*(j+1)-(u^2+v^2) := by
  unfold q
  grind

theorem boundary_order (u v j : Rat) (hq : 0 < q u v (j+1))
    (hJ : u^2+v^2 < j*(j+1)) : (j+1)*q u v j/q u v (j+1) < j := by
  apply (Rat.div_lt_iff hq).mpr
  have h := boundary_gap u v j
  grind

-- Discrete dominance at adjacent integers: ratio crosses one exactly at j.
theorem ratio_rise (j k : Rat) (hj : 0 < j) (hk : k < j) :
    k < (k+1)*j/(j+1) := by
  apply (Rat.lt_div_iff (show 0 < j+1 by grind)).mpr
  grind

theorem ratio_fall (j k : Rat) (hj : 0 < j) (hk : j < k) :
    (k+1)*j/(j+1) < k := by
  apply (Rat.div_lt_iff (show 0 < j+1 by grind)).mpr
  grind

theorem ratio_plateau (j : Rat) (hj : 0 < j) : (j+1)*j/(j+1) = j := by
  have h := Rat.mul_inv_cancel (j+1) (show j+1 ≠ 0 by grind)
  simp only [Rat.div_def]
  grind

theorem root_budget (m J : Nat) (h : J ≤ m) : (m-J+1)+J+1 = m+2 := by omega

#print axioms prod_nonzero
#print axioms derivative_identity
#print axioms second_derivative_identity
#print axioms bulk_identity
#print axioms q_expand
#print axioms boundary_gap
#print axioms boundary_order
#print axioms ratio_rise
#print axioms ratio_fall
#print axioms ratio_plateau
#print axioms root_budget
end BellEventual16
