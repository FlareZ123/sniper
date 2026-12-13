import Std

namespace LengthCap117

def paths : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | a+1, b+1 => paths a (b+1) + paths (a+1) b
termination_by a b => a+b

theorem paths_right_zero (a : Nat) : paths a 0 = 1 := by
  cases a <;> simp [paths]

def maxTo (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | k+1 => max (maxTo f k) (f (k+1))

theorem le_maxTo (f : Nat → Nat) (j k : Nat) (h : j ≤ k) : f j ≤ maxTo f k := by
  induction k with
  | zero =>
    have he : j = 0 := by omega
    subst j
    exact Nat.le_refl _
  | succ k ih =>
    rw [maxTo]
    by_cases hj : j = k+1
    · subst j; exact Nat.le_max_right _ _
    · exact Nat.le_trans (ih (by omega)) (Nat.le_max_left _ _)

theorem maxTo_le (f : Nat → Nat) (k c : Nat) (h : ∀ j ≤ k, f j ≤ c) : maxTo f k ≤ c := by
  induction k with
  | zero => exact h 0 (by omega)
  | succ k ih =>
    rw [maxTo]
    exact Nat.max_le.mpr ⟨ih (fun j hj => h j (by omega)), h (k+1) (by omega)⟩

def candidate (x y t j : Nat) : Nat :=
  if j ≤ x ∧ j ≤ t ∧ t-j ≤ y then paths j (t-j) else 0

def envelope (x y t : Nat) : Nat := maxTo (candidate x y t) t

theorem envelope_zero (x y : Nat) : envelope x y 0 = 1 := by
  simp [envelope, maxTo, candidate, paths]

theorem envelope_one (x y : Nat) : envelope (x+1) (y+1) 1 = 1 := by
  simp [envelope, maxTo, candidate, paths]

theorem envelope_split (x y t : Nat) :
    envelope (x+1) (y+1) (t+1) ≤ envelope x (y+1) t + envelope (x+1) y t := by
  apply maxTo_le
  intro j hj
  unfold candidate
  split
  next h =>
    by_cases h0 : j = 0
    · subst j
      have hy : t ≤ y := by omega
      have hh : candidate (x+1) y t 0 = 1 := by simp [candidate, hy, paths]
      have hr := le_maxTo (candidate (x+1) y t) 0 t (by omega)
      rw [hh] at hr
      simp only [paths]
      unfold envelope
      omega
    · by_cases ht : j = t+1
      · subst j
        have hx : t ≤ x := by omega
        have hh : candidate x (y+1) t t = 1 := by simp [candidate, hx, paths_right_zero]
        have hl := le_maxTo (candidate x (y+1) t) t t (by omega)
        rw [hh] at hl
        simp only [Nat.sub_self, paths_right_zero]
        unfold envelope
        omega
      · have hj1 : j-1 ≤ x := by omega
        have hj2 : j-1 ≤ t := by omega
        have hj3 : t-(j-1) ≤ y+1 := by omega
        have hj4 : j ≤ x+1 := by omega
        have hj5 : j ≤ t := by omega
        have hj6 : t-j ≤ y := by omega
        have hl := le_maxTo (candidate x (y+1) t) (j-1) t hj2
        have hr := le_maxTo (candidate (x+1) y t) j t hj5
        have hL : j-1 ≤ x ∧ j-1 ≤ t ∧ t-(j-1) ≤ y+1 := ⟨hj1,hj2,hj3⟩
        have hR : j ≤ x+1 ∧ j ≤ t ∧ t-j ≤ y := ⟨hj4,hj5,hj6⟩
        simp only [candidate, hL, hR] at hl hr
        have e1 : j = (j-1)+1 := by omega
        have e2 : t+1-j = (t-j)+1 := by omega
        have e3 : t-(j-1) = (t-j)+1 := by omega
        rw [e3] at hl
        have eq : paths j (t+1-j) = paths (j-1) ((t-j)+1) + paths j (t-j) := by
          rw [e2]
          -- Rewriting just the first argument with its successor form.
          calc
            paths j (t-j+1) = paths (j-1+1) (t-j+1) := congrArg (fun a => paths a (t-j+1)) e1
            _ = paths (j-1) (t-j+1) + paths (j-1+1) (t-j) := by rw [paths]
            _ = _ := by rw [← e1]
        rw [eq]
        unfold envelope
        exact Nat.add_le_add hl hr
  next h => exact Nat.zero_le _

def sumTo (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | n+1 => sumTo f n + f (n+1)

def total (x y : Nat) : Nat := sumTo (envelope x y) (x+y)

theorem sum_split (x y n : Nat) :
    sumTo (envelope (x+1) (y+1)) (n+1) ≤
      sumTo (envelope x (y+1)) n + sumTo (envelope (x+1) y) n := by
  induction n with
  | zero => simp [sumTo, envelope_zero, envelope_one]
  | succ n ih =>
    have h := envelope_split x y (n+1)
    simp only [sumTo] at ih ⊢
    omega

theorem total_split (x y : Nat) : total (x+1) (y+1) ≤ total x (y+1) + total (x+1) y := by
  unfold total
  have h := sum_split x y (x+y+1)
  simpa only [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h

theorem capacity (r s m : Nat)
    (L : ∀ y, m * total 0 y ≤ paths r (s+y))
    (R : ∀ x, m * total x 0 ≤ paths (r+x) s) :
    ∀ x y, m * total x y ≤ paths (r+x) (s+y)
  | 0,y => by simpa using L y
  | x+1,0 => by simpa using R (x+1)
  | x+1,y+1 => by
    have hl := capacity r s m L R x (y+1)
    have hr := capacity r s m L R (x+1) y
    have h := Nat.mul_le_mul_left m (total_split x y)
    rw [Nat.mul_add] at h
    have he : paths (r+(x+1)) (s+(y+1)) = paths (r+x) (s+(y+1)) + paths (r+(x+1)) (s+y) := by
      simp only [← Nat.add_assoc, paths]
    omega
termination_by x y => x+y

#print axioms envelope_split
#print axioms total_split
#print axioms capacity
end LengthCap117
