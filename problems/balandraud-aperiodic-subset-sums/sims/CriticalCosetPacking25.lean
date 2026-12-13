import Std

namespace CriticalCosetPacking25

def rows : List (Nat × Nat) → Nat
  | [] => 0
  | (r, _) :: xs => r + rows xs

def cols : List (Nat × Nat) → Nat
  | [] => 0
  | (_, s) :: xs => s + cols xs

def products : List (Nat × Nat) → Nat
  | [] => 0
  | (r, s) :: xs => r*s + products xs

def full (a : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (_, s) :: xs => (if s = a then 1 else 0) + full a xs

def gap (a : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (r, s) :: xs => r*(a-s) + gap a xs

theorem full_cols (a : Nat) (xs : List (Nat × Nat)) :
    a * full a xs ≤ cols xs := by
  induction xs with
  | nil => simp [full, cols]
  | cons p xs ih =>
    rcases p with ⟨r,s⟩
    by_cases h : s = a
    · simp [full, cols, h, Nat.mul_add]; omega
    · simp [full, cols, h]; omega

theorem gap_identity (a : Nat) (xs : List (Nat × Nat))
    (hc : ∀ p ∈ xs, p.2 ≤ a) :
    products xs + gap a xs = a * rows xs := by
  induction xs with
  | nil => simp [products, gap, rows]
  | cons p xs ih =>
    rcases p with ⟨r,s⟩
    have hs : s ≤ a := hc (r,s) (by simp)
    have ht : ∀ p ∈ xs, p.2 ≤ a := fun p hp => hc p (by simp [hp])
    have hsplit : s + (a-s) = a := by omega
    have heq : r*s + r*(a-s) = a*r := by
      rw [← Nat.mul_add, hsplit, Nat.mul_comm]
    simp only [products, gap, rows, Nat.mul_add]
    have hi := ih ht
    omega

theorem rows_full_gap (a b : Nat) (xs : List (Nat × Nat))
    (hc : ∀ p ∈ xs, p.1 ≤ b ∧ p.2 ≤ a) :
    rows xs ≤ b * full a xs + gap a xs := by
  induction xs with
  | nil => simp [rows, full, gap]
  | cons p xs ih =>
    rcases p with ⟨r,s⟩
    have hp := hc (r,s) (by simp)
    have ht : ∀ p ∈ xs, p.1 ≤ b ∧ p.2 ≤ a := fun p hp => hc p (by simp [hp])
    have hi := ih ht
    by_cases h : s = a
    · simp [rows, full, gap, h, Nat.mul_add]
      omega
    · have hpos : 1 ≤ a-s := by omega
      have hm := Nat.mul_le_mul_left r hpos
      simp only [Nat.mul_one] at hm
      simp [rows, full, gap, h]
      omega

theorem grid_overlap (a b n : Nat) (xs : List (Nat × Nat))
    (ha : 0 < a) (hc : ∀ p ∈ xs, p.1 ≤ b ∧ p.2 ≤ a)
    (hr : rows xs + 1 = n*b) (hs : cols xs + 1 = n*a) :
    products xs + a + b ≤ a*(n*b) + 1 := by
  have hfc := full_cols a xs
  have hfull : full a xs + 1 ≤ n := by
    by_cases h : full a xs + 1 ≤ n
    · exact h
    · have hn : n ≤ full a xs := by omega
      have hm := Nat.mul_le_mul_left a hn
      rw [Nat.mul_comm a n] at hm
      omega
  have hmul := Nat.mul_le_mul_left b hfull
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm b n] at hmul
  have hg := rows_full_gap a b xs hc
  have hgap : b ≤ gap a xs + 1 := by omega
  have hi := gap_identity a xs (fun p hp => (hc p hp).2)
  have heq : a * rows xs + a = a*(n*b) := by
    calc
      a * rows xs + a = a * (rows xs + 1) := by simp [Nat.mul_add]
      _ = a*(n*b) := by rw [hr]
  omega

#print axioms full_cols
#print axioms gap_identity
#print axioms rows_full_gap
#print axioms grid_overlap

end CriticalCosetPacking25
