import Std
namespace FiveGraph69

def pop (a : Fin 8) : Nat :=
  (if a.val.testBit 0 then 1 else 0) + (if a.val.testBit 1 then 1 else 0) + (if a.val.testBit 2 then 1 else 0)
def common (a b : Fin 8) : Nat :=
  (if a.val.testBit 0 && b.val.testBit 0 then 1 else 0) +
  (if a.val.testBit 1 && b.val.testBit 1 then 1 else 0) +
  (if a.val.testBit 2 && b.val.testBit 2 then 1 else 0)

def patterns : List (Nat × Nat × Nat × Bool) := [
  (0,0,0,false), (0,0,0,true),
  (0,1,0,false), (0,1,0,true),
  (0,2,0,false), (0,2,0,true),
  (1,1,0,false), (1,1,0,true),
  (1,1,1,false), (1,1,1,true),
  (1,2,0,false), (1,2,0,true),
  (1,2,1,false), (1,2,1,true),
  (2,2,1,false), (2,2,1,true), (2,2,2,false)]

theorem patternExhaustive : ∀ a b : Fin 8, ∀ e : Bool,
    pop a ≤ pop b → pop b ≤ 2 → (e = true → common a b ≤ 1) →
    (pop a, pop b, common a b, e) ∈ patterns := by decide +kernel

def clades : Fin 5 → Nat
  | 0 => 3   -- 12
  | 1 => 12  -- 34
  | 2 => 15  -- 1234
  | 3 => 20  -- 35
  | 4 => 29  -- 1345

def compatible (a b : Nat) : Bool :=
  (a &&& b == 0) || (a &&& b == a) || (a &&& b == b)
def desired (a b : Fin 5) : Bool :=
  (a == b) || (a.val < 3 && b.val < 3) ||
  (a.val == 0 && b.val == 3) || (a.val == 3 && b.val == 0) ||
  (a.val == 1 && b.val == 4) || (a.val == 4 && b.val == 1) ||
  (a.val == 3 && b.val == 4) || (a.val == 4 && b.val == 3)

theorem houseCompatibility : ∀ a b : Fin 5, compatible (clades a) (clades b) = desired a b := by decide +kernel

#print axioms patternExhaustive
#print axioms houseCompatibility
end FiveGraph69
