import Std
namespace GeodesicPrefix91
set_option warningAsError true

-- F counts the empty prefix as well as all choices on nonempty prefixes.
def F : List Nat → Nat
  | [] => 1
  | x :: xs => 1 + x * F xs

-- Nine times (twice the optimal F plus one); exact except tiny budgets.
def cap : Nat → Nat
  | 0 => 33
  | 1 => 47
  | 2 => 69
  | n+3 => 3 * cap n

theorem cap3 (t : Nat) : cap (t+3) = 3*cap t := rfl

theorem cap_min (t : Nat) : 33 ≤ cap t := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap_min t
    rw [cap3]
    omega

theorem cap1_lo (t : Nat) : cap t + 14 ≤ cap (t+1) := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap1_lo t
    rw [show t+3+1=(t+1)+3 by omega, cap3, cap3]
    omega

theorem cap2_lo (t : Nat) : 2*cap t+3 ≤ cap (t+2) := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap2_lo t
    rw [show t+3+2=(t+2)+3 by omega, cap3, cap3]
    omega

theorem cap1 (t : Nat) (h : 3 ≤ t) : cap t+18 ≤ cap (t+1) := by
  let u := t-3
  have e : t=u+3 := by omega
  rw [e, show u+3+1=(u+1)+3 by omega, cap3, cap3]
  have b := cap1_lo u
  omega

theorem cap2 (t : Nat) (h : 3 ≤ t) : 2*cap t+9 ≤ cap (t+2) := by
  let u := t-3
  have e : t=u+3 := by omega
  rw [e, show u+3+2=(u+2)+3 by omega, cap3, cap3]
  have b := cap2_lo u
  omega

theorem cap4 (t : Nat) : 4*cap t ≤ cap (t+4) := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap4 t
    rw [show t+3+4=(t+4)+3 by omega, cap3, cap3]
    omega

theorem cap5 (t : Nat) : 5*cap t ≤ cap (t+5) := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap5 t
    rw [show t+3+5=(t+5)+3 by omega, cap3, cap3]
    omega

theorem cap_big (t a : Nat) (h : 3 ≤ a) : a*cap t ≤ cap (t+a) := by
  match a with
  | 0 => omega
  | 1 => omega
  | 2 => omega
  | 3 => rw [cap3]; exact Nat.le_refl _
  | 4 => exact cap4 t
  | 5 => exact cap5 t
  | a+6 =>
    have h' := cap_big t (a+3) (by omega)
    have hmul := Nat.mul_le_mul_right (cap t) (show a+6 ≤ 3*(a+3) by omega)
    have hmul' := Nat.mul_le_mul_left 3 h'
    rw [show t+(a+6)=(t+(a+3))+3 by omega, cap3]
    exact Nat.le_trans hmul (by simpa [Nat.mul_assoc] using hmul')

theorem smallF (xs : List Nat) (h : xs.sum ≤ 2) : F xs ≤ xs.sum+1 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [List.sum_cons] at h ⊢
    have ht : xs.sum ≤ 2 := by omega
    have hb := ih ht
    have hx : x=0 ∨ x=1 ∨ x=2 := by omega
    rcases hx with rfl | rfl | rfl <;> simp [F] <;> omega

theorem prefix_budget (xs : List Nat) : 9*(2*F xs+1) ≤ cap xs.sum := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [F, List.sum_cons]
    by_cases h0 : x=0
    · subst x
      simp
      have := cap_min xs.sum
      omega
    by_cases h1 : x=1
    · subst x
      rw [Nat.add_comm 1 xs.sum]
      by_cases h : 3 ≤ xs.sum
      · have hb := cap1 xs.sum h
        simp
        omega
      · have hb := smallF xs (by omega)
        have ht : xs.sum=0 ∨ xs.sum=1 ∨ xs.sum=2 := by omega
        rcases ht with e | e | e <;> rw [e] at hb ⊢ <;> simp [cap] <;> omega
    by_cases h2 : x=2
    · subst x
      rw [Nat.add_comm 2 xs.sum]
      by_cases h : 3 ≤ xs.sum
      · have hb := cap2 xs.sum h
        omega
      · have hb := smallF xs (by omega)
        have ht : xs.sum=0 ∨ xs.sum=1 ∨ xs.sum=2 := by omega
        rcases ht with e | e | e <;> rw [e] at hb ⊢ <;> simp [cap] <;> omega
    have hx : 3 ≤ x := by omega
    have hb := cap_big xs.sum x hx
    rw [Nat.add_comm x xs.sum]
    have hm := Nat.mul_le_mul_left x ih
    have haux : 9*(2*(1+x*F xs)+1) ≤ x*(9*(2*F xs+1)) := by
      simp only [Nat.mul_add]
      rw [show x*(9*(2*F xs)) = 9*(2*(x*F xs)) by ac_rfl]
      omega
    exact Nat.le_trans haux (Nat.le_trans hm hb)

theorem Fpad (xs : List Nat) (k : Nat) :
    9*(2*F (List.replicate k 3 ++ xs)+1) = 3^k*(9*(2*F xs+1)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ, List.cons_append, F, Nat.pow_succ]
    rw [show 3^k*3*(9*(2*F xs+1)) = 3*(3^k*(9*(2*F xs+1))) by ac_rfl, ← ih]
    omega

theorem cap_pad (m k : Nat) : cap (m+3*k) = 3^k * cap m := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show m+3*(k+1)=(m+3*k)+3 by omega, cap3, ih, Nat.pow_succ]
    ac_rfl

theorem attain0 (k : Nat) :
    9*(2*F (List.replicate k 3 ++ [2,1])+1) = cap (3+3*k) := by
  rw [Fpad, cap_pad]
  congr 1

theorem attain1 (k : Nat) :
    9*(2*F (List.replicate k 3 ++ [2,2,2,1])+1) = cap (7+3*k) := by
  rw [Fpad, cap_pad]
  congr 1

theorem attain2 (k : Nat) :
    9*(2*F (List.replicate k 3 ++ [2,2,1])+1) = cap (5+3*k) := by
  rw [Fpad, cap_pad]
  congr 1

theorem budget_pad (xs : List Nat) (k : Nat) :
    (List.replicate k 3 ++ xs).sum = xs.sum + 3*k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ, List.cons_append, List.sum_cons, ih]
    omega

theorem optimum0 (k : Nat) :
    ∃ a : List Nat, a.sum = 3+3*k ∧
      ∀ b : List Nat, b.sum = a.sum → F b ≤ F a := by
  let a := List.replicate k 3 ++ [2,1]
  have hs : a.sum = 3+3*k := by simp [a]; omega
  refine ⟨a, hs, ?_⟩
  intro b hb
  have h := prefix_budget b
  rw [hb, hs, ← attain0 k] at h
  change 9*(2*F b+1) ≤ 9*(2*F a+1) at h
  omega

theorem optimum1 (k : Nat) :
    ∃ a : List Nat, a.sum = 7+3*k ∧
      ∀ b : List Nat, b.sum = a.sum → F b ≤ F a := by
  let a := List.replicate k 3 ++ [2,2,2,1]
  have hs : a.sum = 7+3*k := by simp [a]; omega
  refine ⟨a, hs, ?_⟩
  intro b hb
  have h := prefix_budget b
  rw [hb, hs, ← attain1 k] at h
  change 9*(2*F b+1) ≤ 9*(2*F a+1) at h
  omega

theorem optimum2 (k : Nat) :
    ∃ a : List Nat, a.sum = 5+3*k ∧
      ∀ b : List Nat, b.sum = a.sum → F b ≤ F a := by
  let a := List.replicate k 3 ++ [2,2,1]
  have hs : a.sum = 5+3*k := by simp [a]; omega
  refine ⟨a, hs, ?_⟩
  intro b hb
  have h := prefix_budget b
  rw [hb, hs, ← attain2 k] at h
  change 9*(2*F b+1) ≤ 9*(2*F a+1) at h
  omega

#print axioms optimum0
#print axioms optimum1
#print axioms optimum2
#print axioms prefix_budget
#print axioms attain0
#print axioms attain1
#print axioms attain2
end GeodesicPrefix91
