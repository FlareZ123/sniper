import Std

namespace CrossingClassTransport82

def a : Rat := 1/7
def b0 : Rat := 6/17
def b : Rat := 3/5
def lambda : Rat := 43/200
def E : Rat := 58947764767/353789681850
def A0 : Rat := 41/30
def alpha : Rat := 3/7
def sigma : Rat := 721/1920
def eps : Rat := 1/100
def k : Rat := 34829441/341941080
def bc : Rat := 43317091/2013968320
def charge : Rat := 61064290715671/2648686547794560

def total (xs : List Rat) : Rat := xs.foldl (fun u v => u+v) 0

def W (xs : List Rat) (L : Rat) : Rat :=
  let T := L + total xs
  (xs.length : Rat)/2 - A0*L/T + L/(T*T) -
    total (xs.map (fun x => (T-x)*x))/(2*T)

def target : Rat := alpha-sigma-eps
def deltaStar : Rat := 4307925102644411759117/92134732048977935116800
def bonus (x : Rat) : Rat := lambda*(min x b0-a) + if x == b then deltaStar else 0
def levels : List Rat := [a,6/41,3/19,2/11,3/13,b0,b]
def beadDef (T : Rat) : Rat := max 0 (k/T-bc)

def twoMargin (xs : List Rat) (m : Nat) : Rat :=
  let T := 2+total xs
  W xs 2 + total (xs.take m |>.map bonus) - E*(m : Rat)*a/T +
    (2-(m : Rat))*beadDef T - target - (2-(m : Rat))*charge

theorem raw_gain_fails :
  W [b,a] 2 + lambda*(b-a) - E*2*a/(2+b+a) - target =
    48595130325857/9509866648128000 := by decide +kernel

theorem raw_gain_positive : 0 < (48595130325857/9509866648128000 : Rat) := by decide +kernel

theorem sharp_bead_endpoint : twoMargin [b,a] 1 = 0 := by decide +kernel

theorem one_nonbead_checks :
    (levels.all (fun x => decide (twoMargin [x,a] 1 <= 0))) = true := by decide +kernel

theorem two_nonbead_checks :
    (levels.all (fun x => levels.all (fun y => decide (twoMargin [x,y] 2 <= 0)))) = true := by decide +kernel

theorem retained_gain : (23/500 : Rat) < deltaStar /\ deltaStar < 903/17000 := by decide +kernel

theorem bonus_bound : (levels.all (fun x => decide (0 <= bonus x /\ bonus x <= lambda*(x-a)))) = true := by decide +kernel

theorem infinity_two : 2*bonus b-a < target := by decide +kernel

theorem infinity_many : 3*bonus b < 2*a /\ bonus b < a := by decide +kernel

theorem decreasing_L : A0-1 > E := by decide +kernel

def tripleExcess (j : Nat) : Rat :=
  W (List.replicate j b ++ List.replicate (3-j) a) 3 + lambda*(j : Rat)*(b-a) - W [a,a,a] 3

theorem triple_checks :
    tripleExcess 0 = 0 /\ tripleExcess 1 = -3509/1011500 /\
    tripleExcess 2 = -72389/2527000 /\ tripleExcess 3 = -1483/21000 := by decide +kernel

theorem shifted_derivative_coefficients :
    (0 < (3648/8575 : Rat)) /\ (0 < (422104/128625 : Rat)) /\
    (0 < (1497246/214375 : Rat)) /\ (0 < (8479112/3215625 : Rat)) := by decide +kernel

theorem bead_slack_at_three :
    ((1/2-1/3 : Rat)/(1+a)^2) - max 0 (k/(1+a)-3*bc) > eps := by decide +kernel

/-- Four small atoms require at least twenty units of the combined
half-degree deficit/internal-special budget, before adjacency charges. -/
theorem four_small_atoms (j1 j2 j3 j4 : Nat)
    (h1 : 5 <= j1) (h2 : 5 <= j2) (h3 : 5 <= j3) (h4 : 5 <= j4) :
    20 <= j1+j2+j3+j4 := by omega

/-- The extra unit-path credit after all generic low-cut charges. -/
def extraUnit : Rat := 3/8 - (168/610 + 3/80)
-- K=4 parent leverage is 168/(26*2*12-14) = 84/305.
theorem unit_credit : extraUnit = 303/4880 /\ 0 < extraUnit := by decide +kernel

theorem nonunit_crossing_intercept :
    (1-(2/15 : Rat))*(10/13)-(10/13)^2/2+(1-10/13)/2 = 493/1014 := by decide +kernel

theorem nonunit_crossing_improvement :
    (493/1014 : Rat)-61/150 = 336/4225 /\ (14/15 : Rat)-10/13 = 32/195 := by decide +kernel

theorem crossing_withheld_scale : a/(2+a+b)=5/96 /\ b/a=21/5 := by decide +kernel

#print axioms nonunit_crossing_intercept
#print axioms nonunit_crossing_improvement
#print axioms crossing_withheld_scale
#print axioms raw_gain_fails
#print axioms raw_gain_positive
#print axioms sharp_bead_endpoint
#print axioms one_nonbead_checks
#print axioms two_nonbead_checks
#print axioms retained_gain
#print axioms bonus_bound
#print axioms infinity_two
#print axioms infinity_many
#print axioms decreasing_L
#print axioms triple_checks
#print axioms shifted_derivative_coefficients
#print axioms bead_slack_at_three
#print axioms four_small_atoms
#print axioms unit_credit
end CrossingClassTransport82
