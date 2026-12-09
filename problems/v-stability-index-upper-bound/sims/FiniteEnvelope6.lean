import Std

/-! Literal exponent-vector verification for an identical-support finite socle envelope. -/
namespace FiniteEnvelope6

abbrev Vec := Nat × Nat × Nat

def coordLE (a b : Vec) : Bool :=
  a.1 <= b.1 && a.2.1 <= b.2.1 && a.2.2 <= b.2.2

def mixed (s t : Nat) : Vec := (s + 9*t, 4*s+4*t, 9*s+t)

def fits (a : Vec) (k s t : Nat) : Bool :=
  let z := mixed s t
  s+t <= k && coordLE z a &&
    k <= s+t+(a.1-z.1)/14+(a.2.1-z.2.1)/14+(a.2.2-z.2.2)/14

/-- Membership in the k-th power, in the finite count-capacity model.
    The algebraic bridge is a product with s and t mixed factors and exactly
    k-s-t pure factors, distributed among the three residual capacities. -/
def member (a : Vec) (k : Nat) : Bool :=
  (List.range (k+1)).any fun s => (List.range (k+1)).any fun t => fits a k s t

def a : Vec := (50,29,50)

def increment (b : Vec) (i : Fin 3) (m : Nat) : Vec :=
  if i.val = 0 then (b.1+m,b.2.1,b.2.2)
  else if i.val = 1 then (b.1,b.2.1+m,b.2.2)
  else (b.1,b.2.1,b.2.2+m)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_socle : member a 9 = false ∧
    (∀ i : Fin 3, member (increment a i 1) 9 = true) ∧
    a.1+a.2.1+a.2.2+1 = 14*9+4 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_axes_blocked : ∀ i : Fin 3, member (increment a i 14) 10 = true := by decide

/-- A reduction replaces a nonempty number of mixed factors by pure factors,
    preserving the exact exponent vector and total length. -/
def reduces (s t : Nat) : Bool :=
  let k := s+t
  let z := mixed s t
  (List.range k).any fun r => (List.range k).any fun w =>
    let b := mixed r w
    r+w < k && coordLE b z &&
    (z.1-b.1)%14 == 0 && (z.2.1-b.2.1)%14 == 0 && (z.2.2-b.2.2)%14 == 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem reduction_19_20 : reduces 6 13 = false ∧
    ((List.range 21).all fun s => reduces s (20-s)) = true := by decide

/-- Scaling a degree-d exponent ideal by m preserves the literal inequality
    c ≤ a, under the socle embedding a ↦ m(a+1)-1. -/
theorem scaling_comparison (m c b : Nat) (hm : 0 < m) :
    m*c ≤ m*(b+1)-1 ↔ c ≤ b := by
  have hpos : 0 < m*(b+1) := Nat.mul_pos hm (by omega)
  constructor
  · intro h
    by_cases hbc : c ≤ b
    · exact hbc
    · have hb : b+1 ≤ c := by omega
      have hh := Nat.mul_le_mul_left m hb
      omega
  · intro h
    have hh := Nat.mul_le_mul_left m h
    rw [Nat.mul_add, Nat.mul_one] at *
    omega

/-- The selected augmented coordinate uses m(b+1) instead of m(b+1)-1. -/
theorem scaling_augmentation (m c b : Nat) (hm : 0 < m) :
    m*c ≤ m*(b+1) ↔ c ≤ b+1 := by
  exact Nat.mul_le_mul_left_iff hm

#print axioms literal_socle
#print axioms all_axes_blocked
#print axioms reduction_19_20
#print axioms scaling_comparison
#print axioms scaling_augmentation
end FiniteEnvelope6
