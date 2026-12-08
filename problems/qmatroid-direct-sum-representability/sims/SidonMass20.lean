import Std

/-! Scoped arithmetic certificate for the quinary square-span mass formula.
The geometric classification and orbit-counting justification are analytic. -/
namespace SidonMass20

def mod5 (a : Int) : Int := a % 5

def modelTrace (a b : Int) : Int :=
  6 - (1 + Int.ofNat (((List.range 5).flatMap fun x =>
    (List.range 5).map fun y => (Int.ofNat x, Int.ofNat y)).filter
      fun (x,y) => mod5 (y*y-x*x*x-a*x-b) == 0).length)

def traces : List Int :=
  (((List.range 5).flatMap fun a => (List.range 5).map fun b =>
    (Int.ofNat a, Int.ofNat b)).filter fun (a,b) =>
      mod5 (4*a*a*a+27*b*b) != 0).map fun (a,b) => modelTrace a b

def powerTrace (t : Int) : Nat → Int
  | 0 => 2
  | 1 => t
  | n+2 => t * powerTrace t (n+1) - 5 * powerTrace t n

def deg9pts (t : Int) : Int := 5^9-5^3-powerTrace t 9+powerTrace t 3

def H : Int := 2*5^2*(5^4-1)
def smoothCurves : Int := (traces.map fun t => H*(5+t)).sum / 8
def smoothPts : Int := (traces.map fun t => H*(5+t)*deg9pts t).sum / 8
def singularCurves : Int := H*5/2
def singularPts : Int := singularCurves*(5^9-5^3)
def nondegenerate : Int := 5^18-5^10*(5^2+1)+5^4
def residual : Int := nondegenerate-smoothPts-singularPts

theorem model_count : traces.length = 20 := by decide

theorem trace_histogram :
  ((List.range 9).map fun n => (traces.filter fun t => t == Int.ofNat n-4).length)
   = [1,2,3,2,4,2,3,2,1] := by decide

theorem mass_counts : smoothCurves = 390000 ∧ singularCurves = 78000 ∧
  smoothPts = 761743008000 ∧ singularPts = 152334000000 := by decide

theorem reducible_count :
  smoothCurves+singularCurves+(156*157/2+(15600-130)/2+(625-25)/2 : Int)
  = (5^9-1)/4 := by decide

theorem sidon_count : residual = H*92960460 := by decide

theorem rank_eight_count : (traces.map deg9pts).sum + 5*(5^9-5^3) = 4*12206250 := by decide

theorem progression_count : 5^9-5^3 = (16275:Nat)*5*(5^2-1) := by decide

#print axioms model_count
#print axioms trace_histogram
#print axioms mass_counts
#print axioms reducible_count
#print axioms sidon_count
#print axioms rank_eight_count
#print axioms progression_count
end SidonMass20
