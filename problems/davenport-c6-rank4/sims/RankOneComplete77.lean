import Std

namespace RankOneComplete77

abbrev F := Fin 5

def cube (x : F) : F := x*x*x
def fourth (x : F) : F := x*x*x*x

theorem transverseIntegral : ∀ r : F, fourth (r+1) - fourth (r-1) = 3*(cube r+r) := by decide

theorem transverseMixed : ∀ r : F, fourth (r+2) - fourth (r-2) = cube r-r := by decide

theorem kernelIntegral : ∀ x r : F,
    (x+3)*(cube r+r)-(x-3)*(cube r+r)=cube r+r := by decide

theorem kernelMixed : ∀ x r : F,
    (x+3)*(cube (r+1)+(r+1))-(x-3)*(cube (r-1)+(r-1))
      = x*(r*r-1)+cube r-r := by decide

theorem singletonCoeff : ∀ h : F, (h=0 ∨ h=1 ∨ h=4) →
    cube h + 6*h - 3*h = -h := by decide

def placements : List (Nat × Nat × Nat × Nat × Nat) :=
  (List.range 2).flatMap fun (r0 : Nat) =>
  (List.range 6).flatMap fun (k : Nat) =>
  [0,2,4].flatMap fun (n : Nat) =>
  (List.range 6).filterMap fun (a : Nat) =>
    let r := r0+1
    let w := r+k
    let lam := ((-6 : Int)+2*(Int.ofNat n)-2*(Int.ofNat w)+4*(Int.ofNat a))%5
    if a ≤ k ∧ a ≤ n ∧ k-a ≤ 5-n ∧ 4 ≤ w ∧ lam*lam%5 = (Int.ofNat (w+3))%5
    then some (r,k,n,a,lam.toNat) else none

theorem exactPlacements : placements = [(1,5,0,0,2),(2,4,0,0,2),(2,4,4,3,2),(2,5,0,0,0)] := by decide

#print axioms transverseIntegral
#print axioms transverseMixed
#print axioms kernelIntegral
#print axioms kernelMixed
#print axioms singletonCoeff
#print axioms exactPlacements

end RankOneComplete77
