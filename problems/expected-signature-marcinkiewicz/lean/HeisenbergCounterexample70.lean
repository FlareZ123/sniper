import Std

namespace HeisenbergCounterexample70

-- Analytic bound C = exp(17) < 3^17, c = 2*pi*10^(-10) < 8/10^10.
-- Cross-multiplication of 2*C*c/(1-c) < 1/4.
def C : Nat := 3^17
def D : Nat := 10^10

theorem denominator_positive : 8 < D := by decide

theorem kernel_error_below_quarter : 4 * (2 * C * 8) < D - 8 := by decide

-- Unreduced exact fractions: no floating-point or native evaluation.
structure Frac where
  num : Int
  den : Nat
  deriving Repr

def Frac.add (a b : Frac) : Frac :=
  ⟨a.num * Int.ofNat b.den + b.num * Int.ofNat a.den, a.den*b.den⟩
def Frac.mul (a b : Frac) : Frac := ⟨a.num*b.num,a.den*b.den⟩
def Frac.neg (a : Frac) : Frac := ⟨-a.num,a.den⟩
def Frac.pow (a : Frac) (n : Nat) : Frac := ⟨a.num^n,a.den^n⟩
def Frac.eqv (a b : Frac) : Bool :=
  a.num * Int.ofNat b.den == b.num * Int.ofNat a.den

def Frac.posDen (a : Frac) : Prop := 0 < a.den

theorem add_posDen {a b : Frac} (ha : a.posDen) (hb : b.posDen) :
    (a.add b).posDen := Nat.mul_pos ha hb

theorem mul_posDen {a b : Frac} (ha : a.posDen) (hb : b.posDen) :
    (a.mul b).posDen := Nat.mul_pos ha hb

def sigma : Frac := ⟨1,10^10⟩
def eps : Frac := ⟨1,10^40⟩

theorem fourth_power_scale : (sigma.pow 4).eqv eps = true := by decide

-- The unconditional Levy-area moment generating function is sec(t*s/2).
-- Its coefficients through order four are exactly the inverse of cos(t*s/2).
def cosCoeff (t : Frac) (n : Nat) : Frac :=
  if n == 0 then ⟨1,1⟩ else if n == 2 then ((t.pow 2).mul ⟨-1,8⟩)
  else if n == 4 then (t.pow 4).mul ⟨1,384⟩ else ⟨0,1⟩

def areaCoeff (t : Frac) (n : Nat) : Frac :=
  if n == 0 then ⟨1,1⟩ else if n == 2 then (t.pow 2).mul ⟨1,8⟩
  else if n == 4 then (t.pow 4).mul ⟨5,384⟩ else ⟨0,1⟩

def productCoeff (a b : Nat → Frac) (n : Nat) : Frac :=
  (List.range (n+1)).foldl (fun s i => s.add ((a i).mul (b (n-i)))) ⟨0,1⟩

-- Exact rational certificates at the proposed convolution-root time.
def rootTime : Frac := ⟨1,10^13⟩

theorem rootTime_positive : 0 < rootTime.num ∧ rootTime.posDen := by unfold Frac.posDen; decide

theorem cosine_inverse_at_root_time :
    (List.range 5).all (fun n =>
      (productCoeff (cosCoeff rootTime) (areaCoeff rootTime) n).eqv
      (if n == 0 then ⟨1,1⟩ else ⟨0,1⟩)) = true := by decide

-- The signed center factor is exp(-eps*t*s^4).
def centerCoeff (t : Frac) (n : Nat) : Frac :=
  if n == 0 then ⟨1,1⟩ else if n == 4 then (eps.mul t).neg else ⟨0,1⟩

def fourthMoment (t : Frac) : Frac :=
  (productCoeff (areaCoeff t) (centerCoeff t) 4).mul ⟨24,1⟩

theorem exact_fourth_moment_at_root_time :
    (fourthMoment rootTime).eqv
      (((rootTime.pow 4).mul ⟨5,16⟩).add ((eps.mul rootTime).mul ⟨-24,1⟩)) = true := by decide

theorem proposed_convolution_root_impossible :
    (fourthMoment rootTime).num < 0 ∧ (fourthMoment rootTime).posDen := by unfold Frac.posDen; decide

-- The analytic argument identifies this negative rational with the fourth
-- moment of the unique formal U(g)-root. Existence of the time-one positive
-- law is analytic, not claimed to be formalized here.
#print axioms denominator_positive
#print axioms kernel_error_below_quarter
#print axioms add_posDen
#print axioms mul_posDen
#print axioms fourth_power_scale
#print axioms rootTime_positive
#print axioms cosine_inverse_at_root_time
#print axioms exact_fourth_moment_at_root_time
#print axioms proposed_convolution_root_impossible

end HeisenbergCounterexample70
