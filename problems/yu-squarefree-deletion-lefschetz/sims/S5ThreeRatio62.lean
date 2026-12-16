import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace S5ThreeRatio62

/-- Reduced three-group determinant after one deletion, with scaled diagonal
    entries d_j and retained sum s. h = n - 3. -/
def core (h s d1 d2 d3 a b c : Rat) : Rat :=
  h*d1*d2*d3 - s*(a*d2*d3+b*d1*d3+c*d1*d2)

/-- Nonfixed edge t -> 1, with multiplicities a+1,b+2,c and total t+2.
    Core of deletion 1, after clearing denominators c. -/
theorem edge_middle (a b c t y : Rat) (hy : c*y = -(a*t+b)) :
    c*core (a+b+c) (t+1) (1-t) (t-1) (t+1-2*y) (a+1) (b+1) c =
      -4*(t-1)*(a*(a+c)*t^2-b*(b+c)) := by
  unfold core
  grind

/-- Coefficients of the scaled last deletion core in the nonfixed-edge case. -/
def edgeG0 (_a b c : Rat) : Rat := -4*(b+c)*(b+2*c)*(b*c+2*b+2*c)
def edgeG1 (a b c : Rat) : Rat := -4*(b+c)*(3*a*b*c+6*a*b+10*a*c-b*c^2+2*b*c+2*c^2)
def edgeG2 (a b c : Rat) : Rat := -4*a*(3*a*b*c+6*a*b+8*a*c+b*c^2+4*b*c+4*c^2)
def edgeG3 (a _b c : Rat) : Rat := -4*a*(a+c)*(a*c+2*a+c^2)

theorem edge_last_scaled (a b c t : Rat) :
    core (a+b+c) ((a+c)*t+b+2*c) ((a-c)*t+b+2*c) ((a+c)*t+b)
      ((3*a+c)*t+3*b+2*c) (a+1) (b+2) (c-1) =
    edgeG3 a b c*t^3+edgeG2 a b c*t^2+edgeG1 a b c*t+edgeG0 a b c := by
  unfold core edgeG0 edgeG1 edgeG2 edgeG3
  grind

/-- Common roots of alpha*t^2-delta and a cubic force the displayed
    denominator-free resultant to vanish. -/
theorem quad_cubic_common (alpha delta g0 g1 g2 g3 t : Rat)
    (hp : alpha*t^2=delta) (hg : g3*t^3+g2*t^2+g1*t+g0=0) :
    alpha*(g2*delta+alpha*g0)^2-delta*(g3*delta+alpha*g1)^2=0 := by
  have h : (g3*delta+alpha*g1)*t + (g2*delta+alpha*g0)=0 := by grind
  have h1 : (g3*delta+alpha*g1)*t=-(g2*delta+alpha*g0) := by grind
  calc
    alpha*(g2*delta+alpha*g0)^2-delta*(g3*delta+alpha*g1)^2 =
       alpha*((g3*delta+alpha*g1)*t)^2-delta*(g3*delta+alpha*g1)^2 := by grind
    _ = 0 := by grind

def edgeH (a b c : Rat) : Rat :=
  a*b^2*c+2*a*b^2+4*a*b*c+3*a*b+4*a*c-b^2-b*c

theorem edge_resultant (a b c : Rat) :
    let alpha := a*(a+c)
    let delta := b*(b+c)
    alpha*(edgeG2 a b c*delta+alpha*edgeG0 a b c)^2 -
      delta*(edgeG3 a b c*delta+alpha*edgeG1 a b c)^2 =
    64*a^2*c^3*(a+c)*(b+c)^2*(a+b+c)^2*edgeH a b c := by
  simp [edgeG0,edgeG1,edgeG2,edgeG3,edgeH]
  grind

/-- Common roots of two degree-at-most-two polynomials: the resultant
    identity holds even if their leading coefficients vanish. -/
theorem quad_quad_common (a b c d e f t : Rat)
    (hp : a*t^2+b*t+c=0) (hq : d*t^2+e*t+f=0) :
    (a*f-c*d)^2-(a*e-b*d)*(b*f-c*e)=0 := by
  have h1 : (a*e-b*d)*t=-(a*f-c*d) := by grind
  have h2 : (a*e-b*d)*t^2=b*f-c*e := by grind
  calc
    (a*f-c*d)^2-(a*e-b*d)*(b*f-c*e) =
      ((a*e-b*d)*t)^2-(a*e-b*d)*((a*e-b*d)*t^2) := by grind
    _ = 0 := by grind

/-- Fixed-point case: multiplicities a+3,b+1,c+1, fixed ratio 1. -/
def fixedP0 (a _b c : Rat) : Rat := 3*(a^2+a*c+5*a+6*c+6)
def fixedP1 (a b c : Rat) : Rat := 4*(a*b+3*b-3*c)
def fixedP2 (_a b c : Rat) : Rat := b^2+b*c-b+3*c

def fixedQ0 (a _b c : Rat) : Rat := (a+3*c+3)*(a*c+3*a+6*c+6)
def fixedQ1 (a b c : Rat) : Rat := 2*(b-c)*(a*c+3*a+6*c+6)
def fixedQ2 (_a b c : Rat) : Rat := (b+1)*(b*c+3*b+c^2-c)

theorem fixed_resultant (a b c : Rat) :
    (fixedP2 a b c*fixedQ0 a b c-fixedP0 a b c*fixedQ2 a b c)^2 -
      (fixedP2 a b c*fixedQ1 a b c-fixedP1 a b c*fixedQ2 a b c)*
      (fixedP1 a b c*fixedQ0 a b c-fixedP0 a b c*fixedQ1 a b c) =
    12*(c+1)^2*(a+b+c+2)*(a*b+a*c+4*a+6*b+6*c+12)*
      (a^2*((b+c)*b*c+3*(b-c)^2)+(15*a+18)*(b-c)^2) := by
  unfold fixedP0 fixedP1 fixedP2 fixedQ0 fixedQ1 fixedQ2
  grind

/-- Middle and final core evaluations for the fixed-point branch. -/
theorem fixed_middle (a b c t : Rat) :
    core (a+b+c+2) ((c+1)*(3-t)) ((c+1)*(1-t)) ((c+1)*(3-3*t))
      ((c+1)*(3-t)+2*(a+(b+1)*t)) (a+3) b (c+1) =
    4*(c+1)^2*(t-1)*(fixedP2 a b c*t^2+fixedP1 a b c*t+fixedP0 a b c) := by
  unfold core fixedP0 fixedP1 fixedP2
  grind

theorem fixed_last (a b c t : Rat) :
    core (a+b+c+2) (3*(c+1)+a+(b+1)*t) ((c+1)+a+(b+1)*t)
      ((c+1)*(3-2*t)+a+(b+1)*t) (3*(c+1)+3*(a+(b+1)*t))
      (a+3) (b+1) c =
    -4*(a+(b+1)*t+c+1)*(fixedQ2 a b c*t^2+fixedQ1 a b c*t+fixedQ0 a b c) := by
  unfold core fixedQ0 fixedQ1 fixedQ2
  grind

/-- A common chain equation in the two different configurations. -/
def K (a b c : Rat) : Rat := 4*a*b-a*c-2*a+3*b*c-6*b-3*c+6

theorem chain_factor (a b c : Rat) :
    let den := 2*a+c-2
    let r := -(2*b+c-4)
    let q := a-b+1
    let T := r+2*den
    let S := T-q
    core (a+b+c-3) S (S-2*r) (S-2*den) (S-2*q) a b (c-1) =
      -4*(a+b+c-3)^2*K a b c := by
  simp [core,K]
  grind

theorem fixed_chain_factor (a b c : Rat) :
    let den := 2*b-c
    let q := a+3*b-3
    let r := 3*den-2*q
    let S := 3*den-q
    core (a+b+c-3) S (S-2*den) (S-2*r) (S-2*q) a b (c-1) =
      12*(a+b+c-3)^2*K a b c := by
  simp [core,K]
  grind

theorem K_divisor (a b c : Rat) :
    K a b c = -(a-3*b+3)*(c-(4*b-2))+12*(b-1)^2 := by
  unfold K
  grind

/-- The three-core polynomial in the deleted ratio x has degree at most two.
The formal variables are the elementary symmetric data of the distinct ratios,
and w is the full multiplicity-weighted second moment. -/
theorem three_core_polynomial (n T e1 e2 e3 w x : Rat) :
    let z := (T-x)/2
    (n-3)*(z^3-e1*z^2+e2*z-e3) - z*(n*z^2+(T-n*e1)*z+w-e1*T+n*e2) +
      z*(z^2+(x-e1)*z+x^2-e1*x+e2) =
    (e1-T)*x^2 + (3*T^2/2-2*T*e1+w/2+e2)*x - T^3/2+T^2*e1-T*w/2-T*e2-(n-3)*e3 := by
  dsimp
  grind

theorem three_core_coefficients (n T e1 e2 e3 w : Rat)
    (h1 : e1-T=0) (h2 : 3*T^2/2-2*T*e1+w/2+e2=0)
    (h3 : -T^3/2+T^2*e1-T*w/2-T*e2-(n-3)*e3=0) :
    (n-3)*e3=0 := by grind

/-- The two-ratio compressed determinants, and their no-common-root identity. -/
def twoP0 (A _B : Rat) := (A-1)*(A-2)
def twoP1 (A B : Rat) := 2*(A-2)*(B-1)
def twoP2 (_A B : Rat) := B*(B-1)
def twoQ0 (A _B : Rat) := A*(A-1)
def twoQ1 (A B : Rat) := 2*(A-1)*(B-2)
def twoQ2 (_A B : Rat) := (B-1)*(B-2)

theorem two_resultant (A B : Rat) :
    (twoP2 A B*twoQ0 A B-twoP0 A B*twoQ2 A B)^2 -
     (twoP2 A B*twoQ1 A B-twoP1 A B*twoQ2 A B)*
     (twoP1 A B*twoQ0 A B-twoP0 A B*twoQ1 A B) =
    4*(A-1)*(B-1)*(A+B-3)*(A+B-2)^2 := by
  unfold twoP0 twoP1 twoP2 twoQ0 twoQ1 twoQ2
  grind

theorem two_middle_disc (A B : Rat) :
    (twoQ1 A B)^2 - 4*twoQ2 A B*twoQ0 A B =
    -4*(A-1)*(B-2)*(A+B-2) := by
  unfold twoQ0 twoQ1 twoQ2
  grind

/-- Literal complementary-pairing matrices for the new rational 18-variable
    real counterexample, n=18, (i,j,k)=(14,1,1). Ratios are scaled by four. -/
def ratio (a : Fin 18) : Int := if a.val < 6 then -2 else if a.val < 8 then 4 else 1

def witness (a p : Fin 18) : Int :=
  if p=a then 0 else if a.val<6 then
    if p.val=6 then 1 else if p.val=7 then -1 else 0
  else if a.val<8 then
    if p.val=8 then 1 else if p.val=9 then -1 else 0
  else if p.val<6 then -2 else if p.val<8 then -12 else 3

def coeff (a p q : Fin 18) : Int :=
  if p=a || q=a || p=q then 0 else 6-ratio a-ratio p-ratio q

def dot (a p : Fin 18) : Int :=
  (List.ofFn (fun q : Fin 18 => coeff a p q*witness a q)).sum

theorem ratio_sum : (List.ofFn ratio).sum = 6 := by decide

theorem ratio_nonzero : ∀ a : Fin 18, ratio a ≠ 0 := by decide

theorem all_deletions_annihilate : ∀ a p : Fin 18, dot a p = 0 := by decide

theorem witnesses_supported : ∀ a : Fin 18, witness a a = 0 := by decide

theorem witnesses_nonzero : ∀ a : Fin 18, ∃ p : Fin 18, p ≠ a ∧ witness a p ≠ 0 := by decide

#print axioms edge_middle
#print axioms edge_last_scaled
#print axioms quad_cubic_common
#print axioms edge_resultant
#print axioms quad_quad_common
#print axioms fixed_resultant
#print axioms fixed_middle
#print axioms fixed_last
#print axioms chain_factor
#print axioms fixed_chain_factor
#print axioms K_divisor
#print axioms three_core_polynomial
#print axioms three_core_coefficients
#print axioms two_resultant
#print axioms two_middle_disc
#print axioms ratio_sum
#print axioms ratio_nonzero
#print axioms all_deletions_annihilate
#print axioms witnesses_supported
#print axioms witnesses_nonzero

end S5ThreeRatio62
