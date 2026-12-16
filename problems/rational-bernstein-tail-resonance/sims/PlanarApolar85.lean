import Std

/-! Supporting exact recurrence algebra for the planar homogeneous-jet theorem.
The convolution inverse, apolar dimension argument, and analytic estimates are
proved in the accompanying manuscript, not formalized here. -/
namespace PlanarApolar85

abbrev Seq := Int → Rat

def zeroSeq : Seq := fun _ => 0

def diff (a : Rat) (q : Nat) (f : Seq) : Seq :=
  fun j => f (j + (q : Int)) - a^q * f j

/-- The order-q difference operators commute, without assuming distinct roots. -/
theorem diff_comm (a b : Rat) (q t : Nat) (f : Seq) :
    diff a q (diff b t f) = diff b t (diff a q f) := by
  funext j
  simp only [diff]
  have he : j + (q : Int) + (t : Int) = j + (t : Int) + (q : Int) := by omega
  rw [he]
  grind

/-- A root recurrence with stride one implies its powered-root recurrence
for every natural stride, including zero and the repeated-root case later. -/
theorem stride_single (a : Rat) (f : Seq)
    (h : diff a 1 f = zeroSeq) (q : Nat) : diff a q f = zeroSeq := by
  have h1 (j : Int) : f (j+1) = a * f j := by
    have hh := congrFun h j
    simp [diff, zeroSeq, Rat.pow_succ] at hh
    grind
  have hh (q : Nat) (j : Int) : f (j + (q : Int)) = a^q * f j := by
    induction q with
    | zero => simp [Rat.pow_zero]
    | succ q ih =>
      have he : j + (↑(q+1) : Int) = (j+(q : Int))+1 := by omega
      rw [he, h1, ih, Rat.pow_succ]
      grind
  funext j
  simp [diff, zeroSeq, hh]
  grind

/-- Apply the list of root factors with their multiplicities. -/
def ann (roots : List Rat) (q : Nat) (f : Seq) : Seq :=
  match roots with
  | [] => f
  | a :: rest => diff a q (ann rest q f)

/-- Move a difference through a complete product of commuting factors. -/
theorem ann_comm_diff (roots : List Rat) (q t : Nat) (a : Rat) (f : Seq) :
    diff a t (ann roots q f) = ann roots q (diff a t f) := by
  induction roots with
  | nil => rfl
  | cons b rest ih =>
    simp only [ann]
    rw [diff_comm a b t q, ih]

/-- The actual stride recurrence of the manuscript. Arbitrary repeated and
zero rational roots are allowed; no Vandermonde inverse is used. -/
theorem stride_product (roots : List Rat) (f : Seq) (q : Nat)
    (h : ann roots 1 f = zeroSeq) : ann roots q f = zeroSeq := by
  induction roots generalizing f with
  | nil => exact h
  | cons a rest ih =>
    have h1 : diff a 1 (ann rest 1 f) = zeroSeq := h
    have h2 := stride_single a (ann rest 1 f) h1 q
    rw [ann_comm_diff rest 1 q a f] at h2
    have h3 := ih (diff a q f) h2
    simp only [ann]
    rw [ann_comm_diff rest q q a f]
    exact h3

/-- The lower bound on apolar length from the binary Hilbert function's
closed form, in cleared-denominator form. -/
theorem apolar_budget (L r : Nat) (hr : 2*r ≤ L+2) :
    r*(L+1) ≤ 2*(r*(L+2-r)) := by
  have hh : L+1 ≤ 2*(L+2-r) := by omega
  have h := Nat.mul_le_mul_right r hh
  grind

/-- The weighted stride budget used in the block recurrence proof. -/
theorem block_budget (r L w m : Nat) (hm : m ≤ L+1)
    (hw : r*(L+1) ≤ w*w) : r*m ≤ w*w := by
  exact Nat.le_trans (Nat.mul_le_mul_left r hm) hw

/-- Binomial normalization cancels all shifted factorials in a binary
catalecticant coefficient. A,B,C,D,E represent the five factorials;
nonzeroness is the only algebraic condition. -/
theorem factorial_normalization (A B C D E : Rat)
    (hB : B ≠ 0) (hC : C ≠ 0) (hD : D ≠ 0) (hE : E ≠ 0) :
    (A/(B*C))*(B/D)*(C/E) = A/(D*E) := by
  grind [Rat.div_def, Rat.inv_mul_cancel, Rat.mul_assoc, Rat.mul_comm]

#print axioms factorial_normalization
#print axioms diff_comm
#print axioms stride_single
#print axioms ann_comm_diff
#print axioms stride_product
#print axioms apolar_budget
#print axioms block_budget
end PlanarApolar85
