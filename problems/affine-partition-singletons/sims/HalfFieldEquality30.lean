import Std

/-! Core universal lemmas for the binary half-field equality classification.
The triangular theorem formalizes coefficient extraction for arbitrary
finite-field moment matrices (including weighted monomial degree), rather
than an arithmetic example. The geometric and interpolation bridges are
proved in the accompanying manuscript. -/
namespace HalfFieldEquality30
open Lean.Grind

section FiniteAlgebra
variable {R : Type} [Field R]

def sumOn (xs : List I) (f : I → R) : R :=
  match xs with
  | [] => 0
  | x :: tail => f x + sumOn tail f

theorem sumOn_all_zero (xs : List I) (f : I → R)
    (hz : ∀ x ∈ xs, f x = 0) : sumOn xs f = 0 := by
  induction xs with
  | nil => rfl
  | cons x tail ih =>
    rw [sumOn, hz x (by simp), ih (fun y hy => hz y (by simp [hy]))]
    exact Semiring.add_zero 0

theorem sumOn_unique [DecidableEq I] (xs : List I) (f : I → R) (i : I)
    (hn : xs.Nodup) (hi : i ∈ xs)
    (hz : ∀ j ∈ xs, j ≠ i → f j = 0) : sumOn xs f = f i := by
  induction xs with
  | nil => simp at hi
  | cons x tail ih =>
    have ht := List.nodup_cons.mp hn
    by_cases hxi : x = i
    · subst x
      rw [sumOn, sumOn_all_zero tail f]
      · exact Semiring.add_zero _
      · intro j hj
        exact hz j (by simp [hj]) (fun h => ht.1 (h ▸ hj))
    · have htail : i ∈ tail := by simpa [List.mem_cons, Ne.symm hxi] using hi
      rw [sumOn, hz x (by simp) hxi, ih ht.2 htail (fun j hj h => hz j (by simp [hj]) h)]
      rw [Semiring.add_comm, Semiring.add_zero]

theorem cancel_nonzero (a b : R) (ha : a ≠ 0) (h : a * b = 0) : b = 0 := by
  have e := congrArg (fun z : R => a⁻¹ * z) h
  rw [← Semiring.mul_assoc, Field.inv_mul_cancel ha, Semiring.one_mul, Semiring.mul_zero] at e
  exact e

/-- Universal finite triangular moment elimination. Index by a monomial
exponent vector, use complementary exponents in each tested row, and
rank by the sum of the complementary exponents. A kernel entry can
be nonzero off the diagonal only at a strictly smaller rank. This
includes the weighted graph-of-squaring degree used in the proof. -/
theorem triangular_vanish [DecidableEq I] (xs : List I) (hn : xs.Nodup)
    (c : I → R) (rank : I → Nat) (active : I → Prop) (kernel : I → I → R)
    (diag : ∀ i ∈ xs, kernel i i ≠ 0)
    (tri : ∀ i ∈ xs, ∀ j ∈ xs, i ≠ j → kernel i j ≠ 0 →
      rank j < rank i ∧ (active i → active j))
    (eqs : ∀ i ∈ xs, active i → sumOn xs (fun j => kernel i j * c j) = 0) :
    ∀ i ∈ xs, active i → c i = 0 := by
  have aux : ∀ n : Nat, ∀ i : I, rank i = n → i ∈ xs → active i → c i = 0 := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro i hr hi ha
      have hz : ∀ j ∈ xs, j ≠ i → kernel i j * c j = 0 := by
        intro j hj hji
        by_cases hk : kernel i j = 0
        · rw [hk, Semiring.zero_mul]
        · have h := tri i hi j hj (Ne.symm hji) hk
          have hjr : rank j < n := by omega
          have hc := ih (rank j) hjr j rfl hj (h.2 ha)
          rw [hc, Semiring.mul_zero]
      have hs := sumOn_unique xs (fun j => kernel i j * c j) i hn hi hz
      have he := eqs i hi ha
      rw [hs] at he
      exact cancel_nonzero _ _ (diag i hi) he
  intro i hi ha
  exact aux (rank i) i rfl hi ha

theorem sumOn_add (xs : List I) (f g : I → R) :
    sumOn xs (fun i => f i + g i) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => rw [sumOn, sumOn, sumOn, Semiring.add_zero]
  | cons i tail ih =>
    simp only [sumOn, ih]
    grind

theorem sumOn_scale (xs : List I) (a : R) (f : I → R) :
    sumOn xs (fun i => a * f i) = a * sumOn xs f := by
  induction xs with
  | nil => simp [sumOn, Semiring.mul_zero]
  | cons i tail ih =>
    simp only [sumOn, ih, Semiring.left_distrib]

theorem sumOn_congr (xs : List I) (f g : I → R)
    (h : ∀ i ∈ xs, f i = g i) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons i tail ih =>
    rw [sumOn, sumOn, h i (by simp), ih (fun j hj => h j (by simp [hj]))]

theorem sumOn_swap (xs : List I) (ys : List J) (f : I → J → R) :
    sumOn xs (fun i => sumOn ys (f i)) = sumOn ys (fun j => sumOn xs (fun i => f i j)) := by
  induction xs with
  | nil =>
    change 0 = sumOn ys (fun _ => 0)
    rw [sumOn_all_zero ys _ (by intros; rfl)]
  | cons i tail ih =>
    change sumOn ys (f i) + sumOn tail (fun i => sumOn ys (f i)) = _
    rw [ih, ← sumOn_add]
    rfl

/-- Fourier inversion's zero-transform implication for any finite orthogonal
character table, over a field in which its diagonal constant is nonzero.
No reliance on a numerical transform or a search. -/
theorem orthogonal_vanish [DecidableEq I] (xs : List I) (hn : xs.Nodup)
    (ts : List J) (c : I → R) (chi : J → I → R) (k : R) (hk : k ≠ 0)
    (ortho : ∀ i ∈ xs, ∀ j ∈ xs,
      sumOn ts (fun t => chi t i * chi t j) = if i = j then k else 0)
    (eqs : ∀ t ∈ ts, sumOn xs (fun j => chi t j * c j) = 0) :
    ∀ i ∈ xs, c i = 0 := by
  intro i hi
  have hz : sumOn ts (fun t => chi t i * sumOn xs (fun j => chi t j * c j)) = 0 := by
    apply sumOn_all_zero
    intro t ht
    rw [eqs t ht, Semiring.mul_zero]
  have he : sumOn ts (fun t => chi t i * sumOn xs (fun j => chi t j * c j)) =
      sumOn xs (fun j => (if i = j then k else 0) * c j) := by
    calc
      _ = sumOn ts (fun t => sumOn xs (fun j => (chi t i * chi t j) * c j)) := by
        apply sumOn_congr
        intro t ht
        rw [← sumOn_scale]
        apply sumOn_congr
        intro j hj
        exact (Semiring.mul_assoc _ _ _).symm
      _ = sumOn xs (fun j => sumOn ts (fun t => (chi t i * chi t j) * c j)) := sumOn_swap _ _ _
      _ = _ := by
        apply sumOn_congr
        intro j hj
        have hs : sumOn ts (fun t => (chi t i * chi t j) * c j) =
            c j * sumOn ts (fun t => chi t i * chi t j) := by
          rw [← sumOn_scale]
          apply sumOn_congr
          intro t ht
          exact CommSemiring.mul_comm _ _
        rw [hs, ortho i hi j hj, CommSemiring.mul_comm]
  rw [he] at hz
  have hsingle := sumOn_unique xs (fun j => (if i = j then k else 0) * c j) i hn hi (by
    intro j hj hji
    rw [ite_eq_right (Ne.symm hji), Semiring.zero_mul])
  rw [hsingle, ite_eq_left rfl] at hz
  exact cancel_nonzero _ _ hk hz
end FiniteAlgebra

/-- The row/column dichotomy is not an enumerated matrix check. -/
theorem grid_dichotomy (a : I → J → Nat) (m : Nat) (hm : 3 ≤ m)
    (row : ∀ i, (∀ j, a i j = 2) ∨ (∀ j, a i j = 0 ∨ a i j = m))
    (col : ∀ j, (∀ i, a i j = 2) ∨ (∀ i, a i j = 0 ∨ a i j = m)) :
    (∀ i j, a i j = 2) ∨ (∀ i j, a i j = 0 ∨ a i j = m) := by
  classical
  by_cases h : ∃ i j, a i j = 2
  · obtain ⟨i0, j0, h0⟩ := h
    have hr : ∀ j, a i0 j = 2 := by
      rcases row i0 with h | h
      · exact h
      · have hh := h j0
        omega
    left
    intro i j
    rcases col j with h | h
    · exact h i
    · have hh := h i0
      have h' := hr j
      omega
  · right
    intro i j
    rcases row i with h' | h'
    · exact False.elim (h ⟨i,j,h' j⟩)
    · exact h' j

/-- A q-point row with a separator lower bound must have two or m fibers. -/
theorem separator_endpoints (m r : Int) (hm : 3 ≤ m) (hr : 2 ≤ r ∧ r ≤ m)
    (hs : r * (m + 2 - r) ≤ 2*m) : r = 2 ∨ r = m := by
  by_cases h2 : r = 2
  · exact Or.inl h2
  by_cases hm' : r = m
  · exact Or.inr hm'
  have hp : 0 < (r-2)*(m-r) := Int.mul_pos (by omega) (by omega)
  have he : (r-2)*(m-r) = r*(m+2-r)-2*m := by grind
  omega

/-- The weighted pair estimate suffices with J strictly below m. -/
theorem weighted_budget (m e J : Int) (hm : 1 ≤ m) (hJ : J < m)
    (h : m*e ≤ m*(m-1)+J) : e ≤ m-1 := by
  by_cases hn : e ≤ m-1
  · exact hn
  have he : m ≤ e := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left he (by omega : 0 ≤ m)
  have hid : m*m = m*(m-1)+m := by grind
  omega

/-- Exact numerator bound for the forbidden projection directions.
With N=q^2/2 the left side is 12*(N-1)*(q+N-3). -/
theorem projection_forbidden (q : Int) (hq : 6 ≤ q) :
    3*(q*q-2)*(q*q+2*q-6) ≤ 4*q*q*q*(q-1) := by
  have h1 : 0 ≤ q*q*(q-4)*(q-6) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)) (by omega)
  have hid : 4*q*q*q*(q-1) - 3*(q*q-2)*(q*q+2*q-6) =
      q*q*(q-4)*(q-6)+12*q-36 := by grind
  omega

/-- The geometric-series bound 3q^2/(8(q-1)) is strictly below q/2. -/
theorem projection_collision_strict (q : Int) (hq : 4 < q) :
    3*q*q < 4*q*(q-1) := by
  have h := Int.mul_pos (by omega : 0 < q) (by omega : 0 < q-4)
  have he : 4*q*(q-1) - 3*q*q = q*(q-4) := by grind
  omega

/-- The complement-cost identity used for the graph of squaring. -/
theorem square_graph_cost (m i j : Nat) (hi : i < 2*m) (hj : j < m) :
    ((i+1)/2+j) + ((2*m-1-i+1)/2+(m-1-j)) = 2*m-1 := by omega

#print axioms triangular_vanish
#print axioms orthogonal_vanish
#print axioms grid_dichotomy
#print axioms separator_endpoints
#print axioms weighted_budget
#print axioms projection_forbidden
#print axioms projection_collision_strict
#print axioms square_graph_cost
end HalfFieldEquality30
