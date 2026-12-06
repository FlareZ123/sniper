import Std
namespace BinaryTorsion24
open Lean.Grind
open Lean.Grind.AddCommMonoid Lean.Grind.AddCommGroup
variable {M : Type} [IntModule M]

def binaryPrefix (bit : Nat → Int) : Nat → Int
  | 0 => 1
  | i+1 => 2 * binaryPrefix bit i + bit i

theorem binary_step (p b : Int) (x : M) :
    (2*p+b) • x = p • x + p • x + b • x := by
  have h : 2*p+b = (p+p)+b := by omega
  rw [h,IntModule.add_zsmul,IntModule.add_zsmul]

theorem constant_x (X : Nat → M) (h : ∀ i, X (i+1)=X i) :
    ∀ i, X i=X 0 := by
  intro i
  induction i with
  | zero => rfl
  | succ i ih => exact (h i).trans ih

theorem binary_forward (bit : Nat → Int) (X Y : Nat → M)
    (hx : ∀ i, X (i+1)=X i) (h0 : Y 0=X 0)
    (hy : ∀ i, Y (i+1)=Y i+Y i+bit i • X (i+1)) :
    ∀ i, Y i=binaryPrefix bit i • X 0 := by
  intro i
  induction i with
  | zero => rw [binaryPrefix, IntModule.one_zsmul, h0]
  | succ i ih => rw [hy i,ih,constant_x X hx (i+1),binaryPrefix,binary_step]

theorem terminal (bit : Nat → Int) (X Y : Nat → M)
    (hx : ∀ i, X (i+1)=X i) (h0 : Y 0=X 0)
    (hy : ∀ i, Y (i+1)=Y i+Y i+bit i • X (i+1)) (k : Nat)
    (hfin : Y k=0) : binaryPrefix bit k • X 0=0 := by
  rw [← binary_forward bit X Y hx h0 hy k,hfin]

theorem binary_reverse (bit : Nat → Int) (x : M) (k : Nat)
    (h : binaryPrefix bit k • x=0) :
    (∀ i : Nat, (fun _ : Nat => x) (i+1) = (fun _ : Nat => x) i) ∧
    binaryPrefix bit 0 • x=x ∧
    (∀ i, binaryPrefix bit (i+1) • x=binaryPrefix bit i • x+binaryPrefix bit i • x+bit i • x) ∧
    binaryPrefix bit k • x=0 := by
  exact ⟨fun _ => rfl, IntModule.one_zsmul x, fun i => binary_step (binaryPrefix bit i) (bit i) x,h⟩

#print axioms binary_step
#print axioms constant_x
#print axioms binary_forward
#print axioms terminal
#print axioms binary_reverse
end BinaryTorsion24
