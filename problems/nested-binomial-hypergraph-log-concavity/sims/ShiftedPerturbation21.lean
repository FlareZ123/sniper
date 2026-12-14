import Std
import Lean

namespace ShiftedPerturbation21

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun a i => a * (n - i) / (i + 1)) 1

-- The fold invariant is C(n,i) before step i; every division is exact.
def coeff (t d k : Nat) : Int :=
  (List.range (k+1)).foldl (fun acc i =>
    let b := choose (k-i+t) t
    let x := if t % 2 = 0 then b else b+d-1
    let term : Int := Int.ofNat (choose (t*d+1) i * choose x d)
    if i % 2 = 0 then acc+term else acc-term) 0

def check3 (t : Nat) : Bool :=
  let L := 2*t-1
  let a := (List.range (L+1)).map (fun k => coeff t 3 k)
  a.all (fun v => v >= 0) &&
  (List.range (L-1)).all (fun i =>
    let x := a[i]!
    let y := a[i+1]!
    let z := a[i+2]!
    y*y >= x*z)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_three_edge : (List.range 17).all (fun i => check3 (i+3)) = true := by
  decide

theorem reserve (t c r : Nat) (hr : 1 ≤ r) (ht : 2*c*r ≤ t) :
    2*c*(t*r+1) ≤ (t+1)*(t+2) := by
  have h0 : 2*c ≤ 2*c*r := by
    simpa using Nat.mul_le_mul_left (2*c) hr
  have h1 := Nat.mul_le_mul_right t ht
  have h2 : 2*c ≤ t := Nat.le_trans h0 ht
  have h3 : 2*c*(t*r+1) = (2*c*r)*t + 2*c := by
    grind
  rw [h3]
  calc
    (2*c*r)*t + 2*c ≤ t*t+t := Nat.add_le_add h1 h2
    _ ≤ (t+1)*(t+2) := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul]
      omega

theorem boundary_gap : 3*39*39*4 > 2*40*5*41 := by decide

theorem first_odd_gap_positive (u : Nat) :
    0 < u^6 + 39*u^5 + 493*u^4 + 2769*u^3 + 7642*u^2 + 10080*u + 5040 := by omega

theorem first_odd_gap_identity (t : Int) :
    ( ((t+1)*(t+2)*(t+3) - 6*(3*t+1))^2 * 4
       - 3*((t+1)*(t+2))*((t+1)*(t+2)+2)*((t+1)*(t+2)+4)
       + 24*(3*t+1)*(t+1)*(t+2)*(t+3)
       - 72*(3*t+1)*(3*t) ) =
    t*(t-1)*(t^4+22*t^3+65*t^2-112*t-84) := by
  grind

theorem central_newton_identity (E k : Int) :
    (k+1)*(E-k+1)*E^2 - k*(E-k)*(E+2)^2 =
       (E+1)*(E-2*k)^2 := by grind

theorem perturbation_central (E a b : Int) (h : a*(E+1) ≤ b) :
    (b-a)*(E+2) ≥ (b+a)*E := by grind

theorem first_odd_gap_shift_identity (u : Int) :
    (u+3)*(u+2)*((u+3)^4+22*(u+3)^3+65*(u+3)^2-112*(u+3)-84) =
     u^6+39*u^5+493*u^4+2769*u^3+7642*u^2+10080*u+5040 := by grind

#print axioms central_newton_identity
#print axioms perturbation_central
#print axioms first_odd_gap_shift_identity
#print axioms finite_three_edge
#print axioms reserve
#print axioms boundary_gap
#print axioms first_odd_gap_positive
#print axioms first_odd_gap_identity

end ShiftedPerturbation21
