import Std

/- All-r arithmetic certificate accompanying snake17_branch.py.
   Integer pairs represent a+b*sqrt(2). A2/A4/A6/A8 are numerator
   polynomials in rank r, with the displayed positive denominators.
   These are derived by the independent polynomial-valued finite-sum
   recurrence in the companion Python source. Here the exact Newton
   expression, shifted signs, coefficient bounds and error estimates
   are checked by ordinary kernel reduction; no numerical sqrt is used. -/
namespace SnakeBranch17
abbrev K := Int × Int
abbrev P := List K

def ka (x y : K) : K := (x.1+y.1,x.2+y.2)
def km (x y : K) : K := (x.1*y.1+2*x.2*y.2,x.1*y.2+x.2*y.1)
def ks (x : K) (s : Int) : K := (x.1*s,x.2*s)

def pa : P → P → P
  | [], q => q
  | p, [] => p
  | a::as, b::bs => ka a b :: pa as bs

def scale (p : P) (s : Int) : P := p.map (fun x => ks x s)
def pm : P → P → P
  | [], _ => []
  | a::as, q => pa (q.map (km a)) ((0,0)::pm as q)

def pow (p : P) : Nat → P
  | 0 => [(1,0)]
  | n+1 => pm p (pow p n)

def trim (p : P) : P := (p.reverse.dropWhile (· == (0,0))).reverse

def A2 : P := [(-3,3),(-20,12),(-24,15),(-7,6)]
def A4 : P := [(-180,180),(-1917,1335),(-4750,3090),(-3120,2145),
  (1490,-960),(2202,-1590),(605,-420)]
def A6 : P := [(-22680,22680),(-185589,128709),(-956970,638001),
  (-2425402,1659735),(-2102751,1446228),(712614,-501984),
  (1808415,-1263276),(534462,-379890),(-154854,108927),(-64925,45990)]
def A8 : P := [(-2721600,2721600),(-86088150,72162630),(-275400981,180284535),
  (-144645600,64715565),(-270981620,222875445),(-1360440060,914379585),
  (-789307078,528441900),(955460430,-631745010),(768900120,-559248120),
  (-44661840,33855810),(-121363816,85710840),(-5467980,3860220),
  (5031775,-3557400)]

def den2 : Nat := 6
def den4 : Nat := 360
def den6 : Nat := 45360
def den8 : Nat := 5443200
def D : Nat := 5443200

-- Newton's p8 = 2 a2^4 - 8 a2^2 a4 + 4 a4^2 + 8 a2 a6 - 8 a8.
-- Each scale includes its exact conversion to common denominator D.
def p8 : P := trim (pa (scale (pow A2 4) (2*4200))
  (pa (scale (pm (pow A2 2) A4) (-8*420))
  (pa (scale (pow A4 2) (4*42))
  (pa (scale (pm A2 A6) (8*20)) (scale A8 (-8))))))

def table : P := [(120430800,-89812800),(2301611760,-1720731600),
  (14235328800,-9965478600),(52041376800,-36496542600),
  (132633093600,-93980590200),(218784162240,-154257906600),
  (211930992000,-149619960000),(113668531200,-80758036800),
  (31233081600,-21963312000),(3357244800,-2385936000)]

-- Negative under the positive real embedding sqrt(2)>0.
def negative (x : K) : Bool :=
  if x.1 <= 0 then
    if x.2 <= 0 then x != (0,0) else decide (2*x.2*x.2 < x.1*x.1)
  else if x.2 < 0 then decide (x.1*x.1 < 2*x.2*x.2) else false

-- shift r -> 17+v, using Horner evaluation in P.
def shift (p : P) : P := p.foldr (fun a q => pa [a] (pm [(17,0),(1,0)] q)) []
def obstruction : P := trim (shift (pa p8 (scale (pm [(0,0),(1,0)] (pow [(1,0),(1,0)] 8)) (Int.ofNat D))))

-- Coefficientwise bound on |A_m^+| AND its algebraic conjugate:
-- sqrt(2)<3/2, sum (2|a_i|+3|b_i|)17^i < 10 den 17^degree.
def bound (p : P) (den degree : Nat) : Prop :=
  p.length = degree+1 ∧
  (List.range p.length).foldl (fun s i =>
    let x := p[i]!
    s+(2*x.1.natAbs+3*x.2.natAbs)*17^i) 0 < 10*den*17^degree
instance (p : P) (den degree : Nat) : Decidable (bound p den degree) :=
  inferInstanceAs (Decidable (_ ∧ _))

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem scales : D=4200*den2^4 ∧ D=420*den2^2*den4 ∧
  D=42*den4^2 ∧ D=20*den2*den6 ∧ D=den8 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem newton_table : p8 = table := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem branch_bounds : bound A2 den2 3 ∧ bound A4 den4 6 ∧
  bound A6 den6 9 ∧ bound A8 den8 12 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem shifted_gap : obstruction.length=10 ∧
  negative (ka obstruction[0]! (800000000*Int.ofNat D,0)) = true ∧
  (obstruction.drop 1).all negative = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem asymptotic_gap : negative (ka p8[9]! (3*Int.ofNat D,0)) = true := by decide

theorem eta_bound : (14:Int)^2 < 2*10^2 := by decide
-- 3-2 sqrt(2)<1/5 follows from sqrt(2)>7/5 (196<200).
-- For normalized coefficients bounded by 6, Lipschitz sum <=2744.
theorem derivative_bound : (8*6^3+16*6^2+8*6 : Nat)+
  (8*6^2+8*6)+8*6+8 = 2744 := by decide
theorem error_bound : (2744*11 : Nat) < 40000 ∧
  40000*17^12 < 10000000*5^18 ∧ 18^12 < 5*17^12 := by decide

#print axioms scales
#print axioms newton_table
#print axioms branch_bounds
#print axioms shifted_gap
#print axioms asymptotic_gap
#print axioms eta_bound
#print axioms derivative_bound
#print axioms error_bound
end SnakeBranch17
