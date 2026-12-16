import Std
namespace KummerSections84
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Literal scaled coefficient recurrence: A_0=1 and A_(j+1)=A_j*(a^2+1)/(a^(j+1)+1).
def coeff (a : Rat) : Nat → Rat
 | 0 => 1
 | n+1 => coeff a n * (a*a+1)/(a^(n+1)+1)

def value (a t : Rat) (n : Nat) : Rat :=
  ((List.range (n+1)).map fun j => coeff a j * (-t)^j).foldl (· + ·) 0

def dsection (a t : Rat) (n : Nat) : Rat :=
  ((List.range n).map fun j => -((j+1 : Nat) : Rat) * coeff a (j+1) * (-t)^j).foldl (· + ·) 0

-- The one-sided Laurent-tail circle bound. This identity is exact in Q;
-- its coefficients in x=a-15/4 are all positive.
def circleGuard (a : Rat) : Rat :=
  (9*a^2+8)^2*(a^3+1)-4*(9*a^2)^2*(a^2+1)

theorem shifted_guard_identity (x : Rat) :
  circleGuard (x+15/4) =
  81*x^7+(7209/4)*x^6+(268389/16)*x^5+(5351373/64)*x^4+
  (60309139/256)*x^3+(365196411/1024)*x^2+(942315255/4096)*x+
  129161551/16384 := by
  unfold circleGuard
  grind
#print axioms shifted_guard_identity

theorem shifted_guard_positive (x : Rat) (hx : 0 ≤ x) :
  0 < circleGuard (x+15/4) := by
  rw [shifted_guard_identity]
  have hx2 : 0 ≤ x*x := Rat.mul_nonneg hx hx
  have hx3 : 0 ≤ x*x*x := Rat.mul_nonneg hx2 hx
  have hx4 : 0 ≤ x*x*x*x := Rat.mul_nonneg hx3 hx
  have hx5 : 0 ≤ x*x*x*x*x := Rat.mul_nonneg hx4 hx
  have hx6 : 0 ≤ x*x*x*x*x*x := Rat.mul_nonneg hx5 hx
  have hx7 : 0 ≤ x*x*x*x*x*x*x := Rat.mul_nonneg hx6 hx
  have h2 : 0 ≤ (365196411/1024:Rat)*(x*x) := Rat.mul_nonneg (by decide +kernel) hx2
  have h3 : 0 ≤ (60309139/256:Rat)*(x*x*x) := Rat.mul_nonneg (by decide +kernel) hx3
  have h4 : 0 ≤ (5351373/64:Rat)*(x*x*x*x) := Rat.mul_nonneg (by decide +kernel) hx4
  have h5 : 0 ≤ (268389/16:Rat)*(x*x*x*x*x) := Rat.mul_nonneg (by decide +kernel) hx5
  have h6 : 0 ≤ (7209/4:Rat)*(x*x*x*x*x*x) := Rat.mul_nonneg (by decide +kernel) hx6
  have h7 : 0 ≤ (81:Rat)*(x*x*x*x*x*x*x) := Rat.mul_nonneg (by decide +kernel) hx7
  have h1 : 0 ≤ (942315255/4096:Rat)*x := Rat.mul_nonneg (by decide +kernel) hx
  grind
#print axioms shifted_guard_positive

-- L_j >= j/5 follows from 9j(j+1)-3-40j >= 4j.
theorem derivative_weight (j : Nat) (hj : 4 ≤ j) :
  35*j+3 ≤ 9*j*j := by
  have h := Nat.mul_le_mul_right (9*j) hj
  have he : 4*(9*j) = 36*j := by omega
  have he2 : j*(9*j) = 9*j*j := by rw [Nat.mul_comm j (9*j)]
  rw [he, he2] at h
  omega
#print axioms derivative_weight

theorem ratio_weight (j : Nat) (hj : 4 ≤ j) :
  j+5*(j+1) ≤ 8*j := by omega
#print axioms ratio_weight

-- Explicit scalar comparison for the alternating derivative terms:
-- if L>=j/5, L_next<=L+j+1, 0<=L_next, and 0<=R<=1/40,
-- then L_next * R <= L/5.  No numerical estimates of an infinite tail.
theorem derivative_pair (j L Lnext R : Rat)
    (hj : 4 ≤ j) (hL : j ≤ 5*L)
    (hLn : 0 ≤ Lnext) (hinc : Lnext ≤ L+j+1)
    (_hr : 0 ≤ R) (hr40 : R ≤ 1/40) :
    Lnext*R ≤ L/5 := by
  have hL0 : 0 ≤ L := by grind
  have hj1 : j+1 ≤ 7*L := by grind
  have hn8 : Lnext ≤ 8*L := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hr40 hLn
  grind
#print axioms derivative_pair

-- Direct first circle comparison |Q|^2-1=2B(x+1)(2x+B-1).
theorem quadratic_circle (B x : Rat) (hB : 3 ≤ B) (hlo : -1 ≤ x) (_hhi : x ≤ 1) :
  1 ≤ 1+2*B^2+2*B*(1+B)*x+2*B*(2*x^2-1) := by
  have h1 : 0 ≤ 2*B := by grind
  have h2 : 0 ≤ x+1 := by grind
  have h3 : 0 ≤ 2*x+B-1 := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg h1 h2) h3
  grind
#print axioms quadratic_circle

-- Quantitative derivative guard on the common threshold interval.
theorem scalar_guards :
  (11/4:Rat)*(241/16)*(1/16)/(125*169) > 1/10000 ∧
  (241/225:Rat)*(4/15)^3 < 1/40 ∧
  (241/225:Rat)*(4/15)^2 < 1/12 ∧
  (241/76:Rat)*2-6-5/114 = 17/57 ∧
  (49/1710:Rat)-(163/1140)^2 > 0 ∧
  (17/5:Rat) < 4 ∧
  (5/9:Rat)/9 < 1/10 ∧
  (7/2:Rat) > (9/5)^2 := by decide +kernel
#print axioms scalar_guards

def bad : Rat := 391719/100000
def lo : Rat := 3964228020707802795955864863312/10^30
def hi : Rat := 3964228020707802795955864863313/10^30
def u : Rat := 664701939006832196531427218343808/10^33

-- Independent recurrence and derivative at nonzero and zero t (no division by t).
theorem bad_lower :
  value bad (2/3) 15 - 2*(dsection bad (2/3) 15)^2 > 9/1000 := by decide +kernel
#print axioms bad_lower

theorem lower_endpoint : value lo u 15 - 2*(dsection lo u 15)^2 > 0 := by decide +kernel
#print axioms lower_endpoint

theorem upper_endpoint : value hi u 16 < 0 := by decide +kernel
#print axioms upper_endpoint

theorem four_upper : value 4 (2/3) 4 < 0 := by decide +kernel
#print axioms four_upper

theorem tangent_positive (v d x : Rat) (h : 2*d*d < v) : 0 < v+d*x+x*x/8 := by
  have hs : 0 ≤ (x+4*d)*(x+4*d) := by
    by_cases hz : 0 ≤ x+4*d
    · exact Rat.mul_nonneg hz hz
    · have hneg : 0 ≤ -(x+4*d) := by grind
      have := Rat.mul_nonneg hneg hneg
      grind
  grind
#print axioms tangent_positive
end KummerSections84
