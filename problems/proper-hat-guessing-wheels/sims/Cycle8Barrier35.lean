import Std
namespace Cycle8Barrier35

def guess (a b : Fin 8) : Fin 8 := if b = a+1 then a+2 else a+1

theorem legal : ∀ a b : Fin 8, guess a b ≠ a ∧ guess a b ≠ b := by decide

theorem local_hit : ∀ a b c : Fin 8, a ≠ b → b ≠ c →
    (guess a c = b ↔ (b-a = 1 ∨ (b-a = 2 ∧ c-b = 7))) := by decide

-- Number of words on residues 2,...,7 with a prescribed sum in Z/8.
def residues : List (Fin 8) := [2,3,4,5,6,7]
def row0 : Array Nat := #[1,0,0,0,0,0,0,0]
def step (v : Array Nat) : Array Nat :=
  ((List.finRange 8).map (fun r => (residues.map (fun x => v[(r-x).val]!)).sum)).toArray
def row : Nat → Array Nat
  | 0 => row0
  | n+1 => step (row n)
def count (n : Nat) (r : Fin 8) : Nat := (row n)[r.val]!

theorem convolution_values : count 7 0 = 35007 ∧ count 5 7 = 976 ∧ count 3 6 = 28 ∧ count 1 5 = 1 := by decide

-- Inclusion-exclusion over forced pairs (2,7). Adjacent forced pairs conflict;
-- the independent-edge set counts on C7 are 1,7,14,7.
def independent (mask : Fin 128) : Bool :=
  (List.finRange 7).all (fun i => !(mask.val.testBit i.val && mask.val.testBit (i+1).val))
def weight (mask : Fin 128) : Nat := (List.finRange 7).countP (fun i => mask.val.testBit i.val)
def icoeff (k : Nat) : Nat := (List.finRange 128).countP (fun m => independent m && weight m == k)
theorem independent_counts : icoeff 0 = 1 ∧ icoeff 1 = 7 ∧ icoeff 2 = 14 ∧ icoeff 3 = 7 ∧ icoeff 4 = 0 ∧ icoeff 5 = 0 ∧ icoeff 6 = 0 ∧ icoeff 7 = 0 := by decide

def IE : Int := Int.ofNat (icoeff 0 * count 7 0) - Int.ofNat (icoeff 1 * count 5 7) + Int.ofNat (icoeff 2 * count 3 6) - Int.ofNat (icoeff 3 * count 1 5)
theorem exact_IE : IE = 28560 ∧ 8 * IE = 228480 := by decide
#print axioms legal
#print axioms local_hit
#print axioms convolution_values
#print axioms independent_counts
#print axioms exact_IE
end Cycle8Barrier35
