import Std

namespace SlenderResidual107

def prefSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => prefSum f n + f n

def leafSum (l : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => leafSum l n + l (n+1)

theorem tree_balance (f l : Nat → Nat)
    (h : ∀ k, l (k+1) + f (k+1) = 2 * f k) (m : Nat) :
    leafSum l m + f m = f 0 + prefSum f m := by
  induction m with
  | zero => simp [leafSum, prefSum]
  | succ m ih =>
    have hm := h m
    simp only [leafSum, prefSum]
    omega

theorem tree_lower (f l : Nat → Nat) (m total unused : Nat)
    (h : ∀ k, l (k+1) + f (k+1) = 2 * f k)
    (hc : total + unused ≥ leafSum l m + f m) :
    total + unused ≥ f 0 + prefSum f m := by
  rw [← tree_balance f l h m]
  exact hc

def pc (n : Nat) : Nat :=
  if h : n = 0 then 0 else pc (n / 2) + n % 2
termination_by n
decreasing_by omega

@[simp] theorem pc_zero : pc 0 = 0 := by rw [pc]; simp

theorem pc_even (n : Nat) : pc (2*n) = pc n := by
  by_cases hn : n=0
  · simp [hn]
  · rw [pc]
    have h : 2*n ≠ 0 := by omega
    have hd : (2*n)/2 = n := by omega
    have hm : (2*n)%2 = 0 := by omega
    simp only [dite_eq_right h, hd, hm, Nat.add_zero]

theorem pc_odd (n : Nat) : pc (2*n+1) = pc n + 1 := by
  rw [pc]
  have h : 2*n+1 ≠ 0 := by omega
  have hd : (2*n+1)/2 = n := by omega
  have hm : (2*n+1)%2 = 1 := by omega
  simp only [dite_eq_right h, hd, hm]

theorem pc_inc (n : Nat) : pc (n+1) ≤ pc n + 1 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hz : n = 0
    · subst n
      have hp := pc_odd 0
      simp only [Nat.mul_zero, Nat.zero_add, pc_zero] at hp
      simp [hp]
    · let m := n / 2
      have hm : m < n := by dsimp [m]; omega
      have hn : n = 2*m ∨ n = 2*m+1 := by dsimp [m]; omega
      rcases hn with he | ho
      · rw [he, pc_even, pc_odd]
        exact Nat.le_refl _
      · rw [ho, pc_odd]
        have hEq : 2*m+1+1 = 2*(m+1) := by omega
        rw [hEq, pc_even]
        have hi := ih m hm
        omega

theorem pc_add_power (a n : Nat) : pc (n + 2^a) ≤ pc n + 1 := by
  induction a generalizing n with
  | zero => simpa using pc_inc n
  | succ a ih =>
    let m := n / 2
    have hn : n = 2*m ∨ n = 2*m+1 := by dsimp [m]; omega
    have hp : 2^(a+1) = 2*2^a := by rw [Nat.pow_succ]; omega
    rcases hn with he | ho
    · have hEq : 2*m + 2^(a+1) = 2*(m+2^a) := by rw [hp]; omega
      rw [he, hEq, pc_even, pc_even]
      exact ih m
    · have hEq : 2*m+1 + 2^(a+1) = 2*(m+2^a)+1 := by rw [hp]; omega
      rw [ho, hEq, pc_odd, pc_odd]
      have hi := ih m
      omega

theorem pc_sum_powers (xs : List Nat) :
    pc ((xs.map (fun a => 2^a)).sum) ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have h := pc_add_power a ((xs.map (fun a => 2^a)).sum)
    rw [Nat.add_comm] at h
    omega

theorem pc_positive (n : Nat) (hn : 0 < n) : 0 < pc n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [pc]
    have hz : n ≠ 0 := by omega
    simp only [dite_eq_right hz]
    by_cases h : n/2 = 0
    · have h1 : n = 1 := by omega
      rw [h, h1]
      simp
    · have hlt : n/2 < n := by omega
      have hp := ih (n/2) hlt (by omega)
      omega

-- Fractional numerator 1..6 over 7 has a nonzero 3-bit block.
theorem seventh_block (r : Nat) (h1 : 1 ≤ r) (h2 : r ≤ 6) :
    (8*r)/7 = r ∧ (8*r)%7 = r ∧ pc ((8*r)/7) ≥ 1 := by
  have hd : (8*r)/7 = r := by omega
  have hm : (8*r)%7 = r := by omega
  refine ⟨hd, hm, ?_⟩
  rw [hd]
  exact pc_positive r h1

theorem seventh_repeat (r n : Nat) (h1 : 1 ≤ r) (h2 : r ≤ 6) :
    (8^n*r)%7 = r := by
  induction n with
  | zero => simp; omega
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_right_comm, Nat.mul_mod, ih]
    simp
    omega

#print axioms tree_balance
#print axioms tree_lower
#print axioms pc_sum_powers
#print axioms seventh_block
#print axioms seventh_repeat

end SlenderResidual107
