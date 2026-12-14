import Std

/- Algebraic core of the multiplicity-sensitive exterior zero-cluster theorem.
   The analytic ingredients (germ filtration, normal families, Rouche) are proved
   in the accompanying manuscript, not asserted to be formalized here. -/
namespace ClusterBessel77

theorem valuation_triangle (e o : Int) :
    2*(e*(e-1)+o*o)-(e+o)*(e+o-1) = (e-o)*(e-o-1) := by grind

theorem heavier_even (d k m : Int) (hd : 1 ≤ d)
    (hk : k = d-1) (hm : 2*m = d*(d-1)) :
    2*m = k*(k+1) ∧ min d (1-d) = -k ∧ max d (1-d) = k+1 := by
  constructor
  · grind
  · omega

theorem heavier_odd (d k m : Int) (hd : d ≤ 0)
    (hk : k = -d) (hm : 2*m = d*(d-1)) :
    2*m = k*(k+1) ∧ min d (1-d) = -k ∧ max d (1-d) = k+1 := by
  constructor
  · grind
  · omega

-- The first unused valuation s, hence the power of x in the Euler product.
theorem first_gap (e o : Int) : min (2*e) (2*o+1) - (e+o) = min (e-o) (1-(e-o)) := by omega

-- L_k[y] = x*y'' + 2*(x-k)*y' - 2*k*y.
-- A_k[y] = x*y' + (x-2*k-1)*y.
-- The following universally quantified identity is L_(k+1) A_k =
-- (x*D + x-2*k-2) L_k, with y0..y3 representing the derivative jet.
theorem bessel_intertwining (x k y0 y1 y2 y3 : Int) :
    let A0 := x*y1+(x-2*k-1)*y0
    let A1 := x*y2+(x-2*k)*y1+y0
    let A2 := x*y3+(x-2*k+1)*y2+2*y1
    let L0 := x*y2+2*(x-k)*y1-2*k*y0
    let L1 := x*y3+(1+2*(x-k))*y2+(2-2*k)*y1
    x*A2+2*(x-k-1)*A1-2*(k+1)*A0 = x*L1+(x-2*k-2)*L0 := by
  dsimp
  grind

-- Direct integer-list recurrence and low-degree examples.
abbrev P := List Int
def coeff (p : P) (i : Nat) : Int := p[i]?.getD 0

def next (k : Nat) (p : P) : P :=
  (List.range (p.length+1)).map fun i =>
    (Int.ofNat i-2*Int.ofNat k-1)*coeff p i + (if i=0 then 0 else coeff p (i-1))

def Q : Nat → P
  | 0 => [1]
  | k+1 => next k (Q k)

def odeCoefficient (k : Nat) (p : P) (i : Nat) : Int :=
  (Int.ofNat (i+1))*(Int.ofNat i-2*Int.ofNat k)*coeff p (i+1) +
  2*(Int.ofNat i-Int.ofNat k)*coeff p i

theorem qExamples : Q 1 = [-1,1] ∧ Q 2 = [3,-3,1] ∧ Q 3 = [-15,15,-6,1] ∧ Q 4 = [105,-105,45,-10,1] := by decide

theorem constant_next (k : Nat) (p : P) : coeff (next k p) 0 = (-2*Int.ofNat k-1)*coeff p 0 := by
  simp [next, coeff]
  congr 1 <;> omega

-- If the previous two adjacent ODE coefficients vanish, then the new one
-- vanishes. This is the coefficient version of the intertwiner above.
theorem coefficient_step (i k a b c : Int) :
    let Lprev := (i)*(i-1-2*k)*a + 2*(i-1-k)*b
    let Lcur := (i+1)*(i-2*k)*c + 2*(i-k)*a
    let Acur := (i-2*k-1)*a+b
    let Anext := (i-2*k)*c+a
    (i+1)*(i-2*k-2)*Anext+2*(i-k-1)*Acur =
      (i-2*k-2)*Lcur + Lprev := by
  dsimp
  grind

#print axioms valuation_triangle
#print axioms heavier_even
#print axioms heavier_odd
#print axioms first_gap
#print axioms bessel_intertwining
#print axioms qExamples
#print axioms constant_next
#print axioms coefficient_step
end ClusterBessel77
