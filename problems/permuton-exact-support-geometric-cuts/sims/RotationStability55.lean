import Lean

/- Algebraic core of the quantitative folded-rotation theorem. The norm is
   abstract: this file checks the reflection defect and finite averaging
   identities, not the measure-theory or continued-fraction facts. -/
namespace RotationStability55

structure FunctionNorm (A : Type) where
  norm : (A → Rat) → Rat
  zero : norm (fun _ => 0) = 0
  triangle : ∀ f g, norm (fun x => f x + g x) ≤ norm f + norm g
  neg : ∀ f, norm (fun x => - f x) = norm f

-- The two marginal reflection residuals imply a rotation residual.
theorem reflection_defect {A : Type} (N : FunctionNorm A)
    (r c : A → A) (p u : A → Rat)
    (hu : ∀ x, u (c x) = u x)
    (hc : ∀ f, N.norm (fun x => f (c x)) = N.norm f) :
    N.norm (fun x => p (r (c x)) - p x) ≤
      N.norm (fun x => p (r x) + p x - 2*u x) +
      N.norm (fun x => p (c x) + p x - 2*u x) := by
  let a := fun x => p (r x) + p x - 2*u x
  let b := fun x => p (c x) + p x - 2*u x
  have he : (fun x => p (r (c x)) - p x) =
      (fun x => a (c x) + -b x) := by
    funext x
    simp only [a,b,hu]
    grind
  rw [he]
  have h := N.triangle (fun x => a (c x)) (fun x => -b x)
  rw [hc, N.neg] at h
  exact h

def iter {A : Type} (g : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => g (iter g n x)

def diff {A : Type} (g : A → A) (p : A → Rat) (n : Nat) : A → Rat :=
  fun x => p (iter g n x) - p x

theorem iter_isometry {A : Type} (N : FunctionNorm A) (g : A → A)
    (hg : ∀ f, N.norm (fun x => f (g x)) = N.norm f)
    (n : Nat) (f : A → Rat) :
    N.norm (fun x => f (iter g n x)) = N.norm f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    change N.norm (fun x => (fun y => f (g y)) (iter g n x)) = N.norm f
    calc
      _ = N.norm (fun y => f (g y)) := ih (fun y => f (g y))
      _ = N.norm f := hg f

theorem iter_defect {A : Type} (N : FunctionNorm A) (g : A → A)
    (hg : ∀ f, N.norm (fun x => f (g x)) = N.norm f)
    (p : A → Rat) (n : Nat) :
    N.norm (diff g p n) ≤ (n : Rat) * N.norm (diff g p 1) := by
  induction n with
  | zero =>
    have he : diff g p 0 = (fun _ => 0) := by funext x; simp [diff,iter]; grind
    rw [he,N.zero]
    grind
  | succ n ih =>
    have he : diff g p (n+1) =
        (fun x => diff g p 1 (iter g n x) + diff g p n x) := by
      funext x
      simp only [diff,iter]
      grind
    rw [he]
    have ht := N.triangle (fun x => diff g p 1 (iter g n x)) (diff g p n)
    rw [iter_isometry N g hg] at ht
    have h := Rat.le_trans ht (show N.norm (diff g p 1) + N.norm (diff g p n) ≤
      N.norm (diff g p 1) + (n : Rat) * N.norm (diff g p 1) by grind)
    grind

def diffSum {A : Type} (g : A → A) (p : A → Rat) : Nat → A → Rat
  | 0, _ => 0
  | n+1, x => diffSum g p n x + diff g p n x

-- Twice the unnormalized q-term average error is bounded by q(q-1)E.
theorem average_defect {A : Type} (N : FunctionNorm A) (g : A → A)
    (hg : ∀ f, N.norm (fun x => f (g x)) = N.norm f)
    (p : A → Rat) (n : Nat) :
    2 * N.norm (diffSum g p n) ≤
      (n : Rat) * ((n : Rat)-1) * N.norm (diff g p 1) := by
  induction n with
  | zero =>
    change 2 * N.norm (fun _ => 0) ≤ _
    rw [N.zero]
    grind
  | succ n ih =>
    have ht := N.triangle (diffSum g p n) (diff g p n)
    have hs := iter_defect N g hg p n
    have he : diffSum g p (n+1) = (fun x => diffSum g p n x + diff g p n x) := rfl
    rw [he]
    have h2 := Rat.mul_le_mul_of_nonneg_left ht (by decide : (0:Rat) ≤ 2)
    have h3 := Rat.mul_le_mul_of_nonneg_left hs (by decide : (0:Rat) ≤ 2)
    have h4 : 2 * (N.norm (diffSum g p n) + N.norm (diff g p n)) ≤
        (n : Rat) * ((n : Rat)-1) * N.norm (diff g p 1) +
        2 * (n : Rat) * N.norm (diff g p 1) := by grind
    have h5 := Rat.le_trans h2 h4
    grind

-- Scalar adjacent-denominator comparison after clearing reciprocal factors.
theorem adjacent_small {q e : Rat} (h : e*q*q ≤ 1) :
    2*e*q*q + 3 ≤ 5 := by grind

theorem adjacent_large {q e : Rat} (h : 1 ≤ e*q*q) :
    2*e*q*q + 3 ≤ 5*e*q*q := by grind

-- The lower-bound interpolation is monotone in the available mixture weight.
theorem mix_bound {q qn e d t : Rat} (he : 0 ≤ e) (hd : 0 < d) (happ : d*q*qn ≤ 1)
    (ht : t*d = e) : e*q*qn ≤ t := by
  have h0 : 0 ≤ t := by
    by_cases h : 0 ≤ t
    · exact h
    · have hn := Rat.not_le.mp h
      have hneg := Rat.mul_lt_mul_of_pos_right hn hd
      rw [Rat.zero_mul, ht] at hneg
      grind
  have hm := Rat.mul_le_mul_of_nonneg_right happ h0
  grind

#print axioms reflection_defect
#print axioms iter_isometry
#print axioms iter_defect
#print axioms average_defect
#print axioms adjacent_small
#print axioms adjacent_large
#print axioms mix_bound
end RotationStability55
