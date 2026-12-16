import Std

/-! Discrete algebra for randomized localized scale projections.
The continuous norm, sampling expectation, and analytic inverse estimates
are not modeled as axioms or asserted as kernel theorems here. -/
namespace RandomScale80

def dist (i j : Int) : Nat := (i-j).natAbs

theorem dist_triangle (i j k : Int) : dist i k ≤ dist i j + dist j k := by
  have he : i-k = (i-j)+(j-k) := by omega
  unfold dist
  rw [he]
  exact Int.natAbs_add_le _ _

theorem dist_symm (i j : Int) : dist i j = dist j i := by
  unfold dist
  have he : i-j = -(j-i) := by omega
  rw [he, Int.natAbs_neg]

def capped (i l : Int) (R : Nat) : Nat := min (dist i l) R

theorem capped_diff (i j l : Int) (R : Nat) :
    capped i l R ≤ capped j l R + dist i j := by
  have h := dist_triangle i j l
  unfold capped
  omega

-- A denominator-free discrete version of the exponential weight-ratio bound.
theorem capped_weight (b R : Nat) (hb : 0 < b) (i j l : Int) :
    b ^ capped i l R ≤ b ^ capped j l R * b ^ dist i j := by
  rw [← Nat.pow_add]
  exact Nat.pow_le_pow_right hb (capped_diff i j l R)

theorem weight_path (b : Nat) (hb : 0 < b) (i j k : Int) :
    b ^ dist i k ≤ b ^ dist i j * b ^ dist j k := by
  rw [← Nat.pow_add]
  exact Nat.pow_le_pow_right hb (dist_triangle i j k)

-- Exact scalar sum identity underlying a discrete-label disjoint-support
-- p-power identity. W can stand for any nonnegative power weight, W(0)=0.
-- A formulation with indexed labels, allowing equal nonzero values but
-- excluding two distinct nonzero indices (not just unequal values).
theorem sum_zero_of_all_zero {α : Type} (f : α → Int) (xs : List α)
    (h : ∀ x ∈ xs, f x = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem disjoint_label_sum {α : Type} (W : Int → Nat) (h0 : W 0 = 0)
    (f : α → Int) (xs : List α) (hn : xs.Nodup)
    (h : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b → f a = 0 ∨ f b = 0) :
    W (xs.map f).sum = (xs.map (fun x => W (f x))).sum := by
  induction xs with
  | nil => simp [h0]
  | cons a xs ih =>
    have hh := List.nodup_cons.mp hn
    have ht : ∀ x ∈ xs, ∀ y ∈ xs, x ≠ y → f x = 0 ∨ f y = 0 :=
      fun x hx y hy hxy => h x (by simp [hx]) y (by simp [hy]) hxy
    by_cases ha : f a = 0
    · simp [ha, h0, ih hh.2 ht]
    · have hz : ∀ b ∈ xs, f b = 0 := by
        intro b hb
        have hab : a ≠ b := fun he => hh.1 (he ▸ hb)
        exact (h a (by simp) b (by simp [hb]) hab).resolve_left ha
      have hz1 := sum_zero_of_all_zero f xs hz
      have hi := ih hh.2 ht
      rw [hz1, h0] at hi
      simp [hz1, ← hi]

-- Regularization uses differences to kill low polynomial powers and
-- multiplies each discrete Laplace mass by a nonzero factor. The following
-- integer identities are exact finite algebra, not a complex-analysis proof.
def diff (f : Int → Int) (x : Int) : Int := f (x+1) - f x

def diffs (L : Nat) (f : Int → Int) : Int → Int :=
  match L with
  | 0 => f
  | L+1 => diff (diffs L f)

theorem diff_const (c : Int) : diff (fun _ => c) = fun _ => 0 := by
  funext x
  simp [diff]

theorem diff_mul_const (c : Int) (f : Int → Int) :
    diff (fun x => c * f x) = fun x => c * diff f x := by
  funext x
  simp [diff, Int.mul_sub]

theorem diffs_mul_const (L : Nat) (c : Int) (f : Int → Int) :
    diffs L (fun x => c * f x) = fun x => c * diffs L f x := by
  induction L with
  | zero => rfl
  | succ L ih => simp only [diffs, ih, diff_mul_const]

-- Falling-factorial polynomials span polynomials degree by degree since
-- each is monic. This checks their exact finite difference recurrence.
def falling (k : Nat) (x : Int) : Int :=
  match k with
  | 0 => 1
  | k+1 => falling k x * (x-(k : Int))

theorem diff_falling (k : Nat) (x : Int) :
    diff (falling (k+1)) x = (k+1 : Nat) * falling k x := by
  induction k with
  | zero => simp [diff, falling]; omega
  | succ k ih =>
    unfold diff at ih ⊢
    simp only [falling, Int.natCast_succ] at ih ⊢
    -- This uses only the ring axioms and the previous difference identity.
    grind

theorem falling_annihilated (k : Nat) : diffs (k+1) (falling k) = fun _ => 0 := by
  -- First show the difference operator commutes with its iterates.
  have comm (L : Nat) (f : Int → Int) : diffs L (diff f) = diff (diffs L f) := by
    induction L with
    | zero => rfl
    | succ L ih => simp only [diffs, ih]
  induction k with
  | zero => exact diff_const 1
  | succ k ih =>
    change diff (diffs (k+1) (falling (k+1))) = _
    rw [← comm]
    have h : diff (falling (k+1)) = fun x => (k+1 : Nat) * falling k x := by
      funext x
      exact diff_falling k x
    rw [h, diffs_mul_const, ih]
    simp

-- A version on natural indices for the exponential factor (b-1)^L.
def ndiff (f : Nat → Int) (n : Nat) : Int := f (n+1)-f n

def ndiffs (L : Nat) (f : Nat → Int) : Nat → Int :=
  match L with
  | 0 => f
  | L+1 => ndiff (ndiffs L f)

theorem geometric_diff (b : Int) (L n : Nat) :
    ndiffs L (fun n => b^n) n = (b-1)^L * b^n := by
  induction L generalizing n with
  | zero => simp [ndiffs]
  | succ L ih =>
    simp only [ndiffs, ndiff, ih, Int.pow_succ]
    simp only [Int.mul_sub, Int.mul_one]
    grind

#print axioms dist_triangle
#print axioms dist_symm
#print axioms capped_diff
#print axioms capped_weight
#print axioms weight_path
#print axioms disjoint_label_sum
#print axioms diff_falling
#print axioms falling_annihilated
#print axioms geometric_diff
end RandomScale80
