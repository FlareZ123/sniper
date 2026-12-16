import Std

namespace Agent43

inductive Take (w : Nat) : List Nat → List Nat → Prop where
  | here {a : Nat} {xs : List Nat} (h : w ≤ a) : Take w (a :: xs) ((a-w) :: xs)
  | there {a : Nat} {xs ys : List Nat} (h : Take w xs ys) : Take w (a :: xs) (a :: ys)

theorem take_length {w : Nat} {xs ys : List Nat} (h : Take w xs ys) : ys.length = xs.length := by
  induction h with
  | here h => simp
  | there h ih => simp [ih]

theorem take_sum {w : Nat} {xs ys : List Nat} (h : Take w xs ys) : ys.sum + w = xs.sum := by
  induction h with
  | here h => simp only [List.sum_cons]; omega
  | there h ih => simp only [List.sum_cons]; omega

theorem sum_le_of_small (xs : List Nat) (w : Nat)
    (h : ∀ a ∈ xs, a < w) : xs.sum ≤ xs.length * (w-1) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hxs : ∀ b ∈ xs, b < w := by
      intro b hb
      exact h b (by simp [hb])
    have hi := ih hxs
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem exists_take_of_large_sum (xs : List Nat) (w : Nat)
    (h : xs.length * (w-1) < xs.sum) : ∃ ys, Take w xs ys := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    by_cases ha : w ≤ a
    · exact ⟨(a-w)::xs, Take.here ha⟩
    · have htail : xs.length * (w-1) < xs.sum := by
        simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul] at h
        omega
      obtain ⟨ys,hy⟩ := ih htail
      exact ⟨a::ys, Take.there hy⟩

-- Ordered packing, with the final item of size one.
inductive Packs : List Nat → List Nat → Prop where
  | nil {xs : List Nat} : Packs [] xs
  | cons {w : Nat} {ws xs ys : List Nat} : Take w xs ys → Packs ws ys → Packs (w::ws) xs

def powers (q : Nat) : Nat → List Nat
  | 0 => [1]
  | d+1 => q^(d+1) :: powers q d

-- n(q^d-1) minus the largest item still exceeds the next threshold.
theorem threshold_step (n q b : Nat) (hn : 2 ≤ n) (hq : 2 ≤ q) (hb : 1 ≤ b) :
    n * (b-1) + q*b ≤ n * (q*b-1) := by
  have hqn : q ≤ n*(q-1) := by
    have h1 : 2*(q-1) ≤ n*(q-1) := Nat.mul_le_mul_right _ hn
    omega
  have h2 : q*b ≤ (n*(q-1))*b := Nat.mul_le_mul_right _ hqn
  have h3 : n*(b-1) + n = n*b := by
    rw [← Nat.mul_succ]
    congr 1
    omega
  have h4 : n*(q*b-1) + n = n*(q*b) := by
    rw [← Nat.mul_succ]
    congr 1
    have hp : 0 < q*b := Nat.mul_pos (by omega) (by omega)
    omega
  have h5 : n*(q*b) = n*b+(n*(q-1))*b := by
    have he : q = 1+(q-1) := by omega
    calc
      n*(q*b) = n*((1+(q-1))*b) := by rw [← he]
      _ = n*b+(n*(q-1))*b := by simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

theorem pack_powers (q d : Nat) (xs : List Nat)
    (hq : 2 ≤ q) (hn : 2 ≤ xs.length)
    (h : xs.length * (q^d-1) < xs.sum) : Packs (powers q d) xs := by
  induction d generalizing xs with
  | zero =>
    have hh : xs.length * (1-1) < xs.sum := by simpa using h
    obtain ⟨ys,hy⟩ := exists_take_of_large_sum xs 1 hh
    exact Packs.cons hy Packs.nil
  | succ d ih =>
    obtain ⟨ys,hy⟩ := exists_take_of_large_sum xs (q^(d+1)) h
    have hl := take_length hy
    have hs := take_sum hy
    have hpos : 1 ≤ q^d := Nat.one_le_pow _ _ (by omega)
    have ht := threshold_step xs.length q (q^d) hn hq hpos
    rw [Nat.pow_succ, Nat.mul_comm (q^d) q] at h hs
    have hyh : ys.length * (q^d-1) < ys.sum := by
      rw [hl]
      omega
    exact Packs.cons hy (ih ys (by omega) hyh)

theorem packs_sum_le {ws xs : List Nat} (h : Packs ws xs) : ws.sum ≤ xs.sum := by
  induction h with
  | nil => simp
  | cons ht hp ih =>
    have hs := take_sum ht
    simp only [List.sum_cons]
    omega

theorem take_requires_large {w : Nat} {xs ys : List Nat} (h : Take w xs ys) :
    ∃ a ∈ xs, w ≤ a := by
  induction h with
  | here ha => exact ⟨_, by simp, ha⟩
  | there ht ih =>
    obtain ⟨a,ha,hle⟩ := ih
    exact ⟨a, by simp [ha], hle⟩

theorem no_largest_item (q d : Nat) (xs : List Nat)
    (h : ∀ a ∈ xs, a < q^(d+1)) : ¬ Packs (powers q (d+1)) xs := by
  intro hp
  cases hp with
  | cons ht hr =>
    obtain ⟨a,ha,hle⟩ := take_requires_large ht
    exact Nat.not_le_of_lt (h a ha) hle

#print axioms pack_powers
#print axioms packs_sum_le
#print axioms no_largest_item
#print axioms threshold_step

end Agent43
