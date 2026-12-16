import Std

namespace Regularity109

/-- Young's tangent inequality for all positive integral powers, over the rationals. -/
theorem young_tangent (n : Nat) (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    ((n+1 : Nat) : Rat) * x * y^n ≤ x^(n+1) + (n : Rat) * y^(n+1) := by
  induction n with
  | zero => simp [Rat.pow_succ, Rat.pow_zero]; grind
  | succ n ih =>
    have hm := Rat.mul_le_mul_of_nonneg_left ih hx
    have hp : 0 ≤ y^n := Rat.pow_nonneg hy
    have hn : 0 ≤ ((n+1 : Nat) : Rat) := Rat.natCast_nonneg
    have hs : 0 ≤ (x-y)*(x-y) := by
      by_cases h : 0 ≤ x-y
      · exact Rat.mul_nonneg h h
      · have h' : 0 ≤ y-x := by grind
        have hs' := Rat.mul_nonneg h' h'
        grind
    have he := Rat.mul_nonneg (Rat.mul_nonneg hn hp) hs
    simp only [Rat.pow_succ, Rat.natCast_add] at hm he ⊢
    grind

/-- Elementary multiplication of powers, not relying on mathlib. -/
theorem mul_pow (x y : Rat) (n : Nat) : (x*y)^n = x^n*y^n := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih => simp only [Rat.pow_succ, ih]; grind

/-- Positive powers of a positive rational. -/
theorem pow_pos (x : Rat) (n : Nat) (hx : 0 < x) : 0 < x^n := by
  induction n with
  | zero => simp [Rat.pow_zero]; decide
  | succ n ih => rw [Rat.pow_succ]; exact Rat.mul_pos ih hx

/-- Homogeneous two-term weighted convexity of integer powers. -/
theorem weighted_jensen (n : Nat) (a b x y : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (a*x+b*y)^(n+1) ≤ (a+b)^n*(a*x^(n+1)+b*y^(n+1)) := by
  let s := a+b
  let z := a*x+b*y
  have hs : 0 ≤ s := Rat.add_nonneg ha hb
  have hz : 0 ≤ z := Rat.add_nonneg (Rat.mul_nonneg ha hx) (Rat.mul_nonneg hb hy)
  by_cases hsz : s = 0
  · have hab : a = 0 ∧ b = 0 := by dsimp [s] at hsz; grind
    rcases hab with ⟨rfl,rfl⟩
    simp [Rat.pow_succ]
  · have hsp : 0 < s := by grind
    have h1 := young_tangent n (s*x) z (Rat.mul_nonneg hs hx) hz
    have h2 := young_tangent n (s*y) z (Rat.mul_nonneg hs hy) hz
    have h1a := Rat.mul_le_mul_of_nonneg_left h1 ha
    have h2b := Rat.mul_le_mul_of_nonneg_left h2 hb
    have hsum : s*z^(n+1) ≤ a*(s*x)^(n+1)+b*(s*y)^(n+1) := by
      simp only [Rat.pow_succ, Rat.natCast_add] at h1a h2b ⊢
      dsimp [s,z] at h1a h2b ⊢
      grind
    have hsum' : z^(n+1)*s ≤ ((a+b)^n*(a*x^(n+1)+b*y^(n+1)))*s := by
      rw [mul_pow,mul_pow] at hsum
      simp only [Rat.pow_succ] at hsum ⊢
      dsimp [s,z] at hsum ⊢
      grind
    exact Rat.le_of_mul_le_mul_right hsum' hsp

theorem one_pow (n : Nat) : (1 : Rat)^n = 1 := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih => simp [Rat.pow_succ, ih]

theorem zero_pow_succ (n : Nat) : (0 : Rat)^(n+1) = 0 := by
  simp [Rat.pow_succ]

/-- Two-term Holder for p=n+1, with beta=t^n, a rational power parametrization.
The real analytic proof uses the same inequality for t=beta^(1/n). -/
theorem holder_two (n : Nat) (hn : 0 < n) (d v t : Rat)
    (hd : 0 ≤ d) (hv : 0 ≤ v) (ht : 0 ≤ t) :
    (d+t^n*v)^(n+1) ≤ (1+t^(n+1))^n*(d^(n+1)+v^(n+1)) := by
  by_cases htz : t=0
  · cases n with
    | zero => omega
    | succ n =>
      subst t
      rw [zero_pow_succ, zero_pow_succ]
      have hp : 0 ≤ v^(n+1+1) := Rat.pow_nonneg hv
      have hL : d+(0 : Rat)*v=d := by grind
      have hR : (1 : Rat)+0=1 := by grind
      rw [hL,hR,one_pow]
      grind
  · have htp : 0 < t := by grind
    have hpow : 0 < t^(n+1) := pow_pos t (n+1) htp
    have hj := weighted_jensen n 1 (t^(n+1)) (t*d) v (by decide) (Rat.pow_nonneg ht) (Rat.mul_nonneg ht hd) hv
    have hl : 1*(t*d)+t^(n+1)*v = t*(d+t^n*v) := by simp only [Rat.pow_succ]; grind
    rw [hl,mul_pow,mul_pow] at hj
    have hh : (d+t^n*v)^(n+1)*t^(n+1) ≤ ((1+t^(n+1))^n*(d^(n+1)+v^(n+1)))*t^(n+1) := by grind
    exact Rat.le_of_mul_le_mul_right hh hpow

/-- Witness lower-bound coefficient calculation, after normalization by the
relative witness-set sizes. -/
theorem witness_coeff (e s d c1 c2 lam : Rat)
    (hs : 0 < s) (h1 : e ≤ s*s*d+s*(c1+c2))
    (h2 : lam*s*s = e) : lam*s ≤ d*s+c1+c2 := by
  have hh : lam*s*s ≤ (d*s+c1+c2)*s := by grind
  exact Rat.le_of_mul_le_mul_right hh hs

/-- Scalar lower-bound route without fractional powers: if the normalized D
and C contributions dominate a target, Holder gives the exact constant. -/
theorem holder_gain (n : Nat) (hn : 0 < n) (d v t target : Rat)
    (hd : 0 ≤ d) (hv : 0 ≤ v) (ht : 0 ≤ t) (hT : 0 ≤ target)
    (h : target ≤ d+t^n*v) :
    target^(n+1) ≤ (1+t^(n+1))^n*(d^(n+1)+v^(n+1)) := by
  have hh := holder_two n hn d v t hd hv ht
  have H : ∀ m : Nat, target^m ≤ (d+t^n*v)^m := by
    intro m
    induction m with
    | zero => simp [Rat.pow_zero]
    | succ m ih =>
      have hn' : 0 ≤ (d+t^n*v)^m := Rat.pow_nonneg (by grind [Rat.mul_nonneg, Rat.pow_nonneg])
      have hA := Rat.mul_le_mul_of_nonneg_right ih hT
      have hB := Rat.mul_le_mul_of_nonneg_left h hn'
      simp only [Rat.pow_succ]
      grind
  grind [H (n+1)]

/-- The sum of n-th powers of a finite rational list. -/
def powerSum (xs : List Rat) (n : Nat) : Rat := (xs.map (fun x => x^n)).sum

theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by intro y hy; exact h y (by simp [hy])
    have hh := Rat.add_nonneg hx (ih ht)
    simpa using hh

/-- Sum of the supporting-tangent inequalities; no assumption on list length. -/
theorem sum_tangent (n : Nat) (xs : List Rat) (s z : Rat)
    (hs : 0 ≤ s) (hz : 0 ≤ z) (h : ∀ x ∈ xs, 0 ≤ x) :
    ((n+1 : Nat) : Rat)*s*xs.sum*z^n ≤
      s^(n+1)*powerSum xs (n+1) + (xs.length : Rat)*(n : Rat)*z^(n+1) := by
  induction xs with
  | nil => simp [powerSum]; grind
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by intro y hy; exact h y (by simp [hy])
    have h1 := young_tangent n (s*x) z (Rat.mul_nonneg hs hx) hz
    rw [mul_pow] at h1
    have h2 := ih ht
    simp only [powerSum, List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add] at h2 ⊢
    grind

/-- Finite power mean inequality, including zero-length lists.
For squared singular values and n+1=p/2, this is the rank-versus-Schatten
norm estimate in the proof. -/
theorem finite_power_mean (n : Nat) (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    xs.sum^(n+1) ≤ (xs.length : Rat)^n*powerSum xs (n+1) := by
  cases xs with
  | nil => simp [powerSum,Rat.pow_succ]
  | cons x xs =>
    let ys := x::xs
    let s : Rat := ys.length
    let z := ys.sum
    have hs : 0 < s := by dsimp [s,ys]; rw [Rat.natCast_pos]; simp
    have hz : 0 ≤ z := sum_nonneg ys h
    have ht := sum_tangent n ys s z (by grind) hz h
    have ht' : z^(n+1)*s ≤ (s^n*powerSum ys (n+1))*s := by
      change ((n+1 : Nat) : Rat)*s*z*z^n ≤ s^(n+1)*powerSum ys (n+1)+s*(n : Rat)*z^(n+1) at ht
      simp only [Rat.pow_succ,Rat.natCast_add] at ht ⊢
      grind
    exact Rat.le_of_mul_le_mul_right ht' hs

/-- Scalar two-term estimate for the squared cross contributions. -/
theorem cross_square (x y : Rat) : (x+y)^2 ≤ 2*(x^2+y^2) := by
  have h : 0 ≤ (x-y)*(x-y) := by
    by_cases h : 0 ≤ x-y
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ y-x := by grind
      have h'' := Rat.mul_nonneg h' h'
      grind
  grind

/-- Above one half, an irregular witness forces a row-mean deviation. The
positive-witness case suffices because complementing the kernel flips signs. -/
theorem high_epsilon_row (e a x y d : Rat)
    (_he : 1/2 < e) (ha : e ≤ a) (ha1 : a ≤ 1) (hx : x ≤ 1)
    (hy : 0 ≤ y) (hgap : e < x-d) :
    2*e-1 < a*x+(1-a)*y-d := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 1-a by grind) hy
  have h2 := Rat.mul_nonneg (show 0 ≤ 1-a by grind) (show 0 ≤ 1-x by grind)
  grind

/-- The maximal possible witness deviation is 1-epsilon^2. -/
theorem feasibility_bound (e a b x d : Rat) (he : 0 ≤ e)
    (ha : e ≤ a) (hb : e ≤ b) (ha1 : a ≤ 1) (hb1 : b ≤ 1)
    (hx : x ≤ 1) (hd : a*b*x ≤ d) : x-d ≤ 1-e*e := by
  have ha0 : 0 ≤ a := by grind
  have hb0 : 0 ≤ b := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right ha hb0
  have h2 := Rat.mul_le_mul_of_nonneg_left hb he
  have h3 := Rat.mul_le_mul_of_nonneg_right ha1 hb0
  have h4 : 0 ≤ 1-a*b := by grind
  have h5 := Rat.mul_nonneg h4 (show 0 ≤ 1-x by grind)
  grind

/-- Strict irregularity at the boundary e=1/2 can be reached by an arbitrarily
small perturbation of the balanced binary block. -/
theorem half_boundary (s q tau d : Rat) (hs : 0 < s)
    (hq : q=1/2+s) (htau : tau*(1-q)^2=3*s^2)
    (hd : d=q^2+(1-q)^2*(1-tau)) :
    d=1/2-s^2 ∧ 1-d>1/2 := by
  have hpos := Rat.mul_pos hs hs
  grind

/-- Covariance for fixed-size sampling without replacement; c is the joint
inclusion probability and q the single-coordinate inclusion probability. -/
theorem balanced_covariance (d r q c : Rat) (hd : 0 < d)
    (hq : q*d=r) (hc : c*d*(d-1)=r*(r-1)) :
    (c-q*q)*(d-1) = -q*(1-q) := by
  have hh : ((c-q*q)*(d-1))*d = (-q*(1-q))*d := by grind
  have h1 : (c-q*q)*(d-1) ≤ -q*(1-q) := Rat.le_of_mul_le_mul_right (by grind) hd
  have h2 : -q*(1-q) ≤ (c-q*q)*(d-1) := Rat.le_of_mul_le_mul_right (by grind) hd
  grind

/-- Gram quadratic-form bound after clearing the d-1 denominator. -/
theorem balanced_gram (d normSq sumCoords : Rat) :
    d*normSq-sumCoords^2 ≤ d*normSq := by
  have h : 0 ≤ sumCoords*sumCoords := by
    by_cases h : 0 ≤ sumCoords
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -sumCoords := by grind
      have h'' := Rat.mul_nonneg h' h'
      grind
  grind

/-- Exact averaging over all independent fair sign choices, with shift s. -/
def signMoment : List Rat → Rat → Nat → Rat
  | [], s, n => s^n
  | a::xs, s, n => (signMoment xs (s+a) n + signMoment xs (s-a) n)/2

theorem sign_second (xs : List Rat) (s : Rat) :
    signMoment xs s 2 = s^2+powerSum xs 2 := by
  induction xs generalizing s with
  | nil => simp [signMoment,powerSum]; grind
  | cons a xs ih =>
    simp only [signMoment,ih,powerSum,List.map_cons,List.sum_cons]
    grind

theorem sign_fourth (xs : List Rat) (s : Rat) :
    signMoment xs s 4 = s^4+6*s^2*powerSum xs 2+
      3*(powerSum xs 2)^2-2*powerSum xs 4 := by
  induction xs generalizing s with
  | nil => simp [signMoment,powerSum]; grind
  | cons a xs ih =>
    simp only [signMoment,ih,powerSum,List.map_cons,List.sum_cons]
    grind

theorem powerSum_even_nonneg (xs : List Rat) : 0 ≤ powerSum xs 4 := by
  induction xs with
  | nil => simp [powerSum]
  | cons a xs ih =>
    have h : 0 ≤ a*a := by
      by_cases h : 0 ≤ a
      · exact Rat.mul_nonneg h h
      · have hn : 0 ≤ -a := by grind
        have hh := Rat.mul_nonneg hn hn
        grind
    have h' := Rat.mul_nonneg h h
    simp only [powerSum,List.map_cons,List.sum_cons] at ih ⊢
    grind

/-- The moment bound used in the elementary L1 Khintchine estimate. -/
theorem sign_fourth_bound (xs : List Rat) :
    signMoment xs 0 4 ≤ 3*(signMoment xs 0 2)^2 := by
  rw [sign_fourth, sign_second]
  have h := powerSum_even_nonneg xs
  grind

#print axioms young_tangent
#print axioms mul_pow
#print axioms pow_pos
#print axioms weighted_jensen
#print axioms holder_two
#print axioms witness_coeff
#print axioms holder_gain
#print axioms finite_power_mean
#print axioms cross_square
#print axioms sum_tangent
#print axioms high_epsilon_row
#print axioms feasibility_bound
#print axioms half_boundary
#print axioms balanced_covariance
#print axioms balanced_gram
#print axioms sign_second
#print axioms sign_fourth
#print axioms sign_fourth_bound
end Regularity109
