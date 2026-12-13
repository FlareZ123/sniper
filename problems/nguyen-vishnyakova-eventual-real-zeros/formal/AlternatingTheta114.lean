import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace AlternatingTheta114

/-- Coefficients in ascending degree; no floating-point arithmetic. -/
def evalPoly : List Rat → Rat → Rat
  | [], _ => 0
  | a::as, x => a + x * evalPoly as x

def addPoly : List Rat → List Rat → List Rat
  | [], bs => bs
  | a::as, [] => a::as
  | a::as, b::bs => (a+b)::addPoly as bs

def scalePoly (r : Rat) (cs : List Rat) := cs.map (r * ·)

def translate : List Rat → Rat → List Rat
  | [], _ => []
  | a::as, l =>
    let q := translate as l
    addPoly [a] (addPoly (scalePoly l q) (0::q))

theorem eval_add (as bs : List Rat) (x : Rat) :
    evalPoly (addPoly as bs) x = evalPoly as x + evalPoly bs x := by
  induction as generalizing bs with
  | nil => simp [addPoly, evalPoly, Rat.zero_add]
  | cons a as ih =>
    cases bs with
    | nil => simp [addPoly, evalPoly, Rat.add_zero]
    | cons b bs =>
      simp only [addPoly, evalPoly, ih]
      grind

theorem eval_scale (r : Rat) (as : List Rat) (x : Rat) :
    evalPoly (scalePoly r as) x = r * evalPoly as x := by
  induction as with
  | nil => simp [scalePoly, evalPoly]
  | cons a as ih =>
    simp only [scalePoly, List.map_cons, evalPoly]
    unfold scalePoly at ih
    rw [ih]
    grind

theorem eval_translate (cs : List Rat) (l t : Rat) :
    evalPoly (translate cs l) t = evalPoly cs (l+t) := by
  induction cs with
  | nil => rfl
  | cons a as ih =>
    simp only [translate, eval_add, eval_scale, evalPoly, ih]
    grind

def negPart (a : Rat) : Rat := if a ≤ 0 then a else 0

private theorem negPart_bounds (a : Rat) : negPart a ≤ 0 ∧ negPart a ≤ a := by
  unfold negPart
  split <;> grind

def lowerTail (cs : List Rat) (w : Rat) : Rat := evalPoly (cs.map negPart) w

theorem lowerTail_nonpos (cs : List Rat) (w : Rat) (hw : 0 ≤ w) :
    lowerTail cs w ≤ 0 := by
  induction cs with
  | nil => change (0:Rat) ≤ 0; exact Rat.le_refl
  | cons a as ih =>
    have hb := (negPart_bounds a).1
    have hc := Rat.mul_le_mul_of_nonneg_left ih hw
    simp only [lowerTail, List.map_cons, evalPoly] at *
    grind

theorem lowerTail_sound (cs : List Rat) (w t : Rat) (ht : 0 ≤ t) (htw : t ≤ w) :
    lowerTail cs w ≤ evalPoly cs t := by
  induction cs with
  | nil => change (0:Rat) ≤ 0; exact Rat.le_refl
  | cons a as ih =>
    have hw : 0 ≤ w := Rat.le_trans ht htw
    have hn := lowerTail_nonpos as w hw
    have hb := (negPart_bounds a).2
    have h1 := Rat.mul_le_mul_of_nonneg_right htw (show 0 ≤ -lowerTail as w by grind)
    have h2 := Rat.mul_le_mul_of_nonneg_left ih ht
    simp only [lowerTail, List.map_cons, evalPoly] at *
    grind

/-- Taylor translation plus a sign-aware bound on [l,u]. -/
def lowerPoly (cs : List Rat) (l u : Rat) : Rat :=
  match translate cs l with
  | [] => 0
  | a::as => a+(u-l)*lowerTail as (u-l)

theorem lowerPoly_sound (cs : List Rat) (l u x : Rat) (hl : l ≤ x) (hu : x ≤ u) :
    lowerPoly cs l u ≤ evalPoly cs x := by
  have ht : 0 ≤ x-l := by grind
  have htw : x-l ≤ u-l := by grind
  have hw : 0 ≤ u-l := by grind
  have htr := eval_translate cs l (x-l)
  have he : l+(x-l)=x := by grind
  rw [he] at htr
  unfold lowerPoly
  split
  · rename_i h
    rw [h] at htr
    simp only [evalPoly] at htr
    grind
  · rename_i a as h
    rw [h] at htr
    simp only [evalPoly] at htr
    have h1 := lowerTail_nonpos as (u-l) hw
    have h2 := lowerTail_sound as (u-l) (x-l) ht htw
    have h3 := Rat.mul_le_mul_of_nonneg_right htw (show 0 ≤ -lowerTail as (u-l) by grind)
    have h4 := Rat.mul_le_mul_of_nonneg_left h2 ht
    grind

/-- A list of right endpoints, starting from l; every consecutive box is checked. -/
def lastOr (l : Rat) : List Rat → Rat
  | [] => l
  | u::us => lastOr u us

def checkCover (p : List Rat) (l : Rat) : List Rat → Bool
  | [] => true
  | u::us => decide (l ≤ u ∧ 0 < lowerPoly p l u) && checkCover p u us

theorem cover_sound (p : List Rat) (l x : Rat) (us : List Rat)
    (hne : us ≠ []) (hc : checkCover p l us = true) (hl : l ≤ x)
    (hu : x ≤ lastOr l us) : 0 < evalPoly p x := by
  induction us generalizing l with
  | nil => contradiction
  | cons u us ih =>
    simp only [checkCover, Bool.and_eq_true, decide_eq_true_eq] at hc
    simp only [lastOr] at hu
    by_cases hxu : x ≤ u
    · have h := lowerPoly_sound p l u x hl hxu
      grind
    · have hux : u ≤ x := by grind
      have hn : us ≠ [] := by
        intro h
        rw [h] at hu
        simp only [lastOr] at hu
        exact hxu hu
      exact ih u hn hc.2 hux hu

-- Exact rational approximation to the boundary b=B(Q), with Q=s^2.
def sL : Rat := 27704527542 / 10^10
def sU : Rat := 27704527543 / 10^10
def yStar : Rat := 15291565079 / 10^10
def eps : Rat := 1/10^20
def dLU : Rat := 1717809146681694702 / 10^18
def dUL : Rat := 1717809146721993743 / 10^18

def K5 (s : Rat) : Rat :=
  1+2*((List.range 5).map fun i => 1/(s*s)^((i+1)^2)).foldl (·+·) 0

def S5 (s : Rat) : Rat :=
  2*((List.range 6).map fun i => 1/(s*s)^(i*(i+1))).foldl (·+·) 0

def Ktail (s : Rat) : Rat := 2/(s*s)^36/(1-1/(s*s)^13)
def Stail (s : Rat) : Rat := 2/(s*s)^42/(1-1/(s*s)^14)

def coeffs (s D e : Rat) : List Rat :=
  (List.range 12).map fun j =>
    let k := j/2
    if j%2=0 then 1/(s*s)^(k*(k-1)) + (if j=0 then e else 0)
    else -D/(s*s)^(k*k)

def fractions : List Rat := [1/8,1/4,5/16,3/8,13/32,7/16,29/64,59/128,15/32,61/128,123/256,247/512,495/1024,991/2048,1983/4096,31/64,3969/8192,1985/4096,7941/16384,3971/8192,15885/32768,7943/16384,31773/65536,63547/131072,127095/262144,15887/32768,993/2048,497/1024,249/512,125/256,63/128,1/2,17/32,9/16,5/8,3/4,1]

def endpoints : List Rat := fractions.map fun t => 1/sL + (sL-1/sL)*t

theorem boundary_guards :
    1 < sL ∧ sL < sU ∧
    sL*(K5 sL+Ktail sL)/S5 sL ≤ dLU ∧
    dUL ≤ sU*K5 sU/(S5 sU+Stail sU) ∧
    dLU > 0 ∧ dUL > 0 ∧ 1/sU ≤ yStar ∧ yStar ≤ sU := by decide +kernel

theorem tail_guards :
    dLU*sL/(sL*sL)^30/(1-1/(sL*sL)^12) < eps ∧
    1/(sU*sU)^24/(1-1/(sU*sU)^11) < eps := by decide +kernel

theorem positive_cover : checkCover (coeffs sL dLU (-eps)) (1/sL) endpoints = true := by decide +kernel

theorem cover_end : lastOr (1/sL) endpoints = sL := by decide +kernel

theorem endpoints_nonempty : endpoints ≠ [] := by decide +kernel

theorem positive_polynomial (x : Rat) (hl : 1/sL ≤ x) (hu : x ≤ sL) :
    0 < evalPoly (coeffs sL dLU (-eps)) x := by
  apply cover_sound _ _ _ endpoints endpoints_nonempty positive_cover hl
  rw [cover_end]
  exact hu

theorem negative_witness : evalPoly (coeffs sU dUL eps) yStar < 0 := by decide +kernel

-- Explicit a>b example a=4,b=3, Q=12. The bilateral tail bound is <sqrt(3).
theorem example_4_3 :
    (2 / ((1-1/(12:Rat)^2)*(1+2/12)))^2 < 3 ∧
    1-2+2^2/(4:Rat)-2^3/(4^2*3)+2^4/(4^2*12^2) < 0 := by decide +kernel

def bLower : Rat := (S5 sU / (K5 sL + Ktail sL))^2
def bUpper : Rat := ((S5 sL + Stail sL) / K5 sU)^2

theorem critical_parameter_guards :
    0 < bLower ∧ bLower ≤ bUpper ∧
    (26010678130/10^10 : Rat) < bLower ∧ bUpper < 26010678132/10^10 ∧
    (29508682643/10^10 : Rat) < sL*sL/bUpper ∧ sU*sU/bLower < 29508682647/10^10 := by decide +kernel

#print axioms critical_parameter_guards
#print axioms eval_add
#print axioms eval_scale
#print axioms eval_translate
#print axioms lowerTail_nonpos
#print axioms lowerTail_sound
#print axioms lowerPoly_sound
#print axioms cover_sound
#print axioms boundary_guards
#print axioms tail_guards
#print axioms positive_cover
#print axioms cover_end
#print axioms endpoints_nonempty
#print axioms positive_polynomial
#print axioms negative_witness
#print axioms example_4_3
end AlternatingTheta114
