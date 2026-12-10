import Std
set_option maxHeartbeats 1000000
namespace NBQuarticAll47

-- The R_i derivative of the class charge is negative: L >= 2 and
-- (T-R_i) >= L+1/2 give 1/2*(L+1/2)^2 > 11*L/10.
theorem class_derivative (L : Int) (h : 2 ≤ L) :
  0 < 20*L^2 - 24*L + 5 := by
  let x := L-2
  have hx : 0 ≤ x := by omega
  have hxx : 0 ≤ x*x := Int.mul_nonneg hx hx
  have e : 20*L^2-24*L+5 = 20*(x*x)+56*x+37 := by dsimp [x]; grind
  rw [e]
  omega

-- For r>=4 the simple difference bound for g is enough.
theorem large_class_discount (r : Int) (h : 4 ≤ r) :
  11100 ≤ 3510*r := by omega

-- Finite smaller classes; alpha is the average shorting lower bound.
def classCharge (r j : Nat) : Rat :=
  let a : Rat := 1/2+(j:Rat)/(6*(r:Rat))
  (r:Rat)/4-(j:Rat)/12+((7/12)*a-19/15)/(1+a)+1/((r:Rat)*(1+a)^2)

def targetCharge (r j : Nat) : Rat :=
  ((r:Rat)-1)/4-8/45-(j:Rat)/25

theorem small_class_discounts (r j : Nat) (hr : 2 ≤ r ∧ r ≤ 3) (hj : j ≤ r) :
    classCharge r j ≤ targetCharge r j := by
  have h : r=2 ∨ r=3 := by omega
  rcases h with h | h <;> subst r
  · have h : j=0 ∨ j=1 ∨ j=2 := by omega
    rcases h with h|h|h <;> subst j <;> decide +kernel
  · have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases h with h|h|h|h <;> subst j <;> decide +kernel

-- Concave quadratic scalar identity, used for the chord and virtual-length
-- endpoint relaxation. The graph-to-polynomial bridge remains analytic.
theorem chord_identity (a b z : Rat) :
    ((1-z)*a+z*b)^2 + z*(1-z)*(a-b)^2 = (1-z)*a^2+z*b^2 := by
  grind

theorem long_path_ge3 (l : Int) (h : 3 ≤ l) : 50 ≤ 17*l := by omega

def D (l x : Rat) : Rat := 11*x/10-1/2-x^2/l+l*(1-x)/2

theorem long_path_endpoints :
    (13:Rat)/50 ≤ D 2 0 ∧ (13:Rat)/50 ≤ D 2 (4/5) ∧
    (101:Rat)/245 ≤ D 3 0 ∧ D 3 (6/7) = (101:Rat)/245 := by decide +kernel

-- Menger's two-disjoint-alternative-path estimate for a unit edge in a
-- leaf core gives a lower chord gap of 2/(t+1)*((t-8)/5+45/(4t+43)).
def leafBasic (t : Nat) : Rat :=
  (37:Rat)*(t:Rat)/980-1/4+2/((t:Rat)+1)*(((t:Rat)-8)/5+45/(4*(t:Rat)+43))

theorem leaf_t11_t12 :
    (17:Rat)/50 ≤ leafBasic 11 ∧ (17:Rat)/50 ≤ leafBasic 12 := by decide +kernel

theorem leaf_t13_tail (t : Int) (h : 13 ≤ t) :
    5*(t+1) ≤ 14*(t-8) := by omega

theorem leaf_t13_constant :
    (17:Rat)/50 ≤ (37:Rat)*13/980-1/4+1/7 := by decide +kernel

theorem leaf_k3 (t k : Int) (ht : 2 ≤ t) (hk : 3 ≤ k) :
    0 ≤ 185*t+550*k-2009 := by omega

theorem leaf_k2_twolong :
    (21:Rat)/50 ≤ (37:Rat)*2/980+(11:Rat)*2/98+2*(13:Rat)/50-1/4 := by decide +kernel

theorem leaf_k2_one_long :
    (21:Rat)/50 ≤ (37:Rat)*2/980+(11:Rat)*2/98+(101:Rat)/245-1/4 := by decide +kernel

theorem leaf_k1_large :
    (21:Rat)/50 ≤ (37:Rat)*8/980+(11:Rat)/98+(13:Rat)/50-1/4 := by decide +kernel

-- Minima from the complete exact enumeration (not an independent formal
-- graph census). Each recorded rational minimum exceeds its threshold.
def min0 : List Rat := [30551/88445,29507/53900,205011/259210,2049433/2116800,732423742/608760075,2897233/2116800]
def min1 : List Rat := [341923/705600,1379239/1944075,624523/705600,2769619/2484300]
theorem finite_leaf_minima :
    min0.all (fun x => decide ((17:Rat)/50 ≤ x)) = true ∧
    min1.all (fun x => decide ((21:Rat)/50 ≤ x)) = true := by decide +kernel

-- These coefficients clear the exact rational internal core inequality;
-- t=2,p=2,k=0 is impossible by simplicity and is not included.
theorem internal_linear (t k p : Int) (ht : 2 ≤ t) (hk : 0 ≤ k)
    (hp : 2 ≤ p) (h : 3 ≤ p ∨ 3 ≤ t ∨ 1 ≤ k) :
    0 ≤ 1224*t + 4509*k + 7840*p - 18865 := by omega

-- Large leaf cores have sufficient linear reserve even without D.
theorem leaf_linear (t k : Int) (_ht : 0 ≤ t) (hk : 0 ≤ k) (hs : 20 ≤ t+k) :
    0 ≤ 136*t + 501*k - 1225 := by omega

theorem small_leaf_linear (s : Int) (hs : 0 ≤ s ∧ s ≤ 20) : 0 ≤ 34-s := by omega

-- Exact global reserve after the class charges and affine constants.
theorem global_reserves :
    (1163:Rat)/980-77/180 = 3347/4410 ∧
    (17:Rat)/50+21/50-3347/4410 = 23/22050 ∧
    2*(17:Rat)/50+11/98-3347/4410 = 367/11025 ∧
    3*(151:Rat)/500000 ≤ 23/22050 ∧
    (3347:Rat)/4410 ≤ 152/200 := by decide +kernel

theorem uniform_margin_tail (s : Int) (hs : 152 ≤ s) :
    3*200*(s-1) ≤ 500000*s := by omega

end NBQuarticAll47
#print axioms NBQuarticAll47.class_derivative
#print axioms NBQuarticAll47.large_class_discount
#print axioms NBQuarticAll47.small_class_discounts
#print axioms NBQuarticAll47.chord_identity
#print axioms NBQuarticAll47.long_path_ge3
#print axioms NBQuarticAll47.long_path_endpoints
#print axioms NBQuarticAll47.leaf_t11_t12
#print axioms NBQuarticAll47.leaf_t13_tail
#print axioms NBQuarticAll47.leaf_t13_constant
#print axioms NBQuarticAll47.leaf_k3
#print axioms NBQuarticAll47.leaf_k2_twolong
#print axioms NBQuarticAll47.leaf_k2_one_long
#print axioms NBQuarticAll47.leaf_k1_large
#print axioms NBQuarticAll47.finite_leaf_minima
#print axioms NBQuarticAll47.internal_linear
#print axioms NBQuarticAll47.leaf_linear
#print axioms NBQuarticAll47.small_leaf_linear
#print axioms NBQuarticAll47.global_reserves
#print axioms NBQuarticAll47.uniform_margin_tail
