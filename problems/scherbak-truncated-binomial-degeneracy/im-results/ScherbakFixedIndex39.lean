import Std

namespace ScherbakFixedIndex39

-- The finite loss product used in the coefficient-annulus proof.
theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht : 0 ≤ xs.sum := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    grind

theorem prod_ge_one_sub_sum (xs : List Rat)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) :
    1 - xs.sum ≤ (xs.map (fun x => 1-x)).prod := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ 1 := fun y hy => h y (by simp [hy])
    have hs : 0 ≤ xs.sum := sum_nonneg xs (fun y hy => (ht y hy).1)
    have hpos : 0 ≤ 1-x := by grind
    have hi := ih ht
    have hm := Rat.mul_le_mul_of_nonneg_left hi hpos
    have hcross : 0 ≤ x * xs.sum := Rat.mul_nonneg hx.1 hs
    have he : (1-x)*(1-xs.sum) = 1-(x+xs.sum)+x*xs.sum := by grind
    simp only [List.sum_cons, List.map_cons, List.prod_cons]
    grind

-- (b-j)/(b-1) < 1-j/(2b), the strict coefficient-loss margin.
theorem ratio_margin (b j : Int) (hb : 0 < b) (hj : 2 ≤ j) :
    2*b*(b-j) < (2*b-j)*(b-1) := by
  have hz : 0 ≤ b*(j-2) := Int.mul_nonneg (by omega) (by omega)
  have he : (2*b-j)*(b-1) - 2*b*(b-j) = b*(j-2)+j := by grind
  omega

-- If A=a(h+1)/(b+h-a+1)>1, then h>b/(2a).
theorem large_h_clear (a b h : Rat) (hb : 4*a ≤ b)
    (hh : 0 < h) (hA : b+h-a+1 < a*(h+1)) : b < 2*a*h := by
  grind

-- For the least m with m(m+1)>8A, when m>=4 the minimality
-- inequality m(m-1)<=8A bounds K(K+1)/2 by 30A, K=2m+1.
theorem triangular_margin (m : Int) (hm : 4 ≤ m) :
    8*(2*m+1)*(m+1) ≤ 30*m*(m-1) := by
  have hp : 0 ≤ 2*(m-4)*(7*m+1) := Int.mul_nonneg (by omega) (by omega)
  have he : 30*m*(m-1)-8*(2*m+1)*(m+1) = 2*(m-4)*(7*m+1) := by grind
  omega

theorem triangular_small (A : Rat) (hA : 1 < A) : 28 < 30*A := by grind

-- Uniform b>=24a² implies b>=72a.  Prefix losses sum to <1/2
-- if s<=30A and A*lambda<16a/(15b).
theorem prefix_budget (a b A lam s : Rat) (ha : 3 ≤ a)
    (hb : 24*a*a ≤ b) (hl : 0 ≤ lam)
    (hAl : 15*b*A*lam < 16*a) (hs : s ≤ 30*A) : 2*lam*s < 1 := by
  have ha0 : 0 ≤ a := by grind
  have haa := Rat.mul_le_mul_of_nonneg_left ha ha0
  have he0 : a*3 = 3*a := by grind
  have hb72 : 72*a ≤ b := by grind
  have hb0 : 0 ≤ b := by grind
  have hls := Rat.mul_le_mul_of_nonneg_left hs hl
  have hlb := Rat.mul_le_mul_of_nonneg_left hls hb0
  have he1 : b*(lam*(30*A)) = 2*(15*b*A*lam) := by grind
  by_cases hn : 2*lam*s < 1
  · exact hn
  · have hn' : 1 ≤ 2*lam*s := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_left hn' hb0
    have he2 : b*(2*lam*s) = 2*(b*(lam*s)) := by grind
    grind

-- The factor 74/71 bounds (1+1/h)n/(n-a+1) in the A>1 lane.
theorem prefix_factor_margin : (74:Nat)*15 < 16*71 := by decide

-- theta^2 * lambda < theta/b reduces to b(n+1)<(b+1)n.
theorem theta_cross (b h : Rat) (hh : 0 < h) :
    b*(b+h+1) < (b+1)*(b+h) := by grind

-- b>=216 makes J(1-s)/2 < 1/20; and sqrt(48)>69/10.
theorem tail_square (b : Int) (hb : 216 ≤ b) : 400 < 2*(b+1) := by omega
theorem sqrt_48_lower : (69:Nat)^2 < 48*100 := by decide
-- 1/72+1600/(37*69) < 2/3-1/72.
theorem beta_margin : (36:Nat)*1600 < 23*37*69 := by decide

-- c>=5 b(b-1)/(b-a) implies c>=5b, and the large-c exponential margin.
theorem last_cutoff_scale (a b : Int) (ha : 1 ≤ a) (hb : 0 ≤ b) :
    b*(b-a) ≤ b*(b-1) := by
  exact Int.mul_le_mul_of_nonneg_left (by omega) hb

theorem last_exponential_margin : 6*(11:Nat)^24 < 12^24 := by decide

#print axioms sum_nonneg
#print axioms prod_ge_one_sub_sum
#print axioms ratio_margin
#print axioms large_h_clear
#print axioms triangular_margin
#print axioms triangular_small
#print axioms prefix_budget
#print axioms prefix_factor_margin
#print axioms theta_cross
#print axioms tail_square
#print axioms sqrt_48_lower
#print axioms beta_margin
#print axioms last_cutoff_scale
#print axioms last_exponential_margin

end ScherbakFixedIndex39
