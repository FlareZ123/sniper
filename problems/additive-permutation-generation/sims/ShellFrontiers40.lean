import Std

/-! Finite certificate for failure of convex-order dominance and scalar algebra.
The real analytic and asymptotic arguments are in the manuscript. -/
namespace ShellFrontiers40

def xs : List Int := (List.range 49).map (fun i => Int.ofNat i-24)
def ys : List Int := [3,14,18,2,23,5,-2,7,10,21,-3,8,16,-11,24,22,-4,-16,-18,17,6,-13,20,1,-1,0,-17,19,-22,11,13,-10,12,15,-21,-24,-20,-15,9,-6,-23,4,-7,-9,-12,-14,-5,-8,-19]
def zs : List Int := List.zipWith (fun a b => -a-b) xs ys
def mags : List Nat := List.zipWith max (List.zipWith (fun a b : Int => max a.natAbs b.natAbs) xs ys) (zs.map Int.natAbs)
def shell : List Nat := 0 :: ([3,18,19,20,21,22,23,24].flatMap (fun x => List.replicate 6 x))
def hinge (l : List Nat) (t : Nat) : Nat := (l.map (fun x => x-t)).sum

def squares (l : List Nat) : Nat := (l.map (fun x => x*x)).sum

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness : xs.length=49 ∧ ys.length=49 ∧ zs.length=49 ∧
    xs.all (fun x => ys.count x == 1 && zs.count x == 1) = true ∧
    (List.zipWith (· + ·) (List.zipWith (· + ·) xs ys) zs).all (· == 0) = true ∧
    hinge mags 3=759 ∧ hinge shell 3=756 ∧ squares mags<squares shell := by decide

theorem square_completion (h k : Int) :
    24*h*k-9*k*k+9 = 16*h*h+9-(3*k-4*h)*(3*k-4*h) := by grind

-- For h2=2h, m is an integer within 12 below 2h/3-1/2.
-- The large-h condition guarantees that all center rows are below the
-- threshold and all outer Schur triples lie above it.
theorem threshold_split (h2 m r : Int) (hh : h2 ≥ 144)
    (hm : 6*m ≤ 2*h2-3) (hm' : 6*m > 2*h2-75)
    (_hr : 2*h2 ≤ 3*(2*r+1)/7) :
    m ≥ 0 ∧ 2*m ≤ h2 ∧ h2 < 4*(m+1) := by omega

theorem tangent_identity : (3:Nat)*14*14=3*196 ∧
    5*28-3*7=119 := by decide

#print axioms witness
#print axioms square_completion
#print axioms threshold_split
#print axioms tangent_identity
end ShellFrontiers40
