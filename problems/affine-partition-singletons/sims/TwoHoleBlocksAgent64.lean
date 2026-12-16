import Std

namespace TwoHoleBlocksAgent64

theorem lower_sum (xs : List Nat) (r : Nat) (h : ∀ a ∈ xs, r ≤ a) : xs.length * r ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [List.length_cons, Nat.add_mul, List.sum_cons]
    omega

theorem entry_plus_floor (xs : List Nat) (r a : Nat) (h : ∀ b ∈ xs, r ≤ b)
    (ha : a ∈ xs) : a + (xs.length-1)*r ≤ xs.sum := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.mem_cons] at ha
    simp only [List.length_cons, Nat.add_sub_cancel, List.sum_cons]
    rcases ha with e | e
    · have htail := lower_sum xs r (fun b hb => h b (by simp [hb]))
      omega
    · have hx := h x (by simp)
      have ht := ih (fun b hb => h b (by simp [hb])) e
      have hn : 0 < xs.length := List.length_pos_iff.mpr (by intro eq; simp [eq] at e)
      have he : xs.length = (xs.length-1)+1 := by omega
      have hmul : xs.length*r = (xs.length-1)*r+r := calc
        xs.length*r = ((xs.length-1)+1)*r := congrArg (fun x => x*r) he
        _ = _ := by rw [Nat.add_mul, Nat.one_mul]
      omega

/-- With total 2q, congruent counts over q parallel slices are constrained to
exactly the six possible individual values listed. -/
theorem two_block_fibers (q : Nat) (hq : 3 ≤ q) (xs : List Nat)
    (hl : xs.length = q) (hs : xs.sum = 2*q)
    (hm : ∀ a ∈ xs, ∀ b ∈ xs, a % q = b % q)
    (a : Nat) (ha : a ∈ xs) :
    a = 0 ∨ a = 1 ∨ a = 2 ∨ a = q ∨ a = q+1 ∨ a = 2*q := by
  let r := a % q
  have hf : ∀ b ∈ xs, r ≤ b := by
    intro b hb
    have hb' := Nat.mod_le b q
    have he := hm b hb a ha
    unfold r
    omega
  have hsum := lower_sum xs r hf
  rw [hl, hs] at hsum
  have hr : r ≤ 2 := by
    rw [Nat.mul_comm 2 q] at hsum
    exact Nat.le_of_mul_le_mul_left hsum (by omega)
  have hbound := entry_plus_floor xs r a hf ha
  rw [hl, hs] at hbound
  have hrange : r < q := Nat.mod_lt a (by omega)
  have he := Nat.mod_add_div a q
  change r + q*(a/q) = a at he
  have hqa : a/q ≤ 2 := by
    have hh : q*(a/q) ≤ q*2 := by rw [Nat.mul_comm q 2]; omega
    exact Nat.le_of_mul_le_mul_left hh (by omega)
  have hrCases : r=0 ∨ r=1 ∨ r=2 := by omega
  have small : ∀ x : Nat, x ≤ 2 → x=0 ∨ x=1 ∨ x=2 := by intro x hx; omega
  have hqCases := small (a/q) hqa
  rcases hrCases with h0 | h0 | h0 <;> rcases hqCases with d0 | d0 | d0 <;>
    simp only [h0, d0, Nat.mul_zero, Nat.mul_succ, Nat.zero_add, Nat.add_zero] at he hbound <;> omega

/-- Around a secant with exactly two holes the pencil equation forces exactly
 two (q+1)-point planes, and none of size q, when q ≥ 5. -/
theorem secant_pencil (q a b : Nat) (hq : 5 ≤ q)
    (h : a*(q-2) + b*(q-1) = 2*q-2) : a=0 ∧ b=2 := by
  let s := a+b
  have h1 : q-1 = (q-2)+1 := by omega
  rw [h1, Nat.mul_add, Nat.mul_one] at h
  have he : s*(q-2)+b=2*q-2 := by
    unfold s
    rw [Nat.add_mul]
    omega
  have hsle : s ≤ 2 := by
    by_cases hn : s ≤ 2
    · exact hn
    have ht : 3 ≤ s := by omega
    have hm := Nat.mul_le_mul_right (q-2) ht
    omega
  have hsge : 2 ≤ s := by
    by_cases hn : 2 ≤ s
    · exact hn
    have ht : s ≤ 1 := by omega
    have hm := Nat.mul_le_mul_right (q-2) ht
    have hb : b ≤ s := by unfold s; omega
    omega
  have hs : s=2 := by omega
  rw [hs] at he
  have hb : b=2 := by omega
  unfold s at hs
  omega

/-- The projective-pencil lower bound rules out secants of sizes 3,...,q-2. -/
theorem rich_secant (q r : Nat) (hq : 5 ≤ q) (hr : r < q)
    (h : q*(q+1) ≤ 2*q+q*r) : r=q-1 := by
  have h' : q*(r+2) = 2*q+q*r := by rw [Nat.mul_add, Nat.mul_comm q 2, Nat.add_comm]
  rw [← h'] at h
  have hh := Nat.le_of_mul_le_mul_left h (by omega : 0 < q)
  omega

#print axioms two_block_fibers
#print axioms secant_pencil
#print axioms rich_secant
end TwoHoleBlocksAgent64
