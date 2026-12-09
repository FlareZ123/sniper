import Std
open List
namespace TypedHoleTags4

/-- The product of the available letters at every depth of a type path. -/
def cap : List Nat → Nat
  | [] => 1
  | q :: qs => q * cap qs

def bases (p : List (Nat × Nat)) : List Nat := p.map Prod.fst

def valid : List (Nat × Nat) → Prop
  | [] => True
  | (q,d) :: ps => d < q ∧ valid ps

def idx : List (Nat × Nat) → Nat
  | [] => 0
  | (_,d) :: ps => d * cap (bases ps) + idx ps

theorem cap_append (r s : List Nat) : cap (r ++ s) = cap r * cap s := by
  induction r with
  | nil => simp [cap]
  | cons q qs ih => simp [cap, ih, Nat.mul_assoc]

theorem bases_append (r s : List (Nat × Nat)) : bases (r ++ s) = bases r ++ bases s := by
  simp [bases]

theorem idx_append (r s : List (Nat × Nat)) :
    idx (r ++ s) = idx r * cap (bases s) + idx s := by
  induction r with
  | nil => simp [idx]
  | cons a r ih =>
    rcases a with ⟨q,d⟩
    simp only [List.cons_append, idx, bases_append, cap_append, ih]
    rw [Nat.add_mul, Nat.mul_assoc, Nat.add_assoc]

theorem idx_lt_cap (p : List (Nat × Nat)) (hp : valid p) : idx p < cap (bases p) := by
  induction p with
  | nil => decide
  | cons a p ih =>
    rcases a with ⟨q,d⟩
    have hd : d < q := hp.1
    have ht := ih hp.2
    simp only [idx, bases, List.map_cons, cap]
    have h1 : d * cap (p.map Prod.fst) + idx p < (d+1)*cap (p.map Prod.fst) := by
      rw [Nat.add_mul]; simp only [Nat.one_mul]
      exact Nat.add_lt_add_left ht _
    exact Nat.lt_of_lt_of_le h1 (Nat.mul_le_mul_right _ (by omega))

theorem cap_pos (s : List Nat) (h : ∀ q ∈ s, 0 < q) : 0 < cap s := by
  induction s with
  | nil => decide
  | cons q s ih =>
    exact Nat.mul_pos (h q (by simp)) (ih (by intro a ha; exact h a (by simp [ha])))

def decode : List Nat → Nat → List (Nat × Nat)
  | [], _ => []
  | q :: qs, v => (q, v / cap qs) :: decode qs (v % cap qs)

theorem decode_bases (s : List Nat) (v : Nat) : bases (decode s v) = s := by
  induction s generalizing v with
  | nil => rfl
  | cons q s ih =>
    change q :: bases (decode s (v % cap s)) = q :: s
    rw [ih]

theorem decode_valid_idx (s : List Nat) (v : Nat)
    (hp : ∀ q ∈ s, 0 < q) (hv : v < cap s) :
    valid (decode s v) ∧ idx (decode s v) = v := by
  induction s generalizing v with
  | nil => simp [cap, decode, valid, idx] at hv ⊢; omega
  | cons q s ih =>
    have htail : ∀ a ∈ s, 0 < a := by intro a ha; exact hp a (by simp [ha])
    have hc := cap_pos s htail
    have hmod := Nat.mod_lt v hc
    have hh := ih (v % cap s) htail hmod
    have hd : v / cap s < q := (Nat.div_lt_iff_lt_mul hc).2 (by simpa [cap, Nat.mul_comm] using hv)
    constructor
    · exact ⟨hd,hh.1⟩
    · simp only [decode, idx, decode_bases, hh.2]
      rw [Nat.mul_comm]
      exact Nat.div_add_mod v (cap s)

theorem idx_prefix_interval (p t : List (Nat × Nat)) (ht : valid t) :
    idx p * cap (bases t) ≤ idx (p ++ t) ∧
    idx (p ++ t) < (idx p+1)*cap (bases t) := by
  rw [idx_append, Nat.add_mul, Nat.one_mul]
  exact ⟨Nat.le_add_right _ _, Nat.add_lt_add_left (idx_lt_cap t ht) _⟩

theorem prefix_intervals_disjoint (u v width : Nat) (h : u < v) :
    (u+1)*width ≤ v*width := Nat.mul_le_mul_right _ (by omega)

/-- Ordered occupied intervals in an integer type-path stock. -/
def Chain (cursor n : Nat) : List (Nat × Nat) → Prop
  | [] => cursor ≤ n
  | (l,r) :: xs => cursor ≤ l ∧ l ≤ r ∧ Chain r n xs

def occupied : List (Nat × Nat) → Nat
  | [] => 0
  | (l,r) :: xs => r-l + occupied xs

def vacant (cursor n : Nat) : List (Nat × Nat) → Nat
  | [] => n-cursor
  | (l,r) :: xs => l-cursor + vacant r n xs

theorem chain_cursor_le (xs : List (Nat × Nat)) (c n : Nat) (h : Chain c n xs) : c ≤ n := by
  induction xs generalizing c with
  | nil => exact h
  | cons p xs ih => exact Nat.le_trans h.1 (Nat.le_trans h.2.1 (ih p.2 h.2.2))

theorem vacant_occupied (xs : List (Nat × Nat)) (c n : Nat) (h : Chain c n xs) :
    vacant c n xs + occupied xs = n-c := by
  induction xs generalizing c with
  | nil => simp [vacant, occupied]
  | cons p xs ih =>
    rcases p with ⟨l,r⟩
    have hrec := ih r h.2.2
    have hn := chain_cursor_le xs r n h.2.2
    simp only [vacant, occupied]
    have hcl := h.1
    have hlr := h.2.1
    omega

theorem stock_iff (xs : List (Nat × Nat)) (n k : Nat) (h : Chain 0 n xs) :
    k ≤ vacant 0 n xs ↔ occupied xs + k ≤ n := by
  have he := vacant_occupied xs 0 n h
  simp only [Nat.sub_zero] at he
  omega

-- Literal macro word profile, with no numerical approximation.
abbrev W := List Bool

def pref (u v : W) : Prop := ∃ t, v = u ++ t

def incomparable (u v : W) : Prop := ¬ pref u v ∧ ¬ pref v u

def massA (w : W) : Nat := w.count true

def flatten (xs : List W) : W := xs.flatten

def alen (xs : List W) : Nat := (xs.map List.length).sum

def acount (xs : List W) : Nat := (xs.map massA).sum

theorem mass_append (u v : W) : massA (u ++ v) = massA u + massA v := by
  simp [massA, List.count_append]

theorem flatten_length (xs : List W) : (flatten xs).length = alen xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (x ++ flatten xs).length = x.length + alen xs
    rw [List.length_append, ih]

theorem flatten_count (xs : List W) : massA (flatten xs) = acount xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change massA (x ++ flatten xs) = massA x + acount xs
    rw [mass_append, ih]

theorem incomparable_extend (u v x y : W) (h : incomparable u v) :
    incomparable (u ++ x) (v ++ y) := by
  constructor
  · intro ⟨t,ht⟩
    have hh : u ++ (x ++ t) = v ++ y := by simpa [List.append_assoc] using ht.symm
    rcases List.append_eq_append_iff.mp hh with h' | h'
    · obtain ⟨z,hz,_⟩ := h'
      exact h.1 ⟨z,hz⟩
    · obtain ⟨z,hz,_⟩ := h'
      exact h.2 ⟨z,hz⟩
  · intro ⟨t,ht⟩
    have hh : v ++ (y ++ t) = u ++ x := by simpa [List.append_assoc] using ht.symm
    rcases List.append_eq_append_iff.mp hh with h' | h'
    · obtain ⟨z,hz,_⟩ := h'
      exact h.2 ⟨z,hz⟩
    · obtain ⟨z,hz,_⟩ := h'
      exact h.1 ⟨z,hz⟩

-- A common tag and fixed tail do not affect within-group incomparability.
theorem same_prefix_incomparable (k u v : W) (h : incomparable u v) :
    incomparable (k++u) (k++v) := by
  constructor
  · intro ⟨t,ht⟩
    exact h.1 ⟨t, by simpa [List.append_assoc] using ht⟩
  · intro ⟨t,ht⟩
    exact h.2 ⟨t, by simpa [List.append_assoc] using ht⟩

-- Account for the tag budget and the rectangle remainder independently.
theorem assemble_profile (u k v tag tail rem : W)
    (hlen : tag.length + tail.length + rem.length = u.length + k.length + v.length)
    (ha : massA tag + massA tail + massA rem = massA u + massA k + massA v) :
    (tag ++ tail ++ rem).length = (u ++ k ++ v).length ∧
    massA (tag ++ tail ++ rem) = massA (u ++ k ++ v) ∧
    2 ^ massA (tag ++ tail ++ rem) = 2 ^ massA (u ++ k ++ v) := by
  constructor
  · simpa only [List.length_append] using hlen
  · constructor
    · simpa only [mass_append] using ha
    · rw [show massA (tag ++ tail ++ rem) = massA (u ++ k ++ v) by simpa only [mass_append] using ha]

#print axioms cap_append
#print axioms idx_append
#print axioms idx_lt_cap
#print axioms decode_bases
#print axioms decode_valid_idx
#print axioms idx_prefix_interval
#print axioms prefix_intervals_disjoint
#print axioms chain_cursor_le
#print axioms vacant_occupied
#print axioms stock_iff
#print axioms flatten_length
#print axioms flatten_count
#print axioms incomparable_extend
#print axioms same_prefix_incomparable
#print axioms assemble_profile
end TypedHoleTags4
