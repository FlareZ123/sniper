import Std
open Lean.Grind
namespace AUCubicSextic89

variable {K : Type} [Field K]

-- A nonzero kernel of the commutator supplies two equal scattered slopes.
theorem commutator_slopes (f : K → K) (l u : K)
    (hl : l ≠ 0) (hu : u ≠ 0) (h : f (l*u) = l*f u) :
    f (l*u)/(l*u) = f u/u := by
  rw [h]
  grind

-- A 3 by 3 symmetric matrix of the form z0*Q0(z) has zero determinant.
def det3 (a b c d e f g h i : K) : K :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem rankTwoLead (c0 c1 c2 : K) :
    det3 (2*c0) c1 c2 c1 0 0 c2 0 0 = 0 := by
  unfold det3; grind

-- The boundary Laurent coefficient in the monomial case factors explicitly.
theorem monomialBoundary (t c1 c2 beta v : K) :
    beta * c1 * v + beta * t * c2 * v = beta * (t*c2+c1) * v := by grind

-- Point-budget calculations using Serre's integer improvement.
def fields : List Nat := [97,101,103,107,109,113]
def twiceSqrtFloor : List Nat := [19,20,20,20,20,21]
def lower (q m : Nat) := (q-22)*(q+1-5*m)-8
def upper (q m : Nat) (d : Nat) : Nat :=
  if d=0 then 72 else if d=2 then q+41 else if d=4 then q+17+3*m else q+1+7*m

theorem floorCertificate : (fields.zip twiceSqrtFloor).all
    (fun p => p.2*p.2 ≤ 4*p.1 && 4*p.1 < (p.2+1)*(p.2+1)) = true := by decide

theorem lowerTable : (fields.zip twiceSqrtFloor).map (fun p => lower p.1 p.2) =
    [217,150,316,672,862,811] := by decide

theorem oddComponentMargin : (fields.zip twiceSqrtFloor).all
    (fun p => 144 < lower p.1 p.2 && p.1+1 < lower p.1 p.2) = true := by decide

theorem largeFieldMargins : ((fields.zip twiceSqrtFloor).drop 2).all
    (fun p => ([0,2,4,6] : List Nat).all (fun d => upper p.1 p.2 d < lower p.1 p.2)) = true := by decide

theorem smallFieldMargins :
    ([0,2,4] : List Nat).all (fun d => upper 97 19 d < lower 97 19) = true ∧
    upper 101 20 0 < lower 101 20 ∧ upper 101 20 2 < lower 101 20 ∧
    upper 97 19 6 < (97-10)*3 ∧ upper 101 20 4 < (101-6)*2-8 := by decide

theorem endpoint101 : 101+1+4*20 < (101-9)*2 := by decide

-- Every proper prime power in [97,120] is absent; the six integers above are primes.
def primeTrial (n : Nat) : Bool := n ≥ 2 && (List.range (n-2)).all (fun i => n % (i+2) != 0)
def powerTrial (n : Nat) : Bool := (List.range (n+1)).any (fun p =>
  primeTrial p && (List.range 7).any (fun e => p^(e+1) == n))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem fieldList : ((List.range 24).map (·+97)).filter powerTrial = fields := by decide

end AUCubicSextic89
#print axioms AUCubicSextic89.commutator_slopes
#print axioms AUCubicSextic89.rankTwoLead
#print axioms AUCubicSextic89.monomialBoundary
#print axioms AUCubicSextic89.floorCertificate
#print axioms AUCubicSextic89.lowerTable
#print axioms AUCubicSextic89.oddComponentMargin
#print axioms AUCubicSextic89.largeFieldMargins
#print axioms AUCubicSextic89.smallFieldMargins
#print axioms AUCubicSextic89.endpoint101
#print axioms AUCubicSextic89.fieldList
