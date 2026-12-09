import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace Cubic54

def digit (a i : Nat) : Nat := a / (3^i) % 3
def enc (a b c : Nat) : Nat := a%3 + 3*(b%3) + 9*(c%3)
def add (a b : Nat) : Nat := enc (digit a 0 + digit b 0) (digit a 1 + digit b 1) (digit a 2 + digit b 2)
def mul (a b : Nat) : Nat :=
  let a0 := digit a 0; let a1 := digit a 1; let a2 := digit a 2
  let b0 := digit b 0; let b1 := digit b 1; let b2 := digit b 2
  let c0 := a0*b0; let c1 := a0*b1+a1*b0; let c2 := a0*b2+a1*b1+a2*b0
  let c3 := a1*b2+a2*b1; let c4 := a2*b2
  enc (c0+2*c3) (c1+c3+2*c4) (c2+c4)

def neg (a : Nat) := add a a
def cube (a : Nat) := mul (mul a a) a
def proj : List Nat := (List.range 27).filter fun z => z != 0 && z < neg z

def mask2 (a b : Nat) : Nat := (List.range 9).foldl (fun m i => m + 2^(add (mul (i%3) a) (mul (i/3) b))) 0
def orbit : List Nat := ((List.range 27).drop 1).map fun c => mask2 c (mul c 3)

theorem carrier_orbit_size : orbit.eraseDups.length = 13 := by decide

theorem carrier_orbit_covers (a b : Fin 27) :
    a.val ≠ 0 → b.val ≠ 0 → b.val ≠ a.val → b.val ≠ neg a.val → mask2 a.val b.val ∈ orbit := by
  revert a b
  decide

theorem carrier_partial_kernel_obstruction (k : Fin 4) (hk : k.val = 1 ∨ k.val = 2) :
    ¬ ((3^k.val-1)/2+1 = 1 ∨ (3^k.val-1)/2+1 = 4 ∨ (3^k.val-1)/2+1 = 13) := by
  rcases hk with h | h <;> simp [h]

def linOK (a b c : Nat) : Bool := proj.all fun z => add (add (mul a z) (mul b (cube z))) (mul c (cube (cube z))) != 0

def count (a : Nat) : Nat := ((List.range 27).flatMap fun b => (List.range 27).map fun c => (b,c)).countP fun (b,c) => linOK a b c

theorem lin_count_zero : count 0 = 390 := by decide
-- The nonzero-a count is checked independently of the zero coefficient case.
theorem lin_count_one : count 1 = 417 := by decide

#print axioms carrier_orbit_size
#print axioms carrier_orbit_covers
#print axioms carrier_partial_kernel_obstruction
#print axioms lin_count_zero
#print axioms lin_count_one
end Cubic54
