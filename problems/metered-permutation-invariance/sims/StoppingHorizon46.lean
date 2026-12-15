import Std

/-! Agent 46: signed, rationally scaled state-dependent one/two-step
    stopping certificate. No positivity assumption on the test function is
    needed, only on the scales and on the linear operator's order action. -/
namespace StoppingHorizon46

variable {ι : Type}

def iter (T : (ι → Int) → (ι → Int)) (f : ι → Int) : Nat → ι → Int
  | 0 => f
  | n+1 => T (iter T f n)

def MonotoneRows (T : (ι → Int) → (ι → Int)) : Prop :=
  ∀ (u v : ι → Int), (∀ x, u x ≤ v x) → ∀ x, T u x ≤ T v x

def PositiveHomogeneous (T : (ι → Int) → (ι → Int)) : Prop :=
  ∀ (c : Int), 0 ≤ c → ∀ (u : ι → Int) (x : ι),
    T (fun y => c * u y) x = c * T u x

theorem liftScaled (T : (ι → Int) → (ι → Int))
    (hm : MonotoneRows T) (hs : PositiveHomogeneous T)
    {a b : Int} (ha : 0 ≤ a) (hb : 0 ≤ b) {u v : ι → Int}
    (h : ∀ x, a * u x ≤ b * v x) :
    ∀ x, a * T u x ≤ b * T v x := by
  intro x
  have z := hm (fun y => a * u y) (fun y => b * v y) h x
  rw [hs a ha u x, hs b hb v x] at z
  exact z

/-- If each literal state has either a one-step or a two-step signed
    rate inequality, the two initial anchor inequalities propagate to
    every length. The rational rate is p/q, anchor factor A/B. -/
theorem signedStopping (T : (ι → Int) → (ι → Int)) (f : ι → Int)
    (hm : MonotoneRows T) (hs : PositiveHomogeneous T)
    (A B p q : Int) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hp : 0 ≤ p) (hq : 0 ≤ q)
    (h0 : ∀ x, A * f x ≤ B * f x)
    (h1 : ∀ x, A * p * f x ≤ B * q * T f x)
    (hstop : ∀ x, p * f x ≤ q * T f x ∨
      (p * p) * f x ≤ (q * q) * T (T f) x) :
    ∀ n : Nat, ∀ x, A * p^n * f x ≤ B * q^n * iter T f n x := by
  let good (n : Nat) := ∀ x, A * p^n * f x ≤ B * q^n * iter T f n x
  have ha (n : Nat) : 0 ≤ A * p^n := Int.mul_nonneg hA (Int.pow_nonneg hp)
  have hb (n : Nat) : 0 ≤ B * q^n := Int.mul_nonneg hB (Int.pow_nonneg hq)
  have pair : ∀ n : Nat, good n ∧ good (n+1) := by
    intro n
    induction n with
    | zero =>
      constructor
      · simpa [good, iter] using h0
      · simpa [good, iter, Int.pow_succ] using h1
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      intro x
      have l1 := liftScaled T hm hs (ha (n+1)) (hb (n+1)) ih.2
      have l2a := liftScaled T hm hs (ha n) (hb n) ih.1
      have l2 := liftScaled T hm hs (ha n) (hb n) l2a
      rcases hstop x with h | h
      · calc
          A * p^(n+1+1) * f x = (A * p^(n+1)) * (p * f x) := by
            rw [Int.pow_succ]; ac_rfl
          _ ≤ (A * p^(n+1)) * (q * T f x) := Int.mul_le_mul_of_nonneg_left h (ha (n+1))
          _ = q * ((A * p^(n+1)) * T f x) := by ac_rfl
          _ ≤ q * ((B * q^(n+1)) * T (iter T f (n+1)) x) :=
            Int.mul_le_mul_of_nonneg_left (l1 x) hq
          _ = B * q^(n+1+1) * iter T f (n+1+1) x := by
            change q * ((B * q^(n+1)) * T (iter T f (n+1)) x) =
              B * q^(n+1+1) * T (iter T f (n+1)) x
            rw [Int.pow_succ q (n+1)]; ac_rfl
      · calc
          A * p^(n+1+1) * f x = (A * p^n) * ((p*p) * f x) := by
            rw [Int.pow_succ, Int.pow_succ]; ac_rfl
          _ ≤ (A * p^n) * ((q*q) * T (T f) x) := Int.mul_le_mul_of_nonneg_left h (ha n)
          _ = (q*q) * ((A * p^n) * T (T f) x) := by ac_rfl
          _ ≤ (q*q) * ((B * q^n) * T (T (iter T f n)) x) :=
            Int.mul_le_mul_of_nonneg_left (l2 x) (Int.mul_nonneg hq hq)
          _ = B * q^(n+1+1) * iter T f (n+1+1) x := by
            change (q*q) * ((B * q^n) * T (T (iter T f n)) x) =
              B * q^(n+1+1) * T (T (iter T f n)) x
            rw [Int.pow_succ q (n+1), Int.pow_succ q n]; ac_rfl
  intro n
  exact (pair n).1

/-- Applying any nonnegative homogeneous prefix functional preserves
    the signed scaled certificate. -/
theorem prefixScaled (T : (ι → Int) → (ι → Int)) (f : ι → Int)
    (P : (ι → Int) → Int)
    (pm : ∀ (u v : ι → Int), (∀ x, u x ≤ v x) → P u ≤ P v)
    (ps : ∀ (c : Int), 0 ≤ c → ∀ u, P (fun x => c * u x) = c * P u)
    {A B p q : Int} (hA : 0 ≤ A) (hB : 0 ≤ B) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (h : ∀ n : Nat, ∀ x, A * p^n * f x ≤ B * q^n * iter T f n x) :
    ∀ n : Nat, A * p^n * P f ≤ B * q^n * P (iter T f n) := by
  intro n
  have z := pm (fun x => A * p^n * f x) (fun x => B * q^n * iter T f n x) (h n)
  rw [ps _ (Int.mul_nonneg hA (Int.pow_nonneg hp)),
      ps _ (Int.mul_nonneg hB (Int.pow_nonneg hq))] at z
  exact z

#print axioms signedStopping
#print axioms prefixScaled
end StoppingHorizon46
