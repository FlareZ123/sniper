import Std

/-! Independent standard-library-only checks for the all-order Fisk proof.
The lattice-word convention is zero-based: label 0 corresponds to tableau
entry 1. These declarations certify the first-row deletion / insertion
argument, not the entire Littlewood--Richardson rule or Haar integral. -/
namespace FiskReview136

def Lattice (w : List Nat) : Prop :=
  forall (k i : Nat), (w.take k).count (i+1) <= (w.take k).count i

@[simp] theorem count_succ_map_succ (i : Nat) (w : List Nat) :
    (w.map Nat.succ).count (i+1) = w.count i := by
  induction w with
  | nil => simp
  | cons a w ih => simp [List.count_cons, ih, Nat.succ_eq_add_one]

@[simp] theorem count_zero_map_succ (w : List Nat) :
    (w.map Nat.succ).count 0 = 0 := by
  induction w with
  | nil => simp
  | cons a w ih => simp [ih]

@[simp] theorem count_succ_replicate_zero (q i : Nat) :
    (List.replicate q 0).count (i+1) = 0 := by
  simp [List.count_replicate]

theorem count_take_le (w : List Nat) (i k : Nat) :
    (w.take k).count i <= w.count i := by
  have h := List.take_append_drop k w
  have hc := congrArg (List.count i) h
  simp only [List.count_append] at hc
  omega

/-- The exact universal lattice-word equivalence used in the LR
full-height removal step. The extra inequality is precisely the content
partition inequality (number of 2s at most number of 1s). -/
theorem lattice_prepend_zeros_iff (q : Nat) (w : List Nat) :
    Lattice (List.replicate q 0 ++ w.map Nat.succ) <->
    Lattice w /\ w.count 0 <= q := by
  constructor
  · intro h
    constructor
    · intro k i
      have hh := h (q+k) (i+1)
      simpa [List.take_append, ← List.map_take, Nat.add_sub_cancel_left, Nat.min_eq_right (Nat.le_add_right q k)] using hh
    · have hh := h (q+w.length) 0
      simpa [List.take_append, ← List.map_take, Nat.add_sub_cancel_left, Nat.min_eq_right (Nat.le_add_right q w.length)] using hh
  · rintro ⟨hl, hc⟩ k i
    rw [List.take_append]
    simp only [List.length_replicate, List.take_replicate, ← List.map_take, List.count_append]
    cases i with
    | zero =>
      simp only [Nat.zero_add, count_succ_replicate_zero, count_succ_map_succ,
        List.count_replicate_self, count_zero_map_succ, Nat.zero_add, Nat.add_zero]
      by_cases hk : k <= q
      · simp [Nat.sub_eq_zero_of_le hk]
      · rw [Nat.min_eq_right (by omega)]
        exact Nat.le_trans (count_take_le w 0 (k-q)) hc
    | succ i =>
      simp only [count_succ_replicate_zero, count_succ_map_succ, Nat.zero_add]
      exact hl (k-q) i

/-- Binomial coefficients defined by Pascal recursion, with the exact
zero convention outside the range. -/
def choose : Nat -> Nat -> Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

@[simp] theorem choose_zero_right (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

theorem choose_outside (n k : Nat) (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [choose]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [choose]
      rw [ih k (by omega), ih (k+1) (by omega)]

/-- Integer numerator of the s-fold forward difference in the degree
index of the coefficient of x^k in L_n(-x). Its denominator k! is
unchanged by the operation. -/
def deltaChoose : Nat -> Nat -> Nat -> Int
  | 0, n, k => Int.ofNat (choose n k)
  | s+1, n, k => deltaChoose s (n+1) k - deltaChoose s n k

theorem delta_choose_exact (s n k : Nat) :
    deltaChoose s n k = if s <= k then Int.ofNat (choose n (k-s)) else 0 := by
  induction s generalizing n k with
  | zero => simp [deltaChoose]
  | succ s ih =>
    simp only [deltaChoose, ih]
    by_cases h : s <= k
    · rw [ite_eq_left h, ite_eq_left h]
      by_cases h' : s+1 <= k
      · rw [ite_eq_left h']
        have hk : k-s = (k-(s+1))+1 := by omega
        rw [hk, choose]
        change (↑(choose n (k-(s+1)) + choose n (k-(s+1)+1)) : Int) -
          (↑(choose n (k-(s+1)+1)) : Int) = (↑(choose n (k-(s+1))) : Int)
        rw [Int.natCast_add]
        omega
      · rw [ite_eq_right h']
        have hk : k-s = 0 := by omega
        simp [hk]
    · rw [ite_eq_right h, ite_eq_right h, ite_eq_right (by omega)]
      rfl

/-- Even padding: positive last parts in both quotient partitions are
exactly the absence of the exponents 0 and 1. -/
theorem even_full_height_criterion (beta : List Nat) :
    ((∀ e ∈ beta, e % 2 = 0 -> 2 <= e) /\
     (∀ e ∈ beta, e % 2 = 1 -> 3 <= e)) <->
    (∀ e ∈ beta, 2 <= e) := by
  constructor
  · rintro ⟨he,ho⟩ e hm
    by_cases h : e % 2 = 0
    · exact he e hm h
    · have h' : e % 2 = 1 := by omega
      have := ho e hm h'
      omega
  · intro h
    constructor
    · intro e hm _; exact h e hm
    · intro e hm ho
      have := h e hm
      omega

/-- Odd padding: the fixed terminal zero is NOT included in beta.
The true exponents have minimum at least 3 exactly when the smallest
nonzero even exponent is >=4 and the smallest odd exponent is >=3. -/
theorem odd_full_height_criterion (beta : List Nat) :
    ((∀ e ∈ beta, e % 2 = 0 -> 4 <= e) /\
     (∀ e ∈ beta, e % 2 = 1 -> 3 <= e)) <->
    (∀ e ∈ beta, 3 <= e) := by
  constructor
  · rintro ⟨he,ho⟩ e hm
    by_cases h : e % 2 = 0
    · have := he e hm h; omega
    · have h' : e % 2 = 1 := by omega
      exact ho e hm h'
  · intro h
    constructor
    · intro e hm he
      have := h e hm; omega
    · intro e hm _; exact h e hm

/-- Removing two full columns preserves the genuine exponent parity
word, which determines the stable sorting sign. -/
theorem parity_word_remove_two (beta : List Nat)
    (h : ∀ e ∈ beta, 2 <= e) :
    (beta.map (fun e => e-2)).map (fun e => e%2) =
    beta.map (fun e => e%2) := by
  induction beta with
  | nil => rfl
  | cons e beta ih =>
    have he := h e (by simp)
    have hb : ∀ x ∈ beta, 2 <= x := by
      intro x hx; exact h x (by simp [hx])
    simp only [List.map_cons, List.cons.injEq]
    exact ⟨by omega, ih hb⟩

#print axioms lattice_prepend_zeros_iff
#print axioms choose_outside
#print axioms delta_choose_exact
#print axioms even_full_height_criterion
#print axioms odd_full_height_criterion
#print axioms parity_word_remove_two
end FiskReview136
