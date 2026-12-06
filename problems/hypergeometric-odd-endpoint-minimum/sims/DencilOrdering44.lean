import Std

/-! Supporting exact identities, abstract coefficient inequalities, and the
four finite base polynomials for all-degree normalized endpoint ordering.
The manuscript supplies the bridge from the generating functions and the
unbounded recurrence induction.  No external mathlib, sorry, native_decide. -/
namespace DencilOrdering44
set_option maxHeartbeats 1000000

-- Normalize the J recurrence with the alternating constant terms.
theorem odd_recur (n t J E O : Rat) (hn : 0 < n)
    (hJ : (n+3)*J = (1+2*t)*E+(n)*O) :
    (n+2)*J/2 = ((1+2*t)*((n+2)*E/2)+(n+2)*(n*O/2))/(n+3) := by grind

-- If A+B=(1+t)J, the two-step normalized increment is
-- (1+2t)B+n*t*J. G is g_{n+2}(t)/t.
theorem odd_increment_identity (n t A B G J : Rat)
    (_hn : 0 < n) (ht : 0 < 1+t)
    (h : A+B = (1+t)*J) (hg : (n+2)*G = 2*t*B+n*A) :
    ((n+2)*(1+2*t)*(B+G)-n*(A+B))/(2*(1+t)) =
      (1+2*t)*B+n*t*J := by grind

-- Recurrence for the normalized difference A_n/t.
theorem difference_recur (n t O E A : Rat) (hn : 0 < n)
    (h : (1+2*t)*E-O = n/(n+1)*A) :
    (1+2*t)*((1+2*t)*O+(n-1)*E)/n-O =
      4*t*(1+t)*O/n+(n-1)/(n+1)*A := by grind

theorem difference_const_bound (n z : Rat) (hn : 1 ≤ n) (hz : z ≤ 4) :
    4/n+(n-1)/(n+1)*z ≤ 4 := by
  by_cases h : n = 1
  · subst n; grind
  · have hn0 : 0 < n := by grind
    have hn1 : 0 < n+1 := by grind
    have hnon : 0 ≤ (n-1)/(n+1) := Rat.le_of_lt ((Rat.lt_div_iff hn1).2 (by grind))
    have h1 := Rat.mul_le_mul_of_nonneg_left hz hnon
    have h2 : 4/n+(n-1)/(n+1)*4-4 = -4*(n-1)/(n*(n+1)) := by grind
    have hd := Rat.mul_pos hn0 hn1
    have h3 : -4*(n-1)/(n*(n+1)) < 0 := (Rat.div_lt_iff hd).2 (by grind)
    grind

-- D_n residual times (n+1)^2/n grows under its positive recurrence.
theorem residual_scale_gain (n : Rat) (hn : 1 ≤ n) :
    (n+3)/(n+2)*((n+1)+4/(n+2))-(n+1)^2/n =
      2*(n^2+3*n-2)/(n*(n+2)^2) ∧
    0 < 2*(n^2+3*n-2)/(n*(n+2)^2) := by
  have hn0 : 0 < n := by grind
  constructor
  · grind
  · have hn2 : 0 < n+2 := by grind
    have hn_sq := Rat.mul_nonneg (Rat.le_of_lt hn0) (Rat.le_of_lt hn0)
    have hp : 0 < n^2+3*n-2 := by grind
    have hd : 0 < n*(n+2)^2 := by
      have hm := Rat.mul_pos hn0 (Rat.mul_pos hn2 hn2)
      grind
    apply (Rat.lt_div_iff hd).2
    grind

-- The growth of nJ_n covers a possible decrease of n*B_n/(n+1).
theorem B_weight_gain (n : Rat) (hn : 1 ≤ n) :
    2/(n+3)-n/(n+1)+(n+2)*(n+1)/(n+3)^2 =
      4*(n+2)/((n+1)*(n+3)^2) ∧
    0 < 4*(n+2)/((n+1)*(n+3)^2) := by
  constructor
  · grind
  · have hn1 : 0 < n+1 := by grind
    have hn3 : 0 < n+3 := by grind
    have hd : 0 < (n+1)*(n+3)^2 := by
      have hm := Rat.mul_pos hn1 (Rat.mul_pos hn3 hn3)
      grind
    apply (Rat.lt_div_iff hd).2
    grind

theorem first_coefficient_budget (n : Rat) (hn : 7 ≤ n) :
    (2*n+3)/((n+1)*(n+2))+4/(n+3) < 1 := by
  have h1 : (2*n+3)/((n+1)*(n+2)) = 1/(n+1)+1/(n+2) := by grind
  have h8 : 1/(n+1) < 1/7 := by
    apply (Rat.div_lt_iff (by grind : 0 < n+1)).2
    grind
  have h9 : 1/(n+2) < 1/8 := by
    apply (Rat.div_lt_iff (by grind : 0 < n+2)).2
    grind
  have h10 : 4/(n+3) < 1/2 := by
    apply (Rat.div_lt_iff (by grind : 0 < n+3)).2
    grind
  grind

theorem ratio_margin_nine : (11593:Rat)/2520+1 < 173/27 := by decide +kernel

-- Generic coefficient-level sign step for the first summand.
abbrev Coeff := Nat → Rat
def Ratio (q : Coeff) (r : Rat) : Prop := ∀ k, q (k+1) ≤ r*q k

theorem positive_higher_coefficient (p q : Coeff) (old new r : Rat)
    (hstep : old < new) (hmargin : r < new) (hq : Ratio q r)
    (k : Nat) (hp : 0 ≤ p (k+1)) (hprev : 0 < q k) :
    0 < (new-old)*p (k+1)-q (k+1)+new*q k := by
  have h1 := Rat.mul_lt_mul_of_pos_right hmargin hprev
  have h2 := hq k
  have h3 := Rat.mul_nonneg (show 0 ≤ new-old by grind) hp
  grind

theorem positive_first_coefficient (q0 old new : Rat)
    (hq : q0 < 1) (hstep : 1 < new-old) : 0 < new-old-q0 := by grind

-- Weighted-mean argument for normalized C and its increment.
theorem weighted_average_strict (s u z i : Rat) (hs : 0 < s) (hu : 0 < u)
    (h : z < i) : z < (s*z+u*i)/(s+u) ∧ (s*z+u*i)/(s+u) < i := by
  have hsu : 0 < s+u := by grind
  constructor
  · apply (Rat.lt_div_iff hsu).2
    have h' := Rat.mul_lt_mul_of_pos_left h hu
    grind
  · apply (Rat.div_lt_iff hsu).2
    have h' := Rat.mul_lt_mul_of_pos_left h hs
    grind

-- Literal polynomial arithmetic on lists, coefficients low-to-high.
-- These are executable exact rational operations used only for the finite
-- starting cases 3, 5, 7, 9.  Check cross-multiplied normalization itself.
abbrev P := List Rat
def add : P → P → P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def scale (s : Rat) (p : P) : P := p.map (fun x => s*x)
def sub (p q : P) : P := add p (scale (-1) q)
def mul : P → P → P
  | [], _ => []
  | a::p, q => add (scale a q) (0::mul p q)
def trim (p : P) : P := (p.reverse.dropWhile (· == 0)).reverse

def G (a : P) : Nat → P
  | 0 => [1]
  | 1 => scale 2 a
  | n+2 => scale (1/((n:Rat)+2)) (add (scale 2 (mul a (G a (n+1)))) (scale (n:Rat) (G a n)))

def H : Nat → P
  | 0 => [1]
  | n+1 => scale (1/((n:Rat)+1)) (mul [(n:Rat)+1,1] (H n))

def raw (n : Nat) : P :=
  let a := [1,1]
  let U := G a n
  let V := scale ((n:Rat)-1) (G a (n-1))
  let n2 := (n:Rat)^2
  sub (sub (sub (scale n2 (mul U U)) (scale 2 (mul a (mul U V)))) (mul V V))
    (scale 2 (mul (H n) (sub (scale n2 U) (mul [(n:Rat)+1,1] V))))

def C3 : P := [-2/3,4,8/3]
def C5 : P := [-13/15,473/90,529/90,13/3,53/15,71/45,13/45]
def C7 : P := [-101/105,9409/1575,159853/18900,43663/4725,177083/18900,8209/1350,12553/4725,4232/4725,757/3150,199/4725,4/945]
def C9 : P := [-641/630,1712497/264600,601393/56700,134363303/9525600,466696043/28576800,122343673/9525600,212045129/28576800,16417841/4762800,3707273/2857680,1827383/4762800,1293431/14288400,16031/952560,35951/14288400,1207/4762800,251/14288400]

def norm_factor : P := [0,1,3,3,1]

theorem exact_base_normalizations :
    trim (raw 3) = trim (mul norm_factor C3) ∧
    trim (raw 5) = trim (mul norm_factor C5) ∧
    trim (raw 7) = trim (mul norm_factor C7) ∧
    trim (raw 9) = trim (mul norm_factor C9) := by decide +kernel

def I3 : P := trim (scale 5 (sub C5 C3))
def I5 : P := trim (scale (21/2) (sub C7 C5))
def I7 : P := trim (scale 18 (sub C9 C7))
def strictTail (p : P) : Bool := p.head? == some 0 && p.tail.all (0 < ·)

theorem exact_base_ordering :
    strictTail (sub I3 (scale (3/2) C3)) = true ∧
    strictTail (sub I5 I3) = true ∧
    strictTail (sub I7 I5) = true ∧
    I3.length = 7 ∧ I5.length = 11 ∧ I7.length = 15 := by decide +kernel

#print axioms odd_recur
#print axioms odd_increment_identity
#print axioms difference_recur
#print axioms difference_const_bound
#print axioms residual_scale_gain
#print axioms B_weight_gain
#print axioms first_coefficient_budget
#print axioms ratio_margin_nine
#print axioms positive_higher_coefficient
#print axioms positive_first_coefficient
#print axioms weighted_average_strict
#print axioms exact_base_normalizations
#print axioms exact_base_ordering
end DencilOrdering44
