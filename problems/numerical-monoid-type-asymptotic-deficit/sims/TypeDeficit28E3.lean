import Std

/-! Exact finite arithmetic for the e=3 specialization of TypeDeficit28.
This certifies every Macaulay-constant interval from m=941 to r=57,
plus a symbolic rational inequality for r>=58. The combinatorial reductions
and identification of these arithmetic definitions with rank counts are in
normal-missing-cone-agent28.md. -/
namespace TypeDeficit28E3
open Lean.Grind

-- |{x in Z^3: sum x^+ <= L, sum x^- <= L}|
def signedCount (L : Nat) : Nat := (20*L^3+30*L^2+22*L+6)/6

def rankCount (j : Nat) : Nat := (j+1)*(j+2)/2

def ballCount (j : Nat) : Nat := (j+1)*(j+2)*(j+3)/6

def capRank (s j : Nat) : Nat := rankCount j - if s ≤ j then rankCount (j-s) else 0

def capBall (s j : Nat) : Nat := ballCount j - if s ≤ j then ballCount (j-s) else 0

-- Start at 0 and increase until a predicate is true (or the fuel runs out).
def first (p : Nat → Bool) (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => if p x then x else first p (x+1) n

-- The D(3,m) correction q is constant on the interval with right endpoint
-- m(r,q) = C(r+2,3) + ((q+1)*(2r+2-q))/2 - 1, for 0 <= q <= r.
def endpoint (r q : Nat) : Nat := ballCount (r-1) + (q+1)*(2*r+2-q)/2 - 1

def upperD (r q : Nat) : Nat := rankCount (r-1)+q

-- It is unnecessary to formalize correctness of the searches: the returned
-- L,k are checked against the exact inequalities used by the theorem.
def checkEndpoint (r q : Nat) : Bool :=
  let m := endpoint r q
  if m < 941 then true else
  let L := first (fun L => decide (m < signedCount L)) 1 (r+3)
  let s := 2*L
  let k := first (fun k => decide (m < capBall s k)) 0 (2*r+5) - 1
  let p := capRank s k
  let p' := capRank s (k+1)
  let b := capBall s k
  decide (0 < L ∧ m < signedCount L ∧ 0 < p' ∧ p ≤ p' ∧ b ≤ m ∧
          p'*p + (p'-p)*(m-b) < p'*upperD r q)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_intervals : ∀ r : Fin 58, 16 ≤ r.val → ∀ q : Fin 58,
    q.val ≤ r.val → checkEndpoint r.val q.val = true := by decide +kernel

-- Symbolic tail argument. The upper endpoint of rank block r is below
-- ((r+2)^3-(r+2))/6, the signed body exceeds it as soon as L+1/2
-- is at least 3(r+2)/8. This lemma verifies the exact coefficient gap.
theorem signed_tail_gap (R L : Rat) (hR : 0 < R) (hL : (3/8)*R ≤ L+1/2) :
    (R^3-R)/6 < (10/3)*(L+1/2)^3+(7/6)*(L+1/2) := by
  have h0 : 0 < L+1/2 := by grind
  have h1 : 0 < (3/8)*R := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right hL (Rat.le_of_lt h0)
  have h3 := Rat.mul_le_mul_of_nonneg_left hL (Rat.le_of_lt h1)
  have h4 : ((3/8)*R)*((3/8)*R) ≤ (L+1/2)*(L+1/2) := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_right h4 (Rat.le_of_lt h1)
  have h6 := Rat.mul_le_mul_of_nonneg_left hL (Rat.mul_nonneg (Rat.le_of_lt h0) (Rat.le_of_lt h0))
  have h7 : ((3/8)*R)^3 ≤ (L+1/2)^3 := by
    simp only [Semiring.pow_succ, Semiring.pow_zero, Semiring.one_mul]
    grind
  have h8 : 0 < R^3 := by
    simp only [Semiring.pow_succ, Semiring.pow_zero, Semiring.one_mul]
    exact Rat.mul_pos (Rat.mul_pos hR hR) hR
  grind

-- If t >= r/4 - 5/2, then (t+1)(t+2) > 3(r+1) for r>=58.
theorem deficit_tail_gap (r t : Rat) (hr : 58 ≤ r) (ht : r/4-5/2 ≤ t) :
    3*(r+1) < (t+1)*(t+2) := by
  have h1 : 0 ≤ r/4-3/2 := by grind
  have h2 : 0 ≤ t+2 := by grind
  have h3 : r/4-3/2 ≤ t+1 := by grind
  have h4 : r/4-1/2 ≤ t+2 := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 h1
  have h6 := Rat.mul_le_mul_of_nonneg_right h3 h2
  have h7 : (r/4-3/2)*(r/4-1/2) ≤ (t+1)*(t+2) := by grind
  have h8 : 0 ≤ r-58 := by grind
  have h9 : 0 ≤ r-56 := by grind
  have h10 := Rat.mul_nonneg h8 h9
  -- (r-58)(r-56) >= 0 implies r(r-56) >= 58(r-56) >= 116.
  grind

-- Algebra for e=3 supporting line at rank r: the slope correction
-- is at most 1/3 of the deleted rank count if s=r-t>=1.
theorem tail_slope (r t : Rat) (h : t+1 ≤ r) (ht : 0 ≤ t) :
    0 < r+t+5 ∧ 2*(t+3) ≤ r+t+5 := by grind

#print axioms finite_intervals
#print axioms signed_tail_gap
#print axioms deficit_tail_gap
#print axioms tail_slope
end TypeDeficit28E3
