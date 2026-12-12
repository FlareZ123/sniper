import Std

/- Exact finite block cost identities used in the variable-width DDI construction. -/
namespace VariableBlocks35

def weighted : List Nat → Nat
  | [] => 0
  | b :: bs => b * (b + bs.sum) + weighted bs

def squares : List Nat → Nat
  | [] => 0
  | b :: bs => b*b + squares bs

def readCost : List Nat → Nat
  | [] => 0
  | b :: bs => bs.sum + 2^b + readCost bs

def remainingSum : List Nat → Nat
  | [] => 0
  | _ :: bs => bs.sum + remainingSum bs

def powers : List Nat → Nat
  | [] => 0
  | b :: bs => 2^b + powers bs

/-- Riemann sum of remaining bit count, with exact finite correction. -/
theorem weighted_identity (bs : List Nat) :
    2 * weighted bs = bs.sum * bs.sum + squares bs := by
  induction bs with
  | nil => simp [weighted, squares]
  | cons b bs ih =>
    simp only [weighted, squares, List.sum_cons]
    grind [Nat.add_mul, Nat.mul_add, Nat.mul_comm, Nat.mul_assoc]

/-- Actual extra read-layer vertices: unread singleton rails plus dyadic copies
and one dummy (the latter combines with the dyadic geometric sum). -/
theorem readCost_split (bs : List Nat) :
    readCost bs = remainingSum bs + powers bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp only [readCost, remainingSum, powers, ih]; omega

/-- Any partition with max block size B has Riemann-sum excess at most B*k/2. -/
theorem squares_bound (bs : List Nat) (B : Nat) (h : ∀ b ∈ bs, b ≤ B) :
    squares bs ≤ B * bs.sum := by
  induction bs with
  | nil => simp [squares]
  | cons b bs ih =>
    have hb : b ≤ B := h b (by simp)
    have ht : ∀ a ∈ bs, a ≤ B := by intro a ha; exact h a (by simp [ha])
    have hm : b*b ≤ B*b := Nat.mul_le_mul_right b hb
    have hi := ih ht
    simp only [squares, List.sum_cons, Nat.mul_add]
    omega

theorem weighted_bound (bs : List Nat) (B : Nat) (h : ∀ b ∈ bs, b ≤ B) :
    2 * weighted bs ≤ bs.sum * bs.sum + B * bs.sum := by
  rw [weighted_identity]
  exact Nat.add_le_add_left (squares_bound bs B h) _

#print axioms weighted_identity
#print axioms readCost_split
#print axioms squares_bound
#print axioms weighted_bound
end VariableBlocks35
