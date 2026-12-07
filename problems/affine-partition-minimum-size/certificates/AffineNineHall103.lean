import Std

namespace AffineNineHall103

theorem filter_complement_length {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter (fun x => !(p x))).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases h : p a <;> simp [h] at * <;> omega

/-- Literal two-sided vertex-cover certificate, sufficient to reject any
    disjoint trajectory selection. Distinctness is required on both slices. -/
theorem cover_bound {α β γ : Type} (xs : List α) (f : α → β) (g : α → γ)
    (p : α → Bool) (left : List β) (right : List γ)
    (hf : (xs.map f).Nodup) (hg : (xs.map g).Nodup)
    (hl : ∀ x ∈ xs, p x = true → f x ∈ left)
    (hr : ∀ x ∈ xs, p x = false → g x ∈ right) :
    xs.length ≤ left.length + right.length := by
  let l := xs.filter p
  let r := xs.filter (fun x => !(p x))
  have hln : (l.map f).Nodup := (List.Sublist.map f List.filter_sublist).nodup hf
  have hrn : (r.map g).Nodup := (List.Sublist.map g List.filter_sublist).nodup hg
  have hls : l.map f ⊆ left := by
    intro a ha
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp ha
    have h := List.mem_filter.mp hx
    exact hl x h.1 h.2
  have hrs : r.map g ⊆ right := by
    intro a ha
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp ha
    have h := List.mem_filter.mp hx
    exact hr x h.1 (by simpa using h.2)
  have h1 := hln.length_le_of_subset hls
  have h2 := hrn.length_le_of_subset hrs
  simp only [List.length_map] at h1 h2
  have h := filter_complement_length p xs
  change l.length + r.length = xs.length at h
  omega

/-- Every selected position lies in the over-approximate set enumerated by the
    program. No assumption of independence between projections is used. -/
theorem projection_bound {α β : Type} (xs : List α) (f : α → β) (available : List β)
    (hn : (xs.map f).Nodup) (h : ∀ x ∈ xs, f x ∈ available) :
    xs.length ≤ available.length := by
  have hs : xs.map f ⊆ available := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    exact h x hx
  simpa using hn.length_le_of_subset hs

/-- If points fit three parallel rows, an upper bound on the sizes of those
    rows bounds the disjoint set. The rows are only a cover, not assumed disjoint. -/
theorem three_row_bound {α : Type} (xs a b c : List α)
    (hn : xs.Nodup) (h : ∀ x ∈ xs, x ∈ a ∨ x ∈ b ∨ x ∈ c) :
    xs.length ≤ a.length + b.length + c.length := by
  have hs : xs ⊆ a ++ b ++ c := by
    intro x hx
    rcases h x hx with ha | hb | hc
    · simp [ha]
    · simp [hb]
    · simp [hc]
  simpa [List.length_append, Nat.add_assoc] using hn.length_le_of_subset hs

-- The exact F9 representation used by the independent Hall search.
def add (a b : Nat) : Nat := (a % 3 + b % 3) % 3 + 3 * ((a / 3 + b / 3) % 3)
def mul (a b : Nat) : Nat := (a % 3 * (b % 3) + 9 - a / 3 * (b / 3)) % 3 + 3 * ((a % 3 * (b / 3) + a / 3 * (b % 3)) % 3)
def neg (a : Nat) : Nat := add a a
def sub (a b : Nat) : Nat := add a (neg b)
def inv (a : Nat) : Nat := ((List.range 9).find? (fun b => mul a b == 1)).getD 0

def elems := List.range 9

theorem field_closed : ∀ a : Fin 9, ∀ b : Fin 9, add a b < 9 ∧ mul a b < 9 := by decide

theorem add_group : ∀ a : Fin 9, ∀ b : Fin 9, ∀ c : Fin 9,
    add (add a b) c = add a (add b c) ∧ add a b = add b a ∧
    add a 0 = a ∧ add a (neg a) = 0 := by decide

theorem mul_group : ∀ a : Fin 9, ∀ b : Fin 9, ∀ c : Fin 9,
    mul (mul a b) c = mul a (mul b c) ∧ mul a b = mul b a ∧
    mul a 1 = a ∧ (a.val ≠ 0 → mul a (inv a) = 1) := by decide

theorem distributive : ∀ a : Fin 9, ∀ b : Fin 9, ∀ c : Fin 9,
    mul a (add b c) = add (mul a b) (mul a c) := by decide

-- Since h2=h1 or h2=-h1 for nonzero F3 direction scalars, the distinct
-- row normal form is s=r/(2r-1), with r and s outside the prime subfield.
theorem row_parameter : ∀ r : Fin 9, ∀ s : Fin 9,
    r.val ≠ 0 → r.val ≠ 1 → s.val ≠ 0 → s.val ≠ 1 → r ≠ s →
    mul (sub 1 r) (inv r) = neg (mul (sub 1 s) (inv s)) →
    3 ≤ r.val ∧ 3 ≤ s.val ∧ s.val = mul r (inv (sub (mul 2 r) 1)) := by decide

-- Independent arithmetic table for the final 209 tail case.
def tailAllowed (h n : Nat) : Bool :=
  2 ≤ h && h ≤ 4 && h+1 ≤ n && 81*n ≤ (9*h+6)*(n+8) &&
  n ≤ 2*h && 18*n ≤ 9*n+2*(9-h)+n*(n-1)
theorem no_tail_profile : ∀ h : Fin 5, ∀ n : Fin 9, tailAllowed h n = false := by decide

-- The order-nine half-field proof uses m<=4, collision count J<=3m^2/9,
-- (9-m)e<=m(m-1)+J; every admissible e satisfies the strict direction budget.
theorem direction_budget (m J e : Nat) (hm : 1 ≤ m ∧ m ≤ 4)
    (hj : 9*J ≤ 3*m*m) (he : (9-m)*e ≤ m*(m-1)+J) :
    e ≤ m-1 ∧ m + 10*e + 9*m < 91 := by
  rcases hm with ⟨h1,h2⟩
  have hmCases : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 := by omega
  rcases hmCases with rfl | rfl | rfl | rfl <;> simp_all <;> omega

#print axioms cover_bound
#print axioms projection_bound
#print axioms three_row_bound
#print axioms field_closed
#print axioms add_group
#print axioms mul_group
#print axioms distributive
#print axioms row_parameter
#print axioms no_tail_profile
#print axioms direction_budget

end AffineNineHall103
