import Std

/-! Algebraic core of the classification of multiplier units over imperfect
separably closed fields. The field-theoretic irreducible-factor argument and
its applicability to the original question are proved in the manuscript. -/
namespace MultiplierUnitsDirector
open Lean.Grind
universe u
variable {K : Type u} [Field K]

-- Four coefficients of a degree-(p+1) polynomial, after a monomial shift.
-- The existence of the linear times purely inseparable factor supplies h1,h2.
theorem quartet_cross (a b A B C D t : K) (ha : a ≠ 0) (hb : b ≠ 0)
    (h1 : a*B = t*D) (h2 : a*b*A = t*b*C) :
    D*A = C*B := by
  have h : (a*b)*(D*A-C*B) = 0 := by grind
  have hab : a*b ≠ 0 := by
    intro hzero
    exact (Field.of_mul_eq_zero hzero).elim ha hb
  have hdet := (Field.of_mul_eq_zero h).resolve_left hab
  grind

-- The shifted quartet tests link every adjacent pair of p-step ratios.
theorem common_ratio (g : Nat -> K) (p : Nat) (hn : forall i, g i ≠ 0)
    (hc : forall i, g (i+p+1)*g i = g (i+p)*g (i+1)) :
    forall i, g (i+p)*g 0 = g p*g i := by
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    have he : g (i+1+p)*g i = g (i+p)*g (i+1) := by
      simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using hc i
    have hz : g i * (g (i+1+p)*g 0 - g p*g (i+1)) = 0 := by grind
    have hd := (Field.of_mul_eq_zero hz).resolve_left (hn i)
    grind

-- All blocks are determined by the common ratio and the first block.
theorem block_formula (g : Nat -> K) (p : Nat) (c : K)
    (h : forall i, g (i+p) = c*g i) (q r : Nat) :
    g (q*p+r) = c^q*g r := by
  induction q with
  | zero => simp [Semiring.pow_zero, Semiring.one_mul]
  | succ q ih =>
    have he : (q+1)*p+r = q*p+r+p := by
      simp [Nat.succ_mul,Nat.add_comm,Nat.add_left_comm]
    rw [he,h,ih]
    rw [Semiring.pow_succ]; grind

-- Binomial splitting provides a pth root of the common ratio.
theorem normalized_recurrence (g : Nat -> K) (p : Nat) (d : K)
    (hn : forall i, g i ≠ 0) (h0 : g 0 = 1) (hp : g p = d^p)
    (hc : forall i, g (i+p+1)*g i = g (i+p)*g (i+1)) (q r : Nat) :
    g (q*p+r) = (d^p)^q*g r := by
  apply block_formula
  intro i
  have hh := common_ratio g p hn hc i
  rw [h0,hp] at hh
  grind

#print axioms quartet_cross
#print axioms common_ratio
#print axioms block_formula
#print axioms normalized_recurrence
end MultiplierUnitsDirector
