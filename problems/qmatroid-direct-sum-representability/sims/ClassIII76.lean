import Lean

def gauss62 (q : Nat) : Nat := ((q^6-1)*(q^5-1))/((q^2-1)*(q-1))
def linesIII (q : Nat) : Nat := q^2*(gauss62 q-(q^3+1)*(q^2+q+1))

theorem ternary_line_count : linesIII 3 = 95823 := by decide
theorem quaternary_line_count : linesIII 4 = 1467648 := by decide
theorem ternary_pair_count : 2184 * 27 * linesIII 3 = 5650490664 := by decide
theorem quaternary_pair_count : 14588 * 64 * linesIII 4 = 1370243137536 := by decide
-- Of the 4^9-4^3 possible theta, exactly 2^9-2^3 have absolute degree 9;
-- all others have degree 18.
theorem theta_orbits4 : (2^9-2^3)/9+(4^9-4^3-(2^9-2^3))/18 = (14588 : Nat) := by decide

namespace TernaryWitness
-- Codes in base 3, then the tower with z^3=1+2*z^2, t^3=1+6*t^2.
def ea (a b : Nat) : Nat := (a+b)%3 + 3*((a/3+b/3)%3) + 9*((a/9+b/9)%3)
def em (a b : Nat) : Nat :=
  let a0 := a%3; let a1 := a/3%3; let a2 := a/9%3
  let b0 := b%3; let b1 := b/3%3; let b2 := b/9%3
  let c3 := a1*b2+a2*b1; let c4 := a2*b2
  (a0*b0+c3+2*c4)%3 + 3*((a0*b1+a1*b0+c4)%3) + 9*((a0*b2+a1*b1+a2*b0+2*c3+c4)%3)
def ka (a b : Nat) : Nat := ea (a%27) (b%27) + 27*ea (a/27%27) (b/27%27) + 729*ea (a/729) (b/729)
def km (a b : Nat) : Nat :=
  let a0 := a%27; let a1 := a/27%27; let a2 := a/729%27
  let b0 := b%27; let b1 := b/27%27; let b2 := b/729%27
  let c3 := ea (em a1 b2) (em a2 b1); let c4 := em a2 b2
  ea (em a0 b0) (ea c3 (em 6 c4)) + 27*ea (ea (em a0 b1) (em a1 b0)) c4 + 729*ea (ea (em a0 b2) (ea (em a1 b1) (em a2 b0))) (ea (em 6 c3) (em (em 6 6) c4))
def cubicE : Bool := (List.range 3).all fun x => x^3%3 != (1+2*x*x)%3
def cubicK : Bool := (List.range 27).all fun x => em (em x x) x != ea 1 (em 6 (em x x))
def span4 (b : List Nat) : List Nat := (List.range 81).map fun i =>
  (List.range 4).foldl (fun x j => ka x (km (i/3^j%3) b[j]!)) 0
def proj (x : Nat) : Nat := min x (km 2 x)
def points (b : List Nat) : List Nat := ((span4 b).filter (· != 0) |>.map proj).eraseDups

def A : List Nat := [1,12,1005,6972]
def B : List Nat := [1612,4779,13402,5414]
def prods : List Nat := (points A).flatMap fun a => (points B).map fun b => proj (km a b)

theorem irreducible_cubics : cubicE = true ∧ cubicK = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem projective_sizes : (points A).length = 40 ∧ (points B).length = 40 := by decide
-- Explicit compiler trust for the larger exhaustive literal product calculation.
theorem distinct_products : prods.eraseDups.length = 1600 ∧ !prods.contains 0 = true := by native_decide
end TernaryWitness

#print axioms ternary_line_count
#print axioms quaternary_line_count
#print axioms ternary_pair_count
#print axioms quaternary_pair_count
#print axioms theta_orbits4
#print axioms TernaryWitness.irreducible_cubics
#print axioms TernaryWitness.projective_sizes
#print axioms TernaryWitness.distinct_products
