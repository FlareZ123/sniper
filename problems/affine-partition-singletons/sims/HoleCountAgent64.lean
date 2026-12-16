import Std

namespace HoleCountAgent64

/-- The sum of a list of nonnegative fiber sizes bounds every entry. -/
theorem entry_le_sum (xs : List Nat) (a : Nat) (ha : a ∈ xs) : a ≤ xs.sum := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.mem_cons] at ha
    simp only [List.sum_cons]
    rcases ha with h | h
    · omega
    · have h' := ih h
      omega

/-- A positive fiber other than one of size q would make the sum exceed q. -/
theorem entry_rest_zero (xs : List Nat) (a : Nat) (ha : a ∈ xs)
    (hs : xs.sum = a) : ∀ b ∈ xs, b = 0 ∨ b = a := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.mem_cons] at ha
    simp only [List.sum_cons] at hs
    intro b hb
    simp only [List.mem_cons] at hb
    rcases ha with h | h
    · rcases hb with rfl | hb
      · exact Or.inr h.symm
      · have hb' := entry_le_sum xs b hb
        omega
    · have ha' := entry_le_sum xs a h
      have hx : x = 0 := by omega
      have hs' : xs.sum = a := by omega
      rcases hb with rfl | hb
      · exact Or.inl hx
      · exact ih h hs' b hb

/-- Sum of a list all of whose entries are the same. -/
theorem constant_sum (xs : List Nat) (r : Nat)
    (h : ∀ a ∈ xs, a = r) : xs.sum = xs.length * r := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x = r := h x (by simp)
    have ht : ∀ a ∈ xs, a = r := fun a ha => h a (by simp [ha])
    simp only [List.sum_cons, List.length_cons, hx, ih ht, Nat.add_mul]
    omega

/-- An arithmetic statement independent of any coordinate representation of a field.
For q fibers of total size q with equal residues modulo q, the sizes are either
all 1, or every size is 0 or q. -/
theorem one_block_fibers (q : Nat) (hq : 1 < q) (xs : List Nat)
    (hlen : xs.length = q) (hs : xs.sum = q)
    (hmod : ∀ a ∈ xs, ∀ b ∈ xs, a % q = b % q) :
    (∀ a ∈ xs, a = 1) ∨ (∀ a ∈ xs, a = 0 ∨ a = q) := by
  by_cases h : q ∈ xs
  · exact Or.inr (entry_rest_zero xs q h hs)
  · have hlt : ∀ a ∈ xs, a < q := by
      intro a ha
      have hle := entry_le_sum xs a ha
      have hne : a ≠ q := by intro e; exact h (e ▸ ha)
      omega
    cases xs with
    | nil => simp at hlen; omega
    | cons x xs =>
      have hx : x ∈ x :: xs := by simp
      have hconst : ∀ a ∈ x :: xs, a = x := by
        intro a ha
        have he := hmod a ha x hx
        simpa [Nat.mod_eq_of_lt (hlt a ha), Nat.mod_eq_of_lt (hlt x hx)] using he
      have hm := constant_sum (x :: xs) x hconst
      rw [hlen, hs] at hm
      have hx1 : x = 1 := by
        cases x with
        | zero => simp at hm; omega
        | succ y =>
          rw [Nat.mul_succ] at hm
          have hp : q * y = 0 := by omega
          have hz := Nat.mul_eq_zero.mp hp
          omega
      exact Or.inl (by intro a ha; rw [hconst a ha, hx1])

/-- If two fibers are nonempty, a fiber cannot contain two or more holes. -/
theorem repeated_fiber_all (q : Nat) (hq : 1 < q) (xs : List Nat)
    (hlen : xs.length = q) (hs : xs.sum = q)
    (hmod : ∀ a ∈ xs, ∀ b ∈ xs, a % q = b % q)
    (a : Nat) (ha : a ∈ xs) (ha2 : 2 ≤ a) : a = q := by
  rcases one_block_fibers q hq xs hlen hs hmod with h | h
  · have := h a ha
    omega
  · have := h a ha
    omega

/-- Equal residues for paired summands imply equal residues for totals. -/
theorem equal_residue_sum (q : Nat) (xs ys : List Nat)
    (h : xs.map (fun a => a % q) = ys.map (fun a => a % q)) :
    xs.sum % q = ys.sum % q := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp at h
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      simp only [List.map_cons, List.cons.injEq] at h
      simp only [List.sum_cons]
      have ht := ih ys h.2
      calc
        (x + xs.sum) % q = (x % q + xs.sum % q) % q := Nat.add_mod _ _ _
        _ = (y % q + ys.sum % q) % q := by rw [h.1, ht]
        _ = (y + ys.sum) % q := (Nat.add_mod _ _ _).symm

/-- If equal size parallel slices are partitioned into singleton and other
blocks, and the residues of the nonsingleton contributions agree, then the
singleton residues agree. -/
theorem singleton_residues (q a b c d : Nat) (hq : 0 < q)
    (hs : a + c = b + d) (hc : c % q = d % q) : a % q = b % q := by
  have h := congrArg (fun x : Nat => x % q) hs
  have h1 := Nat.mod_add_mod_eq (a := a) (b := c) (c := q)
  have h2 := Nat.mod_add_mod_eq (a := b) (b := d) (c := q)
  have ha := Nat.mod_lt a hq
  have hb := Nat.mod_lt b hq
  have hd := Nat.mod_lt d hq
  rw [hc] at h1
  split at h1 <;> split at h2 <;> omega

#print axioms one_block_fibers
#print axioms repeated_fiber_all
#print axioms equal_residue_sum
#print axioms singleton_residues
end HoleCountAgent64
