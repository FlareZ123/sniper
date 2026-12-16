import Std

namespace SignedCube37

-- V r is the integer-valued function space on a Boolean r-cube.
inductive V : Nat -> Type where
  | leaf : Int -> V 0
  | node : V r -> V r -> V (r+1)
open V

def add : (r : Nat) -> V r -> V r -> V r
  | 0, leaf x, leaf y => leaf (x+y)
  | r+1, node x₁ x₂, node y₁ y₂ => node (add r x₁ y₁) (add r x₂ y₂)

def neg : (r : Nat) -> V r -> V r
  | 0, leaf x => leaf (-x)
  | r+1, node x₁ x₂ => node (neg r x₁) (neg r x₂)

def smul : (r : Nat) -> Int -> V r -> V r
  | 0, a, leaf x => leaf (a*x)
  | r+1, a, node x₁ x₂ => node (smul r a x₁) (smul r a x₂)

def zero : (r : Nat) -> V r
  | 0 => leaf 0
  | r+1 => node (zero r) (zero r)

-- Huang's signed adjacency operator, block form [S I; I -S].
def signed : (r : Nat) -> V r -> V r
  | 0, _ => leaf 0
  | r+1, node x₁ x₂ => node (add r (signed r x₁) x₂)
                             (add r x₁ (neg r (signed r x₂)))

theorem add_assoc (r : Nat) (x y z : V r) :
    add r (add r x y) z = add r x (add r y z) := by
  induction r with
  | zero => cases x; cases y; cases z; simp [add, Int.add_assoc]
  | succ r ih => cases x; cases y; cases z; simp [add, ih]

theorem add_comm (r : Nat) (x y : V r) : add r x y = add r y x := by
  induction r with
  | zero => cases x; cases y; simp [add, Int.add_comm]
  | succ r ih => cases x; cases y; simp [add, ih]

theorem add_neg (r : Nat) (x : V r) : add r x (neg r x) = zero r := by
  induction r with
  | zero => cases x; simp [add, neg, zero]; omega
  | succ r ih => cases x; simp [add, neg, zero, ih]

theorem add_zero (r : Nat) (x : V r) : add r x (zero r) = x := by
  induction r with
  | zero => cases x; simp [add, zero]
  | succ r ih => cases x; simp [add, zero, ih]

theorem neg_add (r : Nat) (x y : V r) :
    neg r (add r x y) = add r (neg r x) (neg r y) := by
  induction r with
  | zero => cases x; cases y; simp [add, neg, Int.neg_add]
  | succ r ih => cases x; cases y; simp [add, neg, ih]

theorem neg_neg (r : Nat) (x : V r) : neg r (neg r x) = x := by
  induction r with
  | zero => cases x; simp [neg]
  | succ r ih => cases x; simp [neg, ih]

theorem smul_succ (r : Nat) (a : Int) (x : V r) :
    smul r (a+1) x = add r (smul r a x) x := by
  induction r with
  | zero => cases x; simp [smul, add, Int.add_mul]
  | succ r ih => cases x; simp [smul, add, ih]

theorem shuffle (r : Nat) (a b c d : V r) :
    add r (add r a b) (add r c d) = add r (add r a c) (add r b d) := by
  rw [add_assoc, ← add_assoc r b c d, add_comm r b c, add_assoc, ← add_assoc r a c]

theorem signed_add (r : Nat) (x y : V r) :
    signed r (add r x y) = add r (signed r x) (signed r y) := by
  induction r with
  | zero => cases x; cases y; rfl
  | succ r ih => cases x; cases y; simp [signed, add, ih, neg_add, shuffle]

theorem signed_neg (r : Nat) (x : V r) :
    signed r (neg r x) = neg r (signed r x) := by
  induction r with
  | zero => cases x; rfl
  | succ r ih => cases x; simp [signed, neg, ih, neg_add, neg_neg]

theorem cancel_middle (r : Nat) (a b c : V r) :
    add r (add r a b) (add r c (neg r b)) = add r a c := by
  rw [shuffle, add_neg, add_zero]

theorem cancel_outer (r : Nat) (a b c : V r) :
    add r (add r a b) (add r (neg r a) c) = add r b c := by
  rw [shuffle, add_neg, add_comm r (zero r), add_zero]

theorem signed_square (r : Nat) (x : V r) :
    signed r (signed r x) = smul r (Int.ofNat r) x := by
  induction r with
  | zero => cases x; simp [signed, smul]
  | succ r ih =>
    cases x with
    | node x₁ x₂ =>
      simp only [signed, smul, signed_add, signed_neg, neg_add, neg_neg, ih,
        cancel_middle, cancel_outer]
      have h : Int.ofNat (r+1) = Int.ofNat r + 1 := rfl
      rw [h, smul_succ, smul_succ]
      rw [add_comm r x₂]

-- Euclidean pairing and exact energy identity.
def dot : (r : Nat) -> V r -> V r -> Int
  | 0, leaf x, leaf y => x*y
  | r+1, node x₁ x₂, node y₁ y₂ => dot r x₁ y₁ + dot r x₂ y₂

theorem dot_comm (r : Nat) (x y : V r) : dot r x y = dot r y x := by
  induction r with
  | zero => cases x; cases y; simp [dot, Int.mul_comm]
  | succ r ih => cases x; cases y; simp [dot, ih]

theorem dot_add (r : Nat) (x y z : V r) :
    dot r (add r x y) z = dot r x z + dot r y z := by
  induction r with
  | zero => cases x; cases y; cases z; simp [dot, add, Int.add_mul]
  | succ r ih => cases x; cases y; cases z; simp [dot, add, ih]; omega

theorem dot_neg (r : Nat) (x y : V r) :
    dot r (neg r x) y = -(dot r x y) := by
  induction r with
  | zero => cases x; cases y; simp [dot, neg, Int.neg_mul]
  | succ r ih => cases x; cases y; simp [dot, neg, ih]; omega

theorem dot_smul (r : Nat) (a : Int) (x y : V r) :
    dot r (smul r a x) y = a * dot r x y := by
  induction r with
  | zero => cases x; cases y; simp [dot, smul, Int.mul_assoc]
  | succ r ih => cases x; cases y; simp [dot, smul, ih, Int.mul_add]

theorem signed_symmetric (r : Nat) (x y : V r) :
    dot r (signed r x) y = dot r (signed r y) x := by
  induction r with
  | zero => cases x; cases y; simp [dot, signed]
  | succ r ih =>
    cases x with
    | node a b =>
      cases y with
      | node c d =>
        simp only [signed, dot, dot_add, dot_neg]
        rw [ih a c, ih b d, dot_comm r b c, dot_comm r a d]
        omega

theorem signed_energy (r : Nat) (x : V r) :
    dot r (signed r x) (signed r x) = Int.ofNat r * dot r x x := by
  rw [signed_symmetric r x (signed r x), signed_square, dot_smul]

#print axioms signed_square
#print axioms signed_symmetric
#print axioms signed_energy
end SignedCube37
