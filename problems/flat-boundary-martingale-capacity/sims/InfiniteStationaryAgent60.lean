import Std
open Lean

/-! Scalar algebra and prefix-tree accounting for infinite stationary martingale
coding. The Borel selection, Baire argument, probability and geometry are analytic. -/
namespace InfiniteStationaryAgent60

section Field
variable {F : Type} [Grind.Field F]

-- A bounded transfer between two disjoint cylinders, weighted by their
-- conditional probabilities, has exactly zero conditional total mass.
theorem transfer_zero (g q r : F) : q*(g*r) + r*(-g*q) = 0 := by grind

theorem transfer_moment_zero (g q r y : F) :
    q*(g*r)*y + r*(-g*q)*y = 0 := by grind

theorem tilt_total (q r g t : F) :
    q*(1+t*g*r) + r*(1-t*g*q) = q+r := by grind

-- A common scalar mean makes the first-order transfer numerator independent
-- of node mass, but its normalized change distinguishes nested nodes.
theorem nested_derivative_distinct (M N A B m : F)
    (hM : M ≠ 0) (hN : N ≠ 0) (hMN : M ≠ N)
    (hC : B-m*A ≠ 0) : (B-m*A)/M ≠ (B-m*A)/N := by grind

theorem disjoint_derivative_distinct (M N A B m : F)
    (hM : M ≠ 0) (hN : N ≠ 0) (hSum : M+N ≠ 0)
    (hC : B-m*A ≠ 0) : (B-m*A)/M ≠ (-B+m*A)/N := by grind

theorem mobius_determinant (M A B m : F) :
    B*M-(m*M)*A = M*(B-m*A) := by grind

theorem distinct_mobius_same_mean (M N A B C D m : F)
    (hM : M ≠ 0) (hN : N ≠ 0)
    (hder : (B-m*A)/M ≠ (D-m*C)/N) :
    (m*M)*C + B*N - (m*N)*A - D*M ≠ 0 := by grind

theorem barycenter_split (a b m n : F) (ha : a ≠ 0) (hb : b ≠ 0)
    (hab : a+b ≠ 0) :
    a/(a+b)*(m/a) + b/(a+b)*(n/b) = (m+n)/(a+b) := by grind

-- Retry cost accounting: for s != 0 the recurrence has the unique solution c/s.
theorem retry_cost (s c E : F) (hs : s ≠ 0)
    (h : E = c+(1-s)*E) : E = c/s := by grind

end Field

section Kraft
inductive Tree where
  | leaf
  | fork (left right : Tree)

def leafCount : Tree → Nat
  | .leaf => 1
  | .fork l r => leafCount l + leafCount r

-- Number of binary words of common remaining depth represented by leaves.
def scaledKraft : Tree → Nat → Nat
  | .leaf, d => 2^d
  | .fork l r, d+1 => scaledKraft l d + scaledKraft r d
  | .fork _ _, 0 => 0

def height : Tree → Nat
  | .leaf => 0
  | .fork l r => 1 + max (height l) (height r)

theorem full_kraft (t : Tree) (d : Nat) (h : height t ≤ d) :
    scaledKraft t d = 2^d := by
  induction t generalizing d with
  | leaf => simp [scaledKraft]
  | fork l r ihl ihr =>
    cases d with
    | zero => simp [height] at h
    | succ d =>
      have hl : height l ≤ d := by simp [height] at h; omega
      have hr : height r ≤ d := by simp [height] at h; omega
      simp [scaledKraft, ihl d hl, ihr d hr, Nat.pow_succ]
      omega

end Kraft
end InfiniteStationaryAgent60

#print axioms InfiniteStationaryAgent60.transfer_zero
#print axioms InfiniteStationaryAgent60.transfer_moment_zero
#print axioms InfiniteStationaryAgent60.tilt_total
#print axioms InfiniteStationaryAgent60.nested_derivative_distinct
#print axioms InfiniteStationaryAgent60.disjoint_derivative_distinct
#print axioms InfiniteStationaryAgent60.mobius_determinant
#print axioms InfiniteStationaryAgent60.distinct_mobius_same_mean
#print axioms InfiniteStationaryAgent60.barycenter_split
#print axioms InfiniteStationaryAgent60.retry_cost
#print axioms InfiniteStationaryAgent60.full_kraft
