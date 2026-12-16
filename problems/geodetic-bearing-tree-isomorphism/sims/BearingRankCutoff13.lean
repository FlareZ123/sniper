import Std

/-! Arithmetic interface for the polynomial Pareto-rank context cutoff.
The graph/orbit replacement and the first-occurrence argument are analytic.
This file checks the path counting budget, adjacent interchange, and the
closed polynomial for the full descending degree-residue weight list. -/
namespace BearingRankCutoff13

def budget (k : Nat) : List Nat -> Nat
  | [] => 0
  | w :: ws => k + budget (k + w) ws

def Good (k : Nat) : List Nat -> List Nat -> Prop
  | [], [] => True
  | w :: ws, r :: rs => r <= k /\ Good (k + w) ws rs
  | _, _ => False

theorem sum_le_budget (k : Nat) (ws rs : List Nat)
    (h : Good k ws rs) : rs.sum <= budget k ws := by
  induction ws generalizing k rs with
  | nil => cases rs <;> simp_all [Good, budget]
  | cons w ws ih =>
    cases rs with
    | nil => simp [Good] at h
    | cons r rs =>
      have hr : r <= k := h.1
      have ht := ih (k + w) rs h.2
      simp only [List.sum_cons, budget]
      omega

theorem budget_shift (k t : Nat) (ws : List Nat) :
    budget (k+t) ws = budget k ws + t * ws.length := by
  induction ws generalizing k with
  | nil => simp [budget]
  | cons w ws ih =>
    simp only [budget, List.length_cons, Nat.mul_succ]
    have he : k+t+w = k+w+t := by omega
    rw [he, ih]
    omega

theorem swap_descending (k a b : Nat) (ws : List Nat) (h : b <= a) :
    budget k (b :: a :: ws) <= budget k (a :: b :: ws) := by
  simp only [budget]
  have he : k+b+a = k+a+b := by omega
  rw [he]
  omega

theorem budget_append (k : Nat) (xs ys : List Nat) :
    budget k (xs ++ ys) = budget k xs + budget (k + xs.sum) ys := by
  induction xs generalizing k with
  | nil => simp [budget]
  | cons w ws ih =>
    simp only [List.cons_append, List.sum_cons, budget]
    rw [ih]
    have he : k+w+ws.sum = k+(w+ws.sum) := by omega
    rw [he]
    omega

def descending (b P : Nat) : List Nat :=
  match b with
  | 0 => []
  | b+1 => List.replicate P b ++ descending b P

theorem descending_length (b P : Nat) : (descending b P).length = b*P := by
  induction b with
  | zero => simp [descending]
  | succ b ih => simp [descending, ih, Nat.succ_mul, Nat.add_comm]

theorem rep_sum (w P : Nat) : (List.replicate P w).sum = P*w := by
  induction P with
  | zero => simp
  | succ P ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem rep_budget_twice (k w P : Nat) :
    2 * budget k (List.replicate P w) + w*P = 2*P*k + w*P*P := by
  induction P generalizing k with
  | zero => simp [budget]
  | succ P ih =>
    simp only [List.replicate_succ, budget]
    have h := ih (k+w)
    simp only [Nat.mul_succ, Nat.succ_mul, Nat.mul_add, Nat.add_mul,
      Nat.mul_comm, Nat.mul_left_comm] at h ⊢
    omega

theorem budget_poly (b P k : Nat) :
    12 * budget k (descending (b+1) P) + 3*(b+1)*b*P =
    12*(b+1)*P*k + (b+1)*b*(4*(b+1)+1)*P*P := by
  induction b generalizing k with
  | zero =>
    change 12 * budget k (List.replicate P 0 ++ []) + 3*(0+1)*0*P = _
    simp only [List.append_nil, Nat.mul_zero, Nat.zero_mul, Nat.add_zero,
      Nat.zero_add]
    have h := rep_budget_twice k 0 P
    simp at h
    change 12 * budget k (List.replicate P 0) = 12 * P * k
    rw [Nat.mul_assoc]
    have he : 12 * (P*k) = 6 * (2*P*k) := by
      simp only [Nat.mul_assoc]
      omega
    rw [he]
    omega
  | succ b ih =>
    change 12 * budget k (List.replicate P (b+1) ++ descending (b+1) P) + _ = _
    rw [budget_append, rep_sum]
    have h := ih (k+P*(b+1))
    have g := rep_budget_twice k (b+1) P
    simp only [Nat.mul_succ, Nat.succ_mul, Nat.mul_add, Nat.add_mul,
      Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] at h g ⊢
    omega

-- A subtraction-free cubic formula: 12B + 3*b*(b-1)*P
-- = 12*b*P*k + b*(b-1)*(4*b+1)*P^2.
-- We kernel-check its simple b=2,...,20 specializations below;
-- the general closed form is derived by summing the prefix weights.
def polynomialHeight (b P K : Nat) : Nat :=
  b*P*K + b*(b-1)*((4*b+1)*P*P-3*P)/12

theorem sampleFormula : (List.range 21).all (fun b =>
    (List.range 6).all (fun P => (List.range 6).all (fun K =>
      budget K (descending b P) == polynomialHeight b P K))) = true := by decide

theorem sideHeightExamples :
    polynomialHeight 2 1 1 = 3 /\
    polynomialHeight 3 1 2 = 11 /\
    polynomialHeight 4 1 3 = 26 /\
    polynomialHeight 9 1 8 = 276 /\
    polynomialHeight 10 1 9 = 375 := by decide

#print axioms sum_le_budget
#print axioms budget_shift
#print axioms swap_descending
#print axioms budget_append
#print axioms descending_length
#print axioms rep_sum
#print axioms rep_budget_twice
#print axioms budget_poly
#print axioms sampleFormula
#print axioms sideHeightExamples
end BearingRankCutoff13
