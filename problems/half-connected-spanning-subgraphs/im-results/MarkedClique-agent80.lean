import Std

/- Finite arithmetic certificate for the analytic marked-clique theorem.
   The general graph enumeration and binomial-convolution argument is in the proof note. -/
namespace MarkedClique

def mul (a b : List Nat) : List Nat :=
  (List.range 7).map fun k => ((List.range 7).foldl (fun s i => s + a[i]! * b[(k+7-i)%7]!) 0)%7

def ident : List Nat := [1,0,0,0,0,0,0]
def A : List Nat := [0,6,3,0,6,0,0]
def F : List Nat := [1,0,1,6,4,4,6]
def shift (a : List Nat) (k : Nat) : List Nat :=
  (List.range 7).map fun i => (a[i]! * i^k)%7

def eval (a : List Nat) (k : Nat) : Nat :=
  ((List.range 7).foldl (fun s i => s + a[i]! * i^k) 0)%7

def signature (sizes : List Nat) (k : Nat) : Nat :=
  eval (sizes.foldl (fun a s => mul a (shift F (s-1))) ident) k

theorem A_expansion : (List.range 6).all (fun n => eval A n == 2^(n*(n-1)/2)%7) = true := by decide

theorem root_component : mul F A = shift A 1 := by decide

theorem r1 : signature [1] 6 = 0 := by decide
theorem r2 : [signature [2] 5,signature [1,1] 5] = [0,0] := by decide
theorem r3 : [signature [3] 4,signature [1,2] 4,signature [1,1,1] 4] = [0,0,0] := by decide
theorem r4 : [signature [4] 3,signature [1,3] 3,signature [2,2] 3,
  signature [1,1,2] 3,signature [1,1,1,1] 3] = [0,5,2,0,5] := by decide

theorem join_r4 : [(4*5+3*2+5)%7,(4*5+2*2)%7,(3*5+3*2)%7,(2*5+2*2)%7,0] = [3,3,0,0,0] := by decide

end MarkedClique
