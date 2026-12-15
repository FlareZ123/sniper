import Std

namespace MeteredLookahead50

/-- A positive, finite weighted row. -/
def row {Q : Type} : List (Nat × Q) → (Q → Nat) → Nat
  | [], _ => 0
  | (w, q) :: xs, f => w * f q + row xs f

theorem row_mono {Q : Type} (xs : List (Nat × Q)) (f g : Q → Nat)
    (h : ∀ q, f q ≤ g q) : row xs f ≤ row xs g := by
  induction xs with
  | nil => simp [row]
  | cons a xs ih =>
    rcases a with ⟨w, q⟩
    exact Nat.add_le_add (Nat.mul_le_mul_left w (h q)) ih

theorem row_scale {Q : Type} (xs : List (Nat × Q)) (f : Q → Nat) (c : Nat) :
    row xs (fun q => c * f q) = c * row xs f := by
  induction xs with
  | nil => simp [row]
  | cons a xs ih =>
    rcases a with ⟨w, q⟩
    simp [row, ih, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

/-- The gap belonging to the added oldest occupant redirects to its predecessor. -/
theorem redirect (rest a z prev : Nat) :
    (rest + a * z) - a * z + a * prev = rest + a * prev := by
  omega

/-- Any lower robust phase row lifts through the literal operator. -/
theorem lower_phase {Q A B : Type} (edges : Q → List (Nat × Q))
    (p : Q → A) (p' : Q → B) (v : A → Nat) (w : B → Nat) (f : Q → Nat)
    (hv : ∀ q, v (p q) ≤ f q)
    (hw : ∀ q, w (p' q) ≤ row (edges q) (fun z => v (p z))) :
    ∀ q, w (p' q) ≤ row (edges q) f := by
  intro q
  exact Nat.le_trans (hw q) (row_mono (edges q) _ _ hv)

theorem upper_phase {Q A B : Type} (edges : Q → List (Nat × Q))
    (p : Q → A) (p' : Q → B) (v : A → Nat) (w : B → Nat) (f : Q → Nat)
    (hv : ∀ q, f q ≤ v (p q))
    (hw : ∀ q, row (edges q) (fun z => v (p z)) ≤ w (p' q)) :
    ∀ q, row (edges q) f ≤ w (p' q) := by
  intro q
  exact Nat.le_trans (row_mono (edges q) _ _ hv) (hw q)

/-- Refinement of a partition improves an attained robust minimum. -/
theorem refine_min {Q A B : Type} (coarse : Q → A) (fine : Q → B)
    (forget : B → A) (c : A → Nat) (f : B → Nat) (u v : Q → Nat)
    (factor : ∀ q, coarse q = forget (fine q))
    (valid : ∀ q, c (coarse q) ≤ u q) (compare : ∀ q, u q ≤ v q)
    (attain : ∀ q, ∃ z, fine z = fine q ∧ f (fine q) = v z) :
    ∀ q, c (coarse q) ≤ f (fine q) := by
  intro q
  obtain ⟨z, hz, hval⟩ := attain q
  have hcz : coarse z = coarse q := by rw [factor z, factor q, hz]
  rw [hval, ← hcz]
  exact Nat.le_trans (valid z) (compare z)

theorem refine_max {Q A B : Type} (coarse : Q → A) (fine : Q → B)
    (forget : B → A) (c : A → Nat) (f : B → Nat) (u v : Q → Nat)
    (factor : ∀ q, coarse q = forget (fine q))
    (valid : ∀ q, u q ≤ c (coarse q)) (compare : ∀ q, v q ≤ u q)
    (attain : ∀ q, ∃ z, fine z = fine q ∧ f (fine q) = v z) :
    ∀ q, f (fine q) ≤ c (coarse q) := by
  intro q
  obtain ⟨z, hz, hval⟩ := attain q
  have hcz : coarse z = coarse q := by rw [factor z, factor q, hz]
  rw [hval, ← hcz]
  exact Nat.le_trans (compare z) (valid z)

/-- Iteration of a complete same-phase cycle. -/
def iter {Q : Type} (op : (Q → Nat) → (Q → Nat)) (f : Q → Nat) : Nat → Q → Nat
  | 0 => f
  | k+1 => op (iter op f k)

/-- Exact rational lower Collatz certificate; no floating point rate is used. -/
theorem cycle_lower {Q : Type} (op : (Q → Nat) → (Q → Nat)) (f : Q → Nat)
    (p q : Nat)
    (mono : ∀ a b : Q → Nat, (∀ x, a x ≤ b x) → ∀ x, op a x ≤ op b x)
    (scale : ∀ (c : Nat) (a : Q → Nat) x, op (fun y => c * a y) x = c * op a x)
    (h : ∀ x, p * f x ≤ q * op f x) :
    ∀ k x, p^k * f x ≤ q^k * iter op f k x := by
  intro k
  induction k with
  | zero => intro x; simp [iter]
  | succ k ih =>
    intro x
    have hh := mono (fun y => p^k * f y) (fun y => q^k * iter op f k y) ih x
    rw [scale, scale] at hh
    calc
      p^(k+1) * f x = p^k * (p * f x) := by simp [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ p^k * (q * op f x) := Nat.mul_le_mul_left _ (h x)
      _ = q * (p^k * op f x) := by simp [Nat.mul_left_comm]
      _ ≤ q * (q^k * op (iter op f k) x) := Nat.mul_le_mul_left _ hh
      _ = q^(k+1) * iter op f (k+1) x := by
        simp [iter, Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem cycle_upper {Q : Type} (op : (Q → Nat) → (Q → Nat)) (f : Q → Nat)
    (p q : Nat)
    (mono : ∀ a b : Q → Nat, (∀ x, a x ≤ b x) → ∀ x, op a x ≤ op b x)
    (scale : ∀ (c : Nat) (a : Q → Nat) x, op (fun y => c * a y) x = c * op a x)
    (h : ∀ x, q * op f x ≤ p * f x) :
    ∀ k x, q^k * iter op f k x ≤ p^k * f x := by
  intro k
  induction k with
  | zero => intro x; simp [iter]
  | succ k ih =>
    intro x
    have hh := mono (fun y => q^k * iter op f k y) (fun y => p^k * f y) ih x
    rw [scale, scale] at hh
    calc
      q^(k+1) * iter op f (k+1) x = q * (q^k * op (iter op f k) x) := by
        simp [iter, Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ ≤ q * (p^k * op f x) := Nat.mul_le_mul_left _ hh
      _ = p^k * (q * op f x) := by simp [Nat.mul_left_comm]
      _ ≤ p^k * (p * f x) := Nat.mul_le_mul_left _ (h x)
      _ = p^(k+1) * f x := by simp [Nat.pow_succ, Nat.mul_assoc]

#print axioms row_mono
#print axioms row_scale
#print axioms redirect
#print axioms lower_phase
#print axioms upper_phase
#print axioms refine_min
#print axioms refine_max
#print axioms cycle_lower
#print axioms cycle_upper
end MeteredLookahead50
