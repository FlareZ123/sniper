import Std

/- Arithmetic cores of the sharp DDI induced-embedding overhead construction.
   Graph geometry and asymptotic estimates are handled in the accompanying proof. -/
namespace DDISharp35

/-- LSB-first binary number, used for a read block. -/
def bitValue : List Bool → Nat
  | [] => 0
  | x :: xs => (if x then 1 else 0) + 2 * bitValue xs

def ones : List Bool → Nat
  | [] => 0
  | x :: xs => (if x then 1 else 0) + ones xs

/-- Binary decoding is unique at any prescribed block length. -/
theorem bitValue_inj {xs ys : List Bool}
    (hl : xs.length = ys.length) (hv : bitValue xs = bitValue ys) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      cases x <;> cases y <;> simp [bitValue] at hv
      · congr 1
        exact ih hl (by omega)
      · omega
      · omega
      · congr 1
        exact ih hl (by omega)

/-- Blocks are processed from deepest layer to shallowest.  Already decoded
    future singleton rails contribute the running number a of positive bits. -/
def readLayers (a : Nat) : List (List Bool) → List Nat
  | [] => []
  | x :: xs => (1 + a + bitValue x) :: readLayers (a + ones x) xs

/-- Adding the contributions of all future singleton rails does not lose any
    information: equality of near-layer counts recovers every block. -/
theorem readLayers_inj (a : Nat) {xs ys : List (List Bool)}
    (hl : xs.map List.length = ys.map List.length)
    (hv : readLayers a xs = readLayers a ys) : xs = ys := by
  induction xs generalizing ys a with
  | nil => cases ys <;> simp_all [readLayers]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      simp only [List.map_cons, List.cons.injEq] at hl
      simp only [readLayers, List.cons.injEq] at hv
      have he : x = y := bitValue_inj hl.1 (by omega)
      subst y
      exact congrArg (List.cons x) (ih (a + ones x) hl.2 hv.2)

/-- High layers are independent of H's internal edges.  In a distance layer
    the near contributions of the next coding layer plus the far contributions
    of the current layer are the only variable terms.  Backwards cancellation
    recovers all near counts. -/
theorem recoverNear (D : Nat) (w tail x y : Nat → Int)
    (hx : x (D+1) = 0) (hy : y (D+1) = 0)
    (h : ∀ j, 2 ≤ j → j ≤ D →
       x (j+1) + w j - x j + tail (j+1) =
       y (j+1) + w j - y j + tail (j+1)) :
    ∀ j, 2 ≤ j → j ≤ D+1 → x j = y j := by
  have step : ∀ k, k ≤ D-1 → x (D+1-k) = y (D+1-k) := by
    intro k
    induction k with
    | zero => intro _; simpa using hx.trans hy.symm
    | succ k ih =>
      intro hk
      have hi := ih (by omega)
      have hh := h (D-k) (by omega) (by omega)
      have e1 : D-k+1 = D+1-k := by omega
      have e2 : D+1-(k+1) = D-k := by omega
      rw [e1, hi] at hh
      rw [e2]
      omega
  intro j hj hj'
  have he := step (D+1-j) (by omega)
  have eq : D+1-(D+1-j) = j := by omega
  simpa only [eq] using he

/-- Large separated marginals cannot be hidden by the other core vertices or
    the at most one pendant-path vertex in a fixed distance layer. -/
theorem margin_separates (m a b x y : Nat)
    (hab : a + m < b) (hx : x ≤ m) (_hy : y ≤ m) : a+x ≠ b+y := by omega

/-- The antiregular threshold graph has degrees i minus one exactly when
    its self-pair would satisfy the threshold.  Equal degrees at distinct
    indices can occur only across the unique middle transition. -/
def antiDegree (p i : Nat) : Nat := i - if 2*i ≥ p+1 then 1 else 0

theorem antiDegree_unique_collision (p i j : Nat)
    (hi : 1 ≤ i) (hij : i < j) (hj : j ≤ p)
    (heq : antiDegree p i = antiDegree p j) :
    j = i+1 ∧ 2*i < p+1 ∧ p+1 ≤ 2*j := by
  unfold antiDegree at heq
  split at heq <;> split at heq <;> omega

/-- If the sum of widths is at least the sum of nonnegative affine lower
    bounds, the discrete triangular expression is exact.  This identity is
    the finite summation step in the sharp lower constant argument. -/
def stairSum (K L : Int) : Nat → Int
  | 0 => 0
  | n+1 => stairSum K L n + (K - (n : Int)*L)

theorem stairSum_formula (K L : Int) (n : Nat) :
    2 * stairSum K L n = 2*(n : Int)*K - (n : Int)*((n : Int)-1)*L := by
  induction n with
  | zero => simp [stairSum]
  | succ n ih =>
    rw [stairSum]
    push_cast
    grind [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_comm,
      Int.mul_assoc, Int.mul_left_comm]

#print axioms bitValue_inj
#print axioms readLayers_inj
#print axioms recoverNear
#print axioms margin_separates
#print axioms antiDegree_unique_collision
#print axioms stairSum_formula
end DDISharp35
