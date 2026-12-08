import Std

namespace SixStepRatio34

-- At A=1+2*u and A=-1+2*u respectively.
def Pp (u b x : Int) : Int :=
  1 - 2*x + (u-1)*x*(x-1) - b*x*(x-1)*(x+1)
def Pm (u b x : Int) : Int :=
  1 - 2*x + (u-2)*x*(x-1) - b*x*(x-1)*(x+1)

theorem plus_at_one (u b v : Int) :
  Pp u b (1+u*v) = -1+u*v*(-3-2*b) -
    u*u*v*(b*u*v*v+3*b*v-u*v+v-1) := by
  unfold Pp
  grind

theorem plus_at_minus_one (u b v : Int) :
  Pp u b (-1+u*v) = 1+u*(2+(1-2*b)*v) -
    u*u*v*(b*u*v*v-3*b*v-u*v+v+3) := by
  unfold Pp
  grind

theorem minus_at_minus_one (u b v : Int) :
  Pm u b (-1+u*v) = -1+u*(2+(4-2*b)*v) -
    u*u*v*(b*u*v*v-3*b*v-u*v+2*v+3) := by
  unfold Pm
  grind

-- First-order propagation along the baseline period-two/fixed orbits.
theorem plus_linear (b : Int) :
  (-3-2*b)*(2+(1-2*b)*(2*(-3-2*b))) =
    -4*(2*b+3)*(2*b*b+2*b-1) := by grind

theorem minus_linear (b : Int) :
  2+(4-2*b)*(2+(4-2*b)*(2+(4-2*b)*2)) =
    -2*(2*b-5)*(4*b*b-16*b+17) := by grind

theorem combine (A b q U V t : Int)
    (hU : (A-1)*U = q + 80*b*b + 110*b - 67 - 4*t)
    (hV : (A+1)*V = -q - 208*b*b + 534*b - 383 + 4*t) :
    A*(13*U+5*V) = 8*q+4100*b-2786-32*t+13*U-5*V := by
  calc
    A*(13*U+5*V) = 13*((A-1)*U)+5*((A+1)*V)+13*U-5*V := by grind
    _ = _ := by rw [hU,hV]; grind


-- Scaled second-order A-adic coefficient, obtained by composing the two
-- Taylor expansions at the baseline values 1 and -1.
def H0 (b : Int) := 32*b*b*b-78*b+43
def H1 (b : Int) := 384*b^5+960*b^4-888*b^3-924*b*b+846*b+279

theorem second_coefficient (b : Int) :
  let u := 2*b-1
  let v := u*(-7-4*b)
  let w := 56+32*b+2*u-(3+6*b)*u*u
  2*(5-4*b)*w-12*v+(-3+6*b)*v*v = H1 b := by
  dsimp [H1]
  grind

theorem second_reduction (b : Int) :
  2*H1 b = (24*b*b+60*b+3)*H0 b+1800*b*b-654*b+429 := by
  unfold H0 H1
  grind

theorem second_combine (A b q U V W t : Int)
    (hU : (A-1)*U = q + 80*b*b + 110*b - 67 - 4*t)
    (hV : (A+1)*V = -q - 208*b*b + 534*b - 383 + 4*t)
    (hW : A*W = 8*q+1800*b*b-654*b+429) :
    A*(17*U+145*V+16*W) = 68836*b-49810+512*t+17*U-145*V := by
  calc
    A*(17*U+145*V+16*W) =
        17*((A-1)*U)+145*((A+1)*V)+16*(A*W)+17*U-145*V := by grind
    _ = _ := by rw [hU,hV,hW]; grind

-- For A>=2^117, b/A<1/131072; use A/(A-1)<2.
theorem ratio38_cutoff :
    68836*(131072 : Nat)^2 + 2*162*32 + 2*32455*131072 < (131072 : Nat)^3 := by decide

-- Exact integer comparisons at N=2^29, B=70109.
theorem b_bound_at_cutoff : 19683 * (536870912 : Nat)^7 < 256 * (70109 : Nat)^13 := by decide

theorem cutoff_comparison :
  8*32*(70109 : Nat)^3*(536870912-1) +
    4100*70109*536870912*(536870912-1) +
    18*32*70109^3 + 2795*70109^2*536870912 <
      (536870912 : Nat)^2*(536870912-1) := by decide

-- The rational coefficients of P are interpreted modulo 37 using 2^-1=19.
def modP (A b x : Int) : Int :=
  (1-2*x+(A-3)*19*x*(x-1)-b*x*(x-1)*(x+1)) % 37

def mod37Admissible (A b : Int) : Bool :=
  ((2*b-1)*(A*A-1)+4*A)%37 == 4 &&
  (A != 0 || (32*b*b*b-78*b+43)%37 == 0) &&
  (modP A b (modP A b (modP A b A)) + A*A)%37 == 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mod37_filter :
    (List.range 37).all (fun a => (List.range 37).all (fun b =>
      !mod37Admissible (Int.ofNat a) (Int.ofNat b) || a == 1)) = true := by
  decide

#print axioms plus_at_one
#print axioms plus_at_minus_one
#print axioms minus_at_minus_one
#print axioms plus_linear
#print axioms minus_linear
#print axioms combine
#print axioms second_coefficient
#print axioms second_reduction
#print axioms second_combine
#print axioms ratio38_cutoff
#print axioms b_bound_at_cutoff
#print axioms cutoff_comparison
#print axioms mod37_filter
end SixStepRatio34
