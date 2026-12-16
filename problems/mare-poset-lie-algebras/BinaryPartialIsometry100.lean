import Std

namespace BinaryPartialIsometry100

def total (xs : List Nat) := xs.foldr (· + ·) 0

theorem total_zero_member_zero (xs : List Nat) (h : total xs = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [total, List.foldr_cons, Nat.add_eq_zero_iff] at h
    intro x hx
    rcases List.mem_cons.mp hx with he | he
    · exact he.trans h.1
    · exact ih h.2 x he

-- Exact entries of M M^T M for a rectangular nonnegative integer M.
def triple {r s : Nat} (M : Fin r → Fin s → Nat) (i : Fin r) (j : Fin s) : Nat :=
  total ((List.finRange s).flatMap fun k =>
    (List.finRange r).map fun l => M i k * M l k * M l j)

-- If M M^T M = q M, every three-edge path closes to a rectangle.
-- This does not require the entries to be binary.
theorem rectangle {r s : Nat} (M : Fin r → Fin s → Nat) (q : Nat)
    (h : ∀ i j, triple M i j = q * M i j)
    (i l : Fin r) (j k : Fin s)
    (h1 : M i k ≠ 0) (h2 : M l k ≠ 0) (h3 : M l j ≠ 0) : M i j ≠ 0 := by
  intro h0
  have hz : triple M i j = 0 := by rw [h, h0, Nat.mul_zero]
  have he : M i k * M l k * M l j = 0 := by
    apply total_zero_member_zero _ hz
    apply List.mem_flatMap.mpr
    refine ⟨k, by simp, ?_⟩
    exact List.mem_map.mpr ⟨l, by simp, rfl⟩
  exact (Nat.mul_ne_zero (Nat.mul_ne_zero h1 h2) h3) he

-- Nonzero rows with an overlapping support have identical supports.
theorem equal_support_rows {r s : Nat} (M : Fin r → Fin s → Nat) (q : Nat)
    (h : ∀ i j, triple M i j = q * M i j)
    (i l : Fin r) (k : Fin s) (h1 : M i k ≠ 0) (h2 : M l k ≠ 0) :
    ∀ j, (M i j ≠ 0 ↔ M l j ≠ 0) := by
  intro j
  constructor
  · intro hj
    exact rectangle M q h l i j k h2 h1 hj
  · intro hj
    exact rectangle M q h i l j k h1 h2 hj

-- Binary overlapping rows agree entrywise, not just in support.
theorem equal_binary_rows {r s : Nat} (M : Fin r → Fin s → Nat) (q : Nat)
    (h : ∀ i j, triple M i j = q * M i j)
    (hb : ∀ i j, M i j ≤ 1)
    (i l : Fin r) (k : Fin s) (h1 : M i k ≠ 0) (h2 : M l k ≠ 0) :
    ∀ j, M i j = M l j := by
  intro j
  have he := equal_support_rows M q h i l k h1 h2 j
  have hi := hb i j
  have hl := hb l j
  by_cases hz : M i j = 0
  · have hz' : M l j = 0 := by
      by_cases hn : M l j = 0
      · exact hn
      · exact False.elim ((he.mpr hn) hz)
    omega
  · have hn := he.mp hz
    omega

-- Positive integer block products yield equality of magnitudes (squared).
theorem square_products (a b c d p q : Nat)
    (h1 : a*b=p) (h2 : c*d=p) (h3 : a*c=q) (h4 : b*d=q) : p=q := by
  have h5 : p*p=q*q := calc
    p*p = (a*b)*(c*d) := by rw [h1,h2]
    _ = (a*c)*(b*d) := by ac_rfl
    _ = q*q := by rw [h3,h4]
  exact Nat.mul_self_inj.mp h5

#print axioms rectangle
#print axioms equal_support_rows
#print axioms equal_binary_rows
#print axioms square_products
end BinaryPartialIsometry100
