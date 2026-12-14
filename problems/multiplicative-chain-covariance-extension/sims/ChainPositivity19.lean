import Std

set_option linter.unusedSectionVars false

/-!
Unbounded finite-chain positivity for the two-supported divisibility kernel.
All scalar statements range over arbitrary linearly ordered commutative rings.
The kernel is doubled: c(1)=2, c(4)=c(6)=1, and all other c(q)=0.
-/

namespace ChainPositivity19
open Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

def sumN (n : Nat) (f : Nat → R) : R :=
  match n with
  | 0 => 0
  | k+1 => sumN k f + f k

theorem sumN_zero (f : Nat → R) : sumN 0 f = 0 := rfl
theorem sumN_succ (n : Nat) (f : Nat → R) :
    sumN (n+1) f = sumN n f + f n := rfl

theorem sumN_congr (n : Nat) (f g : Nat → R)
    (h : ∀ i, i < n → f i = g i) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN_succ, sumN_succ, ih (by intro i hi; exact h i (by omega)), h n (by omega)]

theorem sumN_zero_fn (n : Nat) : sumN n (fun _ => (0 : R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumN_succ, ih]; grind

theorem sumN_add (n : Nat) (f g : Nat → R) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp only [sumN_zero]; grind
  | succ n ih => simp only [sumN_succ, ih]; grind

theorem sumN_mul (n : Nat) (a : R) (f : Nat → R) :
    sumN n (fun i => a * f i) = a * sumN n f := by
  induction n with
  | zero => simp only [sumN_zero]; grind
  | succ n ih => simp only [sumN_succ, ih]; grind

theorem sumN_nonneg (n : Nat) (f : Nat → R)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ sumN n f := by
  induction n with
  | zero => exact Std.le_refl 0
  | succ n ih =>
    have ha := ih (by intro i hi; exact h i (by omega))
    have hb := h n (by omega)
    rw [sumN_succ]
    grind

theorem sumN_mono (n : Nat) (f g : Nat → R)
    (h : ∀ i, i < n → f i ≤ g i) : sumN n f ≤ sumN n g := by
  induction n with
  | zero => exact Std.le_refl 0
  | succ n ih =>
    have ha := ih (by intro i hi; exact h i (by omega))
    have hb := h n (by omega)
    simp only [sumN_succ]
    grind

theorem sumN_swap (n m : Nat) (f : Nat → Nat → R) :
    sumN n (fun i => sumN m (fun j => f i j)) =
      sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero => simp only [sumN_zero, sumN_zero_fn]
  | succ n ih =>
    simp only [sumN_succ]
    rw [sumN_add, ih]

theorem sumN_unique_le (n : Nat) (p : Nat → Bool) (v : R)
    (hv : 0 ≤ v)
    (hu : ∀ i, i < n → ∀ j, j < n → p i = true → p j = true → i = j) :
    sumN n (fun i => if p i then v else 0) ≤ v := by
  induction n with
  | zero => exact hv
  | succ n ih =>
    have hprev : ∀ i, i < n → ∀ j, j < n → p i = true → p j = true → i = j := by
      intro i hi j hj hpi hpj
      exact hu i (by omega) j (by omega) hpi hpj
    by_cases hn : p n = true
    · have hzero : sumN n (fun i => if p i then v else 0) = 0 := by
        calc
          _ = sumN n (fun _ => (0 : R)) := by
            apply sumN_congr
            intro i hi
            have hpi : p i = false := by
              cases hval : p i with
              | false => rfl
              | true =>
                have heq := hu i (by omega) n (by omega) hval hn
                omega
            simp [hpi]
          _ = 0 := sumN_zero_fn n
      rw [sumN_succ, hzero]
      simp [hn] <;> grind
    · have hh := ih hprev
      rw [sumN_succ]
      simp [hn]
      grind

def sum2 (n : Nat) (f : Nat → Nat → R) : R :=
  sumN n (fun i => sumN n (fun j => f i j))

theorem sum2_congr (n : Nat) (f g : Nat → Nat → R)
    (h : ∀ i, i < n → ∀ j, j < n → f i j = g i j) : sum2 n f = sum2 n g := by
  apply sumN_congr
  intro i hi
  apply sumN_congr
  intro j hj
  exact h i hi j hj

theorem sum2_add (n : Nat) (f g : Nat → Nat → R) :
    sum2 n (fun i j => f i j + g i j) = sum2 n f + sum2 n g := by
  simp only [sum2, sumN_add]

theorem sum2_mul (n : Nat) (a : R) (f : Nat → Nat → R) :
    sum2 n (fun i j => a * f i j) = a * sum2 n f := by
  simp only [sum2, sumN_mul]

theorem sum2_nonneg (n : Nat) (f : Nat → Nat → R)
    (h : ∀ i, i < n → ∀ j, j < n → 0 ≤ f i j) : 0 ≤ sum2 n f := by
  apply sumN_nonneg
  intro i hi
  apply sumN_nonneg
  intro j hj
  exact h i hi j hj

def rowUnique (n : Nat) (E : Nat → Nat → Bool) : Prop :=
  ∀ i, i < n → ∀ j, j < n → ∀ k, k < n →
    E i j = true → E i k = true → j = k

def colUnique (n : Nat) (E : Nat → Nat → Bool) : Prop :=
  ∀ j, j < n → ∀ i, i < n → ∀ k, k < n →
    E i j = true → E k j = true → i = k

/- A directed graph with at most one incoming and one outgoing edge at every
vertex has a positive semidefinite doubled covariance form.  This includes
every union of paths, without assuming any enumeration of its components. -/
theorem boundedDegree_positive (n : Nat) (E : Nat → Nat → Bool) (x : Nat → R)
    (hr : rowUnique n E) (hc : colUnique n E) :
    0 ≤ 2 * sumN n (fun i => (x i)^2) +
      2 * sum2 n (fun i j => if E i j then x i * x j else 0) := by
  let D := sumN n (fun i => (x i)^2)
  let S := sum2 n (fun i j => if E i j then (x i)^2 else 0)
  let T := sum2 n (fun i j => if E i j then (x j)^2 else 0)
  let B := sum2 n (fun i j => if E i j then x i * x j else 0)
  let A := sum2 n (fun i j => if E i j then (x i + x j)^2 else 0)
  have hs : S ≤ D := by
    apply sumN_mono
    intro i hi
    apply sumN_unique_le
    · exact OrderedRing.sq_nonneg
    · intro j hj k hk he1 he2
      exact hr i hi j hj k hk he1 he2
  have ht : T ≤ D := by
    change sumN n (fun i => sumN n (fun j => if E i j then (x j)^2 else 0)) ≤ D
    rw [sumN_swap]
    apply sumN_mono
    intro j hj
    apply sumN_unique_le
    · exact OrderedRing.sq_nonneg
    · intro i hi k hk he1 he2
      exact hc j hj i hi k hk he1 he2
  have ha : 0 ≤ A := by
    apply sum2_nonneg
    intro i hi j hj
    cases E i j with
    | false => exact Std.le_refl 0
    | true => exact OrderedRing.sq_nonneg
  have hab : A = S + T + 2 * B := by
    change sum2 n (fun i j => if E i j then (x i + x j)^2 else 0) =
      sum2 n (fun i j => if E i j then (x i)^2 else 0) +
      sum2 n (fun i j => if E i j then (x j)^2 else 0) +
      2 * sum2 n (fun i j => if E i j then x i * x j else 0)
    rw [← sum2_add, ← sum2_mul, ← sum2_add]
    apply sum2_congr
    intro i hi j hj
    cases E i j <;> simp only [Bool.false_eq_true, if_false, if_true]
    all_goals grind
  change 0 ≤ 2 * D + 2 * B
  grind

/- Literal arithmetic edge relation, avoiding an assumed prime-factor rank. -/
def quotientEdge (a b : Nat) : Bool := decide (b = 4*a ∨ b = 6*a)

def StrictDivisibilityChain (n : Nat) (ns : Nat → Nat) : Prop :=
  (∀ i, i < n → 0 < ns i) ∧
  (∀ i, i < n → ∀ j, j < n → i < j → ns i < ns j ∧ ns i ∣ ns j)

theorem quotientEdge_iff (a b : Nat) :
    quotientEdge a b = true ↔ b = 4*a ∨ b = 6*a := by
  simp [quotientEdge]

theorem chain_injective (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns)
    (i j : Nat) (hi : i < n) (hj : j < n) (he : ns i = ns j) : i = j := by
  by_cases hij : i < j
  · have hh := (h.2 i hi j hj hij).1
    omega
  · by_cases hji : j < i
    · have hh := (h.2 j hj i hi hji).1
      omega
    · omega

theorem four_six_incomparable (a : Nat) (ha : 0 < a) :
    ¬ (4*a ∣ 6*a) ∧ ¬ (6*a ∣ 4*a) := by
  constructor
  · intro h
    have hh : 4 ∣ 6 := Nat.dvd_of_mul_dvd_mul_right ha h
    omega
  · intro h
    have hh : 6 ∣ 4 := Nat.dvd_of_mul_dvd_mul_right ha h
    omega

theorem chain_comparable (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (i j : Nat) (hi : i < n) (hj : j < n) :
    ns i ∣ ns j ∨ ns j ∣ ns i := by
  by_cases hij : i < j
  · exact Or.inl (h.2 i hi j hj hij).2
  · by_cases hji : j < i
    · exact Or.inr (h.2 j hj i hi hji).2
    · have he : i = j := by omega
      subst j
      exact Or.inl (Nat.dvd_refl _)

theorem chain_outgoing_unique (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) :
    rowUnique n (fun i j => quotientEdge (ns i) (ns j)) := by
  intro i hi j hj k hk he1 he2
  have h1 := (quotientEdge_iff _ _).mp he1
  have h2 := (quotientEdge_iff _ _).mp he2
  have ha := h.1 i hi
  have hcomp := chain_comparable n ns h j k hj hk
  have hinc := four_six_incomparable (ns i) ha
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact chain_injective n ns h j k hj hk (by omega)
  · grind
  · grind
  · exact chain_injective n ns h j k hj hk (by omega)

theorem chain_incoming_unique (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) :
    colUnique n (fun i j => quotientEdge (ns i) (ns j)) := by
  intro j hj i hi k hk he1 he2
  have h1 := (quotientEdge_iff _ _).mp he1
  have h2 := (quotientEdge_iff _ _).mp he2
  have ha := h.1 i hi
  have hb := h.1 k hk
  have hcomp := chain_comparable n ns h i k hi hk
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact chain_injective n ns h i k hi hk (by omega)
  · have heq : 2 * ns i = 3 * ns k := by omega
    rcases hcomp with hik | hki
    · obtain ⟨t, ht⟩ := hik
      have hcancel : 2 = 3*t := by
        apply Nat.eq_of_mul_eq_mul_left ha
        calc
          ns i * 2 = 2 * ns i := Nat.mul_comm _ _
          _ = 3 * ns k := heq
          _ = ns i * (3*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
    · obtain ⟨t, ht⟩ := hki
      have hcancel : 3 = 2*t := by
        apply Nat.eq_of_mul_eq_mul_left hb
        calc
          ns k * 3 = 3 * ns k := Nat.mul_comm _ _
          _ = 2 * ns i := heq.symm
          _ = ns k * (2*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
  · have heq : 3 * ns i = 2 * ns k := by omega
    rcases hcomp with hik | hki
    · obtain ⟨t, ht⟩ := hik
      have hcancel : 3 = 2*t := by
        apply Nat.eq_of_mul_eq_mul_left ha
        calc
          ns i * 3 = 3 * ns i := Nat.mul_comm _ _
          _ = 2 * ns k := heq
          _ = ns i * (2*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
    · obtain ⟨t, ht⟩ := hki
      have hcancel : 2 = 3*t := by
        apply Nat.eq_of_mul_eq_mul_left hb
        calc
          ns k * 2 = 2 * ns k := Nat.mul_comm _ _
          _ = 3 * ns i := heq.symm
          _ = ns k * (3*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
  · exact chain_injective n ns h i k hi hk (by omega)

theorem strictChain_edgeForm_nonnegative (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (x : Nat → R) :
    0 ≤ 2 * sumN n (fun i => (x i)^2) +
      2 * sum2 n (fun i j => if quotientEdge (ns i) (ns j) then x i*x j else 0) := by
  exact boundedDegree_positive n _ x
    (chain_outgoing_unique n ns h) (chain_incoming_unique n ns h)

def c (q : Nat) : R :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def entry (a b : Nat) : R := c (max a b / min a b)

def chainQuadratic (n : Nat) (ns : Nat → Nat) (x : Nat → R) : R :=
  sum2 n (fun i j => x i * entry (ns i) (ns j) * x j)

theorem entry_symmetric (a b : Nat) : (entry a b : R) = entry b a := by
  simp only [entry, Nat.max_comm, Nat.min_comm]

theorem c_strict_divisor (a b : Nat) (ha : 0 < a) (hab : a < b) (hd : a ∣ b) :
    (c (b / a) : R) = if quotientEdge a b then 1 else 0 := by
  have hm := Nat.mul_div_cancel' hd
  have hnotone : b/a ≠ 1 := by
    intro he
    rw [he] at hm
    omega
  have heq : (b/a = 4 ∨ b/a = 6) ↔ (b = 4*a ∨ b = 6*a) := by
    constructor
    · intro he
      rcases he with he | he <;> rw [he] at hm <;> omega
    · intro he
      rcases he with he | he
      · left
        rw [he]
        exact Nat.mul_div_cancel 4 ha
      · right
        rw [he]
        exact Nat.mul_div_cancel 6 ha
  simp only [c, if_neg hnotone, quotientEdge, decide_eq_true_eq, heq]

theorem edge_not_reverse (a b : Nat) (ha : 0 < a) (hab : a ≤ b) :
    quotientEdge b a = false := by
  simp [quotientEdge]
  omega

theorem chain_entry (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (i j : Nat) (hi : i < n) (hj : j < n) :
    (entry (ns i) (ns j) : R) =
      (if i=j then 2 else 0) +
      (if quotientEdge (ns i) (ns j) then 1 else 0) +
      (if quotientEdge (ns j) (ns i) then 1 else 0) := by
  by_cases he : i = j
  · subst j
    have hp := h.1 i hi
    have hedge := edge_not_reverse (ns i) (ns i) hp (Nat.le_refl _)
    have hdiv : ns i / ns i = 1 := Nat.div_self hp
    simp [entry, c, hdiv, hedge] <;> grind
  · by_cases hij : i < j
    · have hp := h.1 i hi
      have hlt := (h.2 i hi j hj hij).1
      have hd := (h.2 i hi j hj hij).2
      have hm := c_strict_divisor (R := R) (ns i) (ns j) hp hlt hd
      have hedge := edge_not_reverse (ns i) (ns j) hp (by omega)
      rw [entry, Nat.max_eq_right (by omega), Nat.min_eq_left (by omega), hm]
      simp [he, hedge] <;> grind
    · have hji : j < i := by omega
      have hp := h.1 j hj
      have hlt := (h.2 j hj i hi hji).1
      have hd := (h.2 j hj i hi hji).2
      have hm := c_strict_divisor (R := R) (ns j) (ns i) hp hlt hd
      have hedge := edge_not_reverse (ns j) (ns i) hp (by omega)
      rw [entry, Nat.max_eq_left (by omega), Nat.min_eq_right (by omega), hm]
      simp [he, hedge] <;> grind

theorem sumN_single (n k : Nat) (hk : k < n) (v : R) :
    sumN n (fun i => if i = k then v else 0) = v := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn : k = n
    · subst k
      have hz : sumN n (fun i => if i=n then v else 0) = 0 := by
        calc
          _ = sumN n (fun _ => (0 : R)) := by
            apply sumN_congr
            intro i hi
            have hne : i ≠ n := by omega
            simp [hne]
          _ = 0 := sumN_zero_fn n
      rw [sumN_succ, hz]
      simp <;> grind
    · have hkn : k < n := by omega
      rw [sumN_succ, ih hkn]
      have hnk : n ≠ k := by omega
      simp [hnk] <;> grind

theorem sum2_diagonal (n : Nat) (f : Nat → R) :
    sum2 n (fun i j => if j=i then f i else 0) = sumN n f := by
  apply sumN_congr
  intro i hi
  exact sumN_single n i hi (f i)

theorem sum2_reverse (n : Nat) (E : Nat → Nat → Bool) (x : Nat → R) :
    sum2 n (fun i j => if E j i then x i*x j else 0) =
      sum2 n (fun i j => if E i j then x i*x j else 0) := by
  unfold sum2
  rw [sumN_swap]
  apply sumN_congr
  intro i hi
  apply sumN_congr
  intro j hj
  by_cases he : E i j = true <;> simp [he] <;> grind

theorem strictChain_quadratic_identity (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (x : Nat → R) :
    chainQuadratic n ns x = 2 * sumN n (fun i => (x i)^2) +
      2 * sum2 n (fun i j => if quotientEdge (ns i) (ns j) then x i*x j else 0) := by
  have hp : chainQuadratic n ns x =
      sum2 n (fun i j =>
        (if j=i then 2*(x i)^2 else 0) +
        (if quotientEdge (ns i) (ns j) then x i*x j else 0) +
        (if quotientEdge (ns j) (ns i) then x i*x j else 0)) := by
    apply sum2_congr
    intro i hi j hj
    have he := chain_entry (R := R) n ns h i j hi hj
    rw [he]
    by_cases hij : i=j
    · subst j
      cases quotientEdge (ns i) (ns i) <;> simp <;> grind
    · have hji : j ≠ i := by omega
      cases quotientEdge (ns i) (ns j) <;> cases quotientEdge (ns j) (ns i) <;>
        simp [hij, hji] <;> grind
  rw [hp, sum2_add, sum2_add, sum2_diagonal, sumN_mul, sum2_reverse]
  grind

/- Main all-size literal strict-chain theorem.  It quantifies over the
integer indices, length, divisibility relations and all scalar test vectors. -/
theorem strictChain_positiveSemidefinite (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (x : Nat → R) :
    0 ≤ chainQuadratic n ns x := by
  rw [strictChain_quadratic_identity n ns h x]
  exact strictChain_edgeForm_nonnegative n ns h x

#print axioms boundedDegree_positive
#print axioms chain_outgoing_unique
#print axioms chain_incoming_unique
#print axioms strictChain_edgeForm_nonnegative
#print axioms strictChain_quadratic_identity
#print axioms strictChain_positiveSemidefinite

end ChainPositivity19
