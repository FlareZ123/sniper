import Std

set_option warningAsError true

namespace PrimeInverseCritic

/-- The overlap of a length-p integer interval in the circle of order p^2
    is (p-s)+(p-(p^2-s)), with truncated natural subtraction. The only
    nonzero shifts attaining p-1 are the two neighboring shifts. -/
theorem circularOverlapEq (p s : Nat) (hp : 2 <= p)
    (hs : 0 < s) (hsp : s < p*p) :
    (p-s) + (p-(p*p-s)) = p-1 <-> s=1 \/ s=p*p-1 := by
  have hbig : 2*p <= p*p := Nat.mul_le_mul_right p hp
  omega

/-- Any nonzero shift has overlap at most p-1. -/
theorem circularOverlapLe (p s : Nat) (hp : 2 <= p)
    (hs : 0 < s) (hsp : s < p*p) :
    (p-s) + (p-(p*p-s)) <= p-1 := by
  have hbig : 2*p <= p*p := Nat.mul_le_mul_right p hp
  omega

/-- Product of bounded coordinate overlaps. -/
theorem productBound (p : Nat) (xs : List Nat)
    (h : forall x, x ∈ xs -> x <= p) : xs.prod <= p^xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a <= p := h a (by simp)
    have hx : forall x, x ∈ xs -> x <= p := by
      intro x hx
      exact h x (by simp [hx])
    simp only [List.prod_cons, List.length_cons, Nat.pow_succ]
    rw [Nat.mul_comm (p ^ xs.length) p]
    exact Nat.mul_le_mul ha (ih hx)

/-- Two genuinely shortened coordinates force the total overlap to be
    strictly below the required (p-1) p^(r-1). -/
theorem twoShortCoordinates (p a b : Nat) (xs : List Nat)
    (hp : 2 <= p) (ha : a <= p-1) (hb : b <= p-1)
    (h : forall x, x ∈ xs -> x <= p) :
    a*b*xs.prod < (p-1)*p^(xs.length+1) := by
  have hprod := productBound p xs h
  have hpos : 0 < p-1 := by omega
  have hpp : 0 < p^xs.length := Nat.pow_pos (by omega)
  have hshort : (p-1)*(p-1) < (p-1)*p :=
    Nat.mul_lt_mul_of_pos_left (by omega) hpos
  calc
    a*b*xs.prod <= ((p-1)*(p-1))*(p^xs.length) :=
      Nat.mul_le_mul (Nat.mul_le_mul ha hb) hprod
    _ < ((p-1)*p)*(p^xs.length) := Nat.mul_lt_mul_of_pos_right hshort hpp
    _ = (p-1)*p^(xs.length+1) := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

end PrimeInverseCritic

#print axioms PrimeInverseCritic.circularOverlapEq
#print axioms PrimeInverseCritic.circularOverlapLe
#print axioms PrimeInverseCritic.productBound
#print axioms PrimeInverseCritic.twoShortCoordinates
