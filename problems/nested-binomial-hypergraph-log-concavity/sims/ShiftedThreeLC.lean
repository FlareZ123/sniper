import Std

/- Exact finite residual for the shifted three-edge theorem.
   The multiplicative choose recursion takes C(n,i) to C(n,i+1)
   by exact natural division. The finite theorem uses native_decide;
   its compiler-backed axiom is explicitly printed below. -/
namespace ShiftedThreeLC

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun a i => a * (n-i) / (i+1)) 1

def value (t n : Nat) : Nat :=
  choose (choose (n+t) t + (if t % 2 = 1 then 2 else 0)) 3

def coeff (t k : Nat) : Int :=
  (List.range (k+1)).foldl (fun a j =>
    let b : Int := Int.ofNat (choose (3*t+1) j * value t (k-j))
    if j % 2 = 0 then a+b else a-b) 0

def positiveIndex (t k : Nat) : Bool :=
  if t = 1 then k == 0 else
    decide (k < 2*t) && (t % 2 == 1 || k > 0)

def check (t : Nat) : Bool :=
  let e := 2*t
  let h := (List.range (e+1)).map (coeff t)
  ((List.range (e+1)).all (fun k =>
    let a := h[k]!
    if positiveIndex t k then decide (a > 0) else a == 0)) &&
  ((List.range (e-1)).all (fun i =>
    let k := i+1
    let a := h[i]!
    let b := h[k]!
    let c := h[i+2]!
    let lhs := b*b * Int.ofNat (k*(e-k))
    let rhs := a*c * Int.ofNat ((k+1)*(e-k+1))
    let ordinary := if a*c > 0 then decide (b*b > a*c)
                    else decide (b*b >= a*c)
    let normalized := if t >= 3 && t % 2 == 1 && k == 1 then
      decide (lhs < rhs)
      else if a*c > 0 then decide (lhs > rhs) else decide (lhs >= rhs)
    ordinary && normalized))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_residual : (List.range 23).all (fun i => check (i+1)) = true := by
  native_decide

#print axioms finite_residual

-- Rational arithmetic bounds used for the analytic large-t proof.
theorem edge_margin : (3 : Nat) * 49^2 * 4 > 2 * 50 * 5 * 51 := by decide
-- t >= 24: (t-1)(t-2)-10(2t+1) = u^2+25u+16 for t=u+24.
theorem eps_margin_identity (u : Nat) :
  (u+23)*(u+22) = 10*(2*(u+24)+1) + (u*u+25*u+16) := by
  simp [Nat.add_mul, Nat.mul_add]; omega

#print axioms edge_margin
#print axioms eps_margin_identity
end ShiftedThreeLC
