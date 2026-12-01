import Std

/- Kernel-checked polynomial certificate for the m=3 critical-tilt bound.
   No Mathlib, native_decide, or extra axioms. The analytic passage from
   this inequality to log-convexity is in rising-numerical-refinement-agent16.md. -/

def fluxPoly (n i : Int) : Int :=
  let N := 2*n*(n+1-i*(i+1))+i^3-i
  let K := 3*n*(n+1)
  (2*N+K*i)*(2*n-i)^2*(2*n-i-2)-8*K*(i+1)*(n-i)^2*(n+1-i)

macro "prove_pospoly" : tactic => `(tactic| repeat first | apply Int.add_nonneg | apply Int.mul_nonneg | apply Int.pow_nonneg | assumption | decide)

private theorem small0 (x : Int) (hx : 0 ≤ x) : 0 ≤ fluxPoly (x+12) 0 := by
  rw [show fluxPoly (x+12) 0 = 8*x^5 + 432*x^4 + 9160*x^3 + 94752*x^2 + 473472*x + 898560 by unfold fluxPoly; grind]
  prove_pospoly

private theorem small1 (x : Int) (hx : 0 ≤ x) : 0 ≤ fluxPoly (x+12) 1 := by
  rw [show fluxPoly (x+12) 1 = 8*x^5 + 380*x^4 + 6886*x^3 + 57733*x^2 + 207963*x + 191988 by unfold fluxPoly; grind]
  prove_pospoly

private theorem small2 (x : Int) (hx : 0 ≤ x) : 0 ≤ fluxPoly (x+12) 2 := by
  rw [show fluxPoly (x+12) 2 = 8*x^5 + 336*x^4 + 5336*x^3 + 38640*x^2 + 116192*x + 73920 by unfold fluxPoly; grind]
  prove_pospoly

private theorem small3 (x : Int) (hx : 0 ≤ x) : 0 ≤ fluxPoly (x+12) 3 := by
  rw [show fluxPoly (x+12) 3 = 8*x^5 + 300*x^4 + 4570*x^3 + 37845*x^2 + 185247*x + 437940 by unfold fluxPoly; grind]
  prove_pospoly

private theorem small4 (x : Int) (hx : 0 ≤ x) : 0 ≤ fluxPoly (x+12) 4 := by
  rw [show fluxPoly (x+12) 4 = 8*x^5 + 272*x^4 + 4648*x^3 + 55072*x^2 + 391680*x + 1140480 by unfold fluxPoly; grind]
  prove_pospoly

private theorem large (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ fluxPoly (x+y+6) (x+5) := by
  rw [show fluxPoly (x+y+6) (x+5) = x^6 + 8*x^5*y + 39*x^5 + 27*x^4*y^2 + 267*x^4*y + 636*x^4 + 26*x^3*y^3 + 646*x^3*y^2 + 3452*x^3*y + 5498*x^3 + 4*x^2*y^4 + 402*x^2*y^3 + 5564*x^2*y^2 + 21534*x^2*y + 26333*x^2 + 24*x*y^4 + 1886*x*y^3 + 20162*x*y^2 + 64372*x*y + 65647*x + 8*y^5 + 12*y^4 + 2462*y^3 + 25209*y^2 + 72815*y + 65814 by unfold fluxPoly; grind]
  prove_pospoly

theorem fluxPoly_nonneg (n i : Int) (hn : 12 ≤ n) (hi : 0 ≤ i) (hin : i < n) :
    0 ≤ fluxPoly n i := by
  have hx : 0 ≤ n-12 := by omega
  have hn' : n-12+12 = n := by omega
  by_cases hsmall : i ≤ 4
  · have hcases : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
    rcases hcases with h|h|h|h|h
    · rw [h]; simpa only [hn'] using small0 (n-12) hx
    · rw [h]; simpa only [hn'] using small1 (n-12) hx
    · rw [h]; simpa only [hn'] using small2 (n-12) hx
    · rw [h]; simpa only [hn'] using small3 (n-12) hx
    · rw [h]; simpa only [hn'] using small4 (n-12) hx
  · have h1 : 0 ≤ i-5 := by omega
    have h2 : 0 ≤ n-i-1 := by omega
    have e1 : i-5+(n-i-1)+6 = n := by omega
    have e2 : i-5+5 = i := by omega
    simpa only [e1,e2] using large (i-5) (n-i-1) h1 h2

#print axioms fluxPoly_nonneg

def fac (n : Nat) : Nat := (List.range n).foldl (fun a h => a * (h+1)) 1

def chooseInt (n k : Nat) : Int := Int.ofNat (fac n / (fac k * fac (n-k)))

def numP (n i : Int) : Int := 2*n*(n+1-i*(i+1))+i^3-i

def denP (n i : Int) : Int := (n+1)*(n+1-i)*(2*n-i)*(2*n-1-i)

def clearedTangent (n : Nat) : Int :=
  (List.range (n+1)).foldl (fun (a : Int) (i : Nat) =>
    let di := (List.range (n+1)).foldl (fun (p : Int) (j : Nat) => if i=j then p else p*denP n j) 1
    a + ((2:Int)^i * chooseInt (2*n-i) (n-i))^3 * numP n i * di) 0

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem finite_tangent : (List.range 9).all (fun n => decide (0 < clearedTangent (n+3))) = true := by decide

#print axioms finite_tangent

theorem numP_identity (n i : Int) :
  numP n i = n*(n-i)*(2*n+2-i)*(2*n+1-i)-denP n i := by
  unfold numP denP
  grind

theorem endpoint_identity (n : Int) : numP n n = -denP n n := by
  rw [numP_identity]
  grind

theorem n2_radical_comparison : (10:Int)^3 > 31^2 := by decide

#print axioms numP_identity
#print axioms endpoint_identity
#print axioms n2_radical_comparison
