import Std
namespace EvenBranches109
def f : Nat → Nat × Nat
  | 0 => (1,0)
  | 1 => (1,0)
  | 2 => (1,1)
  | n+3 => let a := f (n+1); let b := f n
           (a.1+b.1, a.2+b.2+a.1+b.1)
def joinCheck (a b : Nat) : Bool :=
  let x := f a; let y := f b; let z := f (a+b+1)
  let l := z.2*x.1*y.1; let r := z.1*(x.2*y.1+x.1*y.2)
  l >= r && (l == r) == ((a == 0 && (b == 0 || b == 2)) || (a == 2 && (b == 0 || b == 2)))
def twoCheck (a b : Nat) : Bool :=
  let x := f a; let y := f b; let z := f (a+b-2)
  (z.1+z.2)*x.1*y.1 > z.1*(x.2*y.1+x.1*y.2)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem joinFinite : (List.range 25).all (fun a => (List.range 25).all (joinCheck a)) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem twoFinite : (List.range 22).all (fun a => (List.range 22).all (fun b => twoCheck (a+3) (b+3))) = true := by decide
theorem defect_payment (k D F E : Int) (h1 : E ≤ F) (h2 : F ≤ D) : k-D+E ≤ k := by omega
theorem choices (s b c : Nat) (hs : 1 ≤ s) (h1 : s-1 ≤ b) (h2 : 1 ≤ c) : s ≤ b+c := by omega
theorem weightPenalty (C W W0 A B : Int) (hc : 0 ≤ C) (hw : W0 ≤ W) (hab : B ≤ A) :
    (C*A+W*B)*(C+W0) ≤ (C*A+W0*B)*(C+W) := by
  have h : 0 ≤ C * (W-W0) * (A-B) := Int.mul_nonneg (Int.mul_nonneg hc (by omega)) (by omega)
  grind
#print axioms joinFinite
#print axioms twoFinite
#print axioms defect_payment
#print axioms choices
#print axioms weightPenalty
end EvenBranches109
