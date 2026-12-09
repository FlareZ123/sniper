import Std

/-! Finite core of the rank-one derivative restriction.
    Sign-support classification and the covariance bridge are written proofs. -/
namespace RankOneDerivative77
abbrev F := Fin 5

def signs (n : Nat) : Bool := n == 0 || n == 2 || n == 4

def allowed (r k n a : Nat) : Bool :=
  (r == 1 || r == 2) && k <= 5 && signs n && a <= n && a <= k && k-a <= 5-n && 4 <= r+k

def lambda (r k n a : Nat) : F :=
  -(6 : F) + 2*(Fin.ofNat 5 n) - 2*(Fin.ofNat 5 (r+k)) + 4*(Fin.ofNat 5 a)

def cov (r k n a : Nat) : Bool :=
  let l := lambda r k n a
  l*l == (Fin.ofNat 5 (r+k))+3

def cases : List (Nat × Nat × Nat × Nat) :=
  [1,2].flatMap fun r => (List.range 6).flatMap fun k =>
  [0,2,4].flatMap fun n => (List.range 6).filterMap fun a =>
  if allowed r k n a && cov r k n a then some (r,k,n,a) else none

theorem exact_scalar_cases : cases = [(1,5,0,0),(2,4,0,0),(2,4,4,3),(2,5,0,0)] := by decide

theorem nonsquare_four_five (w : F) : (w=4 ∨ w=0) → ∀ x : F, x*x ≠ w+3 := by
  revert w
  decide

theorem case_lambdas : cases.map (fun (r,k,n,a) => lambda r k n a) = [2,2,2,0] := by decide

-- Multiplicities of the sign/activation placements, with mark sign fixed +1.
theorem placement_count : 1+5+5*4+1 = (27 : Nat) := by decide

-- Character-sign sums of six signs of odd parity give exactly 0,+2,-2
-- after division by 2 in F5. (The three possible negative counts.)
theorem root_coordinates : ([1,3,5] : List Nat).map
    (fun n => (3 : F)*(6-2*(Fin.ofNat 5 n))) = [2,0,3] := by decide

theorem covariance_ratio (c b : F) (hc : c ≠ 0)
    (h : c*2*2*2+b*2=0) : b=c := by
  revert c b
  decide

#print axioms exact_scalar_cases
#print axioms nonsquare_four_five
#print axioms case_lambdas
#print axioms placement_count
#print axioms root_coordinates
#print axioms covariance_ratio
end RankOneDerivative77
