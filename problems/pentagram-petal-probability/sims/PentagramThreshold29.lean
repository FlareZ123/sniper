import Std

set_option autoImplicit false
namespace PentagramThreshold29

def prod (a b q : Rat) : Rat := (1+a*q)*(1+b*q)*(1+b*q)
def rootPoly (a b l q : Rat) : Rat := l*a*q*prod a b q-(a+q)

theorem prod_nonneg (a b q : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (hq : 0 ≤ q) :
    0 ≤ prod a b q := by
  have ha' := Rat.mul_nonneg ha hq
  have hb' := Rat.mul_nonneg hb hq
  have hA : 0 ≤ 1+a*q := by grind
  have hB : 0 ≤ 1+b*q := by grind
  exact Rat.mul_nonneg (Rat.mul_nonneg hA hB) hB

theorem prod_mono (a b q A B Q : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hq : 0 ≤ q)
    (hA : a ≤ A) (hB : b ≤ B) (hQ : q ≤ Q) :
    prod a b q ≤ prod A B Q := by
  have hA0 : 0 ≤ A := Rat.le_trans ha hA
  have hB0 : 0 ≤ B := Rat.le_trans hb hB
  have hQ0 : 0 ≤ Q := Rat.le_trans hq hQ
  have h1 := Rat.mul_le_mul_of_nonneg_right hA hq
  have h2 := Rat.mul_le_mul_of_nonneg_left hQ hA0
  have h3 := Rat.mul_le_mul_of_nonneg_right hB hq
  have h4 := Rat.mul_le_mul_of_nonneg_left hQ hB0
  have hX : 1+a*q ≤ 1+A*Q := by grind
  have hY : 1+b*q ≤ 1+B*Q := by grind
  have hx0 : 0 ≤ 1+a*q := by have := Rat.mul_nonneg ha hq; grind
  have hy0 : 0 ≤ 1+b*q := by have := Rat.mul_nonneg hb hq; grind
  have hX0 : 0 ≤ 1+A*Q := Rat.le_trans hx0 hX
  have hY0 : 0 ≤ 1+B*Q := Rat.le_trans hy0 hY
  have h5 := Rat.mul_le_mul_of_nonneg_right hX hy0
  have h6 := Rat.mul_le_mul_of_nonneg_left hY hX0
  have h7 : (1+a*q)*(1+b*q) ≤ (1+A*Q)*(1+B*Q) := Rat.le_trans h5 h6
  have h8 := Rat.mul_le_mul_of_nonneg_right h7 hy0
  have h9 := Rat.mul_le_mul_of_nonneg_left hY (Rat.mul_nonneg hX0 hY0)
  exact Rat.le_trans h8 h9

theorem root_cross_identity (a b l q Q : Rat) :
    q*rootPoly a b l Q-Q*rootPoly a b l q =
      a*(Q-q)+l*a*q*Q*(prod a b Q-prod a b q) := by
  unfold rootPoly
  grind

-- A positive q at which the cross-multiplied ratio is at least 1
-- is followed only by points where it is strictly greater than 1.
theorem root_sign_strict (a b l q Q : Rat)
    (ha : 0 < a) (hb : 0 ≤ b) (hl : 0 ≤ l)
    (hq : 0 < q) (hQ : q < Q) (hF : 0 ≤ rootPoly a b l q) :
    0 < rootPoly a b l Q := by
  have ha0 := Rat.le_of_lt ha
  have hq0 := Rat.le_of_lt hq
  have hQp : 0 < Q := by grind
  have hQ0 := Rat.le_of_lt hQp
  have hprod := prod_mono a b q a b Q ha0 hb hq0 Rat.le_refl Rat.le_refl (Rat.le_of_lt hQ)
  have hpd : 0 ≤ prod a b Q-prod a b q := by grind
  have ht := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hl ha0) hq0) hQ0) hpd
  have hpos := Rat.mul_pos ha (show 0 < Q-q by grind)
  have hprod2 := Rat.mul_nonneg hQ0 hF
  have hcross := root_cross_identity a b l q Q
  have hres : 0 < q*rootPoly a b l Q := by grind
  by_cases hn : 0 < rootPoly a b l Q
  · exact hn
  · have hnot : rootPoly a b l Q ≤ 0 := Rat.not_lt.mp hn
    have hmul := Rat.mul_le_mul_of_nonneg_left hnot hq0
    grind

-- Raising any of the three parameters cannot move a positive sign to negative.
theorem parameter_cross_identity (a b l A B L q : Rat) :
    a*rootPoly A B L q-A*rootPoly a b l q =
      a*A*q*(L*prod A B q-l*prod a b q)+q*(A-a) := by
  unfold rootPoly
  grind

theorem parameter_sign_mono (a b l A B L q : Rat)
    (ha : 0 < a) (hb : 0 ≤ b) (hl : 0 ≤ l) (hq : 0 ≤ q)
    (hA : a ≤ A) (hB : b ≤ B) (hL : l ≤ L)
    (hF : 0 ≤ rootPoly a b l q) : 0 ≤ rootPoly A B L q := by
  have ha0 := Rat.le_of_lt ha
  have hA0 := Rat.le_trans ha0 hA
  have hB0 := Rat.le_trans hb hB
  have hL0 := Rat.le_trans hl hL
  have hp := prod_mono a b q A B q ha0 hb hq hA hB Rat.le_refl
  have hp0 := prod_nonneg a b q ha0 hb hq
  have h1 := Rat.mul_le_mul_of_nonneg_right hL hp0
  have h2 := Rat.mul_le_mul_of_nonneg_left hp hL0
  have hd : 0 ≤ L*prod A B q-l*prod a b q := by grind
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg ha0 hA0) hq) hd
  have h4 := Rat.mul_nonneg hq (show 0 ≤ A-a by grind)
  have h5 := Rat.mul_nonneg hA0 hF
  have h := parameter_cross_identity a b l A B L q
  have hs : 0 ≤ a*rootPoly A B L q := by grind
  by_cases hn : 0 ≤ rootPoly A B L q
  · exact hn
  · have hneg : rootPoly A B L q < 0 := Rat.not_le.mp hn
    have hmul := Rat.mul_lt_mul_of_pos_left hneg ha
    grind

-- cos(b)^2 - (1-alpha-alpha*cos(A))^2, given sin(b)=alpha*sin(A).
theorem cosine_comparison_identity (a c cb : Rat)
    (hc : cb*cb = 1-a*a*(1-c*c)) :
    cb*cb-(1-a-a*c)*(1-a-a*c)=2*a*(1+c)*(1-a) := by grind

theorem small_alpha_cosine (a c cb : Rat)
    (ha : 0 ≤ a) (ha' : a ≤ 1/2) (hc : -1 ≤ c) (_hc' : c ≤ 1)
    (hcb : 0 ≤ cb) (hs : cb*cb = 1-a*a*(1-c*c)) :
    1-a ≤ cb+a*c := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 2*a by grind) (show 0 ≤ 1+c by grind)
  have h2 := Rat.mul_nonneg h1 (show 0 ≤ 1-a by grind)
  have hid := cosine_comparison_identity a c cb hs
  have hsq : (1-a-a*c)*(1-a-a*c) ≤ cb*cb := by grind
  by_cases hn : 1-a-a*c ≤ cb
  · grind
  · have hlt : cb < 1-a-a*c := Rat.not_le.mp hn
    have hr : 0 < 1-a-a*c := by grind
    have hm := Rat.mul_lt_mul_of_pos_right hlt hr
    have hm2 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hlt) hcb
    grind

theorem small_alpha_fourth (a : Rat) (ha : 0 ≤ a) (ha' : a ≤ 1/2) :
    4*a*a*a*a ≤ (1-a)*(1-a) := by
  have h := Rat.mul_le_mul_of_nonneg_left (show 2*a ≤ 1 by grind) ha
  have h2 : 2*a*a ≤ 1-a := by grind
  have hpos : 0 ≤ 2*a*a := Rat.mul_nonneg (show 0 ≤ 2*a by grind) ha
  have hm := Rat.mul_le_mul_of_nonneg_right h2 hpos
  have hm2 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 ≤ 1-a by grind)
  grind

-- First two terms of log elasticity, put over a common denominator.
def pairNum (a q : Rat) : Rat := a*(1+2*a*q+q*q)
def pairDen (a q : Rat) : Rat := (a+q)*(1+a*q)
theorem pair_gap_identity (a q : Rat) :
    3*pairNum a q-2*pairDen a q =
       (a-1/2)*(1+q*q)+(4*a*a-1)*q+(q-1)*(q-1)/2 := by
  unfold pairNum pairDen
  grind

theorem large_alpha_two_thirds (a q : Rat)
    (ha : 1/2 ≤ a) (hq : 0 ≤ q) : 2*pairDen a q ≤ 3*pairNum a q := by
  have hsq := Rat.mul_nonneg hq hq
  have h1 := Rat.mul_nonneg (show 0 ≤ a-1/2 by grind) (show 0 ≤ 1+q*q by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ 2*a-1 by grind) (show 0 ≤ 2*a+1 by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ 4*a*a-1 by grind) hq
  have h4 : 0 ≤ (q-1)*(q-1) := by
    by_cases h : 0 ≤ q-1
    · exact Rat.mul_nonneg h h
    · have hp : 0 ≤ 1-q := by grind
      have hm := Rat.mul_nonneg hp hp
      grind
  have he := pair_gap_identity a q
  grind

-- The complement-of-product union bound is sharp enough in the other case.
theorem union_bound (x y : Rat) (hx : 0 ≤ x) (hx' : x ≤ 1) (hy : 0 ≤ y) :
    1-(1-x)*(1-y)*(1-y) ≤ x+2*y := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 2*x by grind) hy
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ 1-x by grind) hy) hy
  grind

theorem near_root_prod_three (a q l P R : Rat)
    (ha : 0 < a) (hq : 0 < q) (hR : 3/4 ≤ R)
    (hP : 0 ≤ P) (hsmall : l*a ≤ 1/4)
    (he : R*(a+q)=l*a*q*P) : 3 ≤ P := by
  have hq0 := Rat.le_of_lt hq
  have ha0 := Rat.le_of_lt ha
  have h1 := Rat.mul_le_mul_of_nonneg_right hR (show 0 ≤ a+q by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right hsmall (Rat.mul_nonneg hq0 hP)
  have h3 : 3*q ≤ q*P := by grind
  exact Rat.le_of_mul_le_mul_left (show q*3 ≤ q*P by grind) hq

-- Coefficient identity for the Hermite Peano remainder of two-point Gauss.
-- On [-h/2,h/2], integral (x^2-h^2/12)^2 = h^5/180.
theorem gauss_kernel_integral (h : Rat) :
    h*h*h*h*h/80 - 2*(h*h/12)*(h*h*h/12) + (h*h/12)*(h*h/12)*h =
      h*h*h*h*h/180 := by grind

-- Exact lower/upper dyadic certificate decision (author's fresh CI replay).
theorem ci_strict_upper : (576449221468819254 : Nat) < 2^59 := by decide

-- Finite polynomial identities underlying the height-ratio area formula.
theorem petal_cross (a c e ab de ad be p1 p2 : Rat)
    (h1 : p1 = ab*be) (h2 : p2 = ad*de) :
    (2*ab*c*de)*(a*e)*(a*e)*(ad*be) =
      (2*c*a*a*e*e)*p1*p2 := by grind

-- A second rational check of the binary64 constant assumptions, including
-- Machin's alternating series enclosures. The analytic alternating-series
-- argument and arctangent identity are outside this rational model.
-- Unreduced signed fractions with integer-only operations: exact evaluation
-- avoids using a native decision procedure or any extra kernel axiom.
structure Q where
  num : Int
  den : Nat

def qAdd (a b : Q) : Q := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def qNeg (a : Q) : Q := ⟨-a.num,a.den⟩
def qSub (a b : Q) : Q := qAdd a (qNeg b)
def qScale (a : Q) (m : Int) : Q := ⟨m*a.num,a.den⟩
def qLT (a b : Q) : Prop := a.num*b.den < b.num*a.den
instance (a b : Q) : Decidable (qLT a b) := inferInstanceAs (Decidable (_ < _ : Prop))

def atanLower (d : Nat) : Q :=
  (List.range 32).foldl (fun s i =>
    qAdd s ⟨if i % 2 = 0 then 1 else -1, d^(2*i+1)*(2*i+1)⟩) ⟨0,1⟩
def atanUpper (d : Nat) : Q := qAdd (atanLower d) ⟨1,d^65*65⟩
def piLower : Q := qSub (qScale (atanLower 5) 16) (qScale (atanUpper 239) 4)
def piUpper : Q := qSub (qScale (atanUpper 5) 16) (qScale (atanLower 239) 4)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem pi_constants :
    qLT ⟨884279719003555,281474976710656⟩ piLower ∧
    qLT piUpper ⟨7074237752028441,2251799813685248⟩ ∧
    qLT piUpper ⟨3142,1000⟩ := by decide

def factorial (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem taylor_constants :
    1571^22 * 1298074214633706907132624082305024 <
      1298074214633707 * 1000^22 * factorial 23 ∧
    1571^22 * 20282409603651670423947251286016 <
      2028240960365167 * 1000^22 * factorial 22 := by decide

theorem gauss_constants :
    (12*1300077228592327^2 : Nat) < 4503599627370496^2 ∧
    (18014398509481984^2 : Nat) < 12*5200308914369309^2 := by decide

-- For the polynomial-only approximation of the sign probability.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem rational_pi_accuracy :
    qLT (qSub ⟨3141592653589793,1000000000000000⟩ ⟨1,100000000000000⟩) piLower ∧
    qLT piUpper (qAdd ⟨3141592653589793,1000000000000000⟩ ⟨1,100000000000000⟩) := by decide

-- An exact obstruction to the tempting pointwise permutation-pairing proof.
-- Sine values on k/20 are bounded using the same rational Taylor polynomial.
def gridLo (k : Nat) : Nat :=
  ([0,156434464,309016993,453990498,587785251,707106780,809016993,
    891006523,951056515,987688339,999999999] : List Nat).getD (min k (20-k)) 0

def gridHi (k : Nat) : Nat := gridLo k + 3

def sinGridApprox (k : Nat) : Q :=
  (List.range 11).foldl (fun s i =>
    let n := 2*i+1
    let v : Int := Int.ofNat ((3141592653589793*k)^n)
    qAdd s ⟨if i % 2 = 0 then v else -v,
      (20000000000000000 : Nat)^n * factorial n⟩) ⟨0,1⟩

-- Margin 10^-14 on either side of the polynomial evaluation. Together
-- with the analytic uniform error, this certifies all ten grid intervals.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem grid_polynomial_bounds :
    (List.range 10).all (fun i =>
      let k := i+1
      decide (qLT ⟨Int.ofNat (gridLo k*100000+1),100000000000000⟩ (sinGridApprox k) ∧
              qLT (sinGridApprox k) ⟨Int.ofNat (gridHi k*100000-1),100000000000000⟩)) = true := by decide

def insertEvery (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y::ys => (x::y::ys) :: (insertEvery x ys).map (fun zs => y::zs)
def perms : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => (perms xs).flatMap (insertEvery x)

def numMonomial (s : Nat → Nat) (a b d e : Nat) : Nat := s d*(s b)^4*s (b+e)*(s (a+d))^2

def denMonomial (s : Nat → Nat) (a b c d e : Nat) : Nat := (s a)^2*(s e)^3*(s (a+c))^2*s (b+d)

def gridSign : List Nat → Nat
  | [a,b,c,d,e] =>
    if denMonomial gridHi a b c d e < numMonomial gridLo a b d e then 1
    else if numMonomial gridHi a b d e < denMonomial gridLo a b c d e then 0
    else 2
  | _ => 2

def orbitCounts (xs : List Nat) : Nat × Nat × Nat :=
  (perms xs).foldl (fun (t,f,u) ys =>
    match gridSign ys with
    | 1 => (t+1,f,u)
    | 0 => (t,f+1,u)
    | _ => (t,f,u+1)) (0,0,0)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem orbit_both_sides :
    orbitCounts [1,2,3,4,10] = (59,61,0) ∧
    orbitCounts [2,3,4,5,6] = (65,55,0) := by decide

#print axioms prod_nonneg
#print axioms prod_mono
#print axioms root_cross_identity
#print axioms root_sign_strict
#print axioms parameter_cross_identity
#print axioms parameter_sign_mono
#print axioms cosine_comparison_identity
#print axioms small_alpha_cosine
#print axioms small_alpha_fourth
#print axioms pair_gap_identity
#print axioms large_alpha_two_thirds
#print axioms union_bound
#print axioms near_root_prod_three
#print axioms gauss_kernel_integral
#print axioms ci_strict_upper
#print axioms petal_cross
#print axioms pi_constants
#print axioms taylor_constants
#print axioms gauss_constants
#print axioms rational_pi_accuracy
#print axioms grid_polynomial_bounds
#print axioms orbit_both_sides

end PentagramThreshold29
