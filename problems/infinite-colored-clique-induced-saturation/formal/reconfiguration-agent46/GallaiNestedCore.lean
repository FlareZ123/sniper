import GallaiPalette

/-!
# Equality by restriction and the disjoint-palette triangle lock

This file formalizes reusable parts of the exact nested-colouring lower bound.
The graph-specific vertex-deletion construction and identification of its
endpoint palettes remain explicit inputs to the final bridge theorem.
Earlier GallaiPalette/GallaiPotential sources are unchanged.
-/

namespace GallaiNestedCore

open GallaiPalette

def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

theorem total_lower_bound (xs : List Nat) (b : Nat)
    (lower : ∀ x ∈ xs, b ≤ x) : xs.length * b ≤ total xs := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
      have hx := lower x (by simp)
      have ht : ∀ y ∈ xs, b ≤ y := by
        intro y hy
        exact lower y (by simp [hy])
      have hsum := ih ht
      simp only [List.length_cons, total, Nat.add_mul, Nat.one_mul]
      omega

theorem equality_forces_each (xs : List Nat) (b : Nat)
    (lower : ∀ x ∈ xs, b ≤ x) (tight : total xs = xs.length * b) :
    ∀ x ∈ xs, x = b := by
  revert lower tight
  induction xs with
  | nil => simp
  | cons x xs ih =>
      intro lower tight
      have hx := lower x (by simp)
      have ht : ∀ y ∈ xs, b ≤ y := by
        intro y hy
        exact lower y (by simp [hy])
      have hsum := total_lower_bound xs b ht
      simp only [List.length_cons, total, Nat.add_mul, Nat.one_mul] at tight
      have xe : x = b := by omega
      have te : total xs = xs.length * b := by omega
      intro y hy
      rcases List.mem_cons.mp hy with hy | hy
      · simpa only [hy] using xe
      · exact ih ht te y hy

/-- Put k=n-2.  Each of the k+2 restrictions has length at least k², and each
full-path move survives in exactly k restrictions. -/
theorem restriction_average {k L : Nat} (positive : 0 < k) (xs : List Nat)
    (count : xs.length = k + 2) (incidence : total xs = k * L)
    (lower : ∀ x ∈ xs, k * k ≤ x) : k * (k + 2) ≤ L := by
  have hsum := total_lower_bound xs (k * k) lower
  have hmul : k * (k * (k + 2)) ≤ k * L := by
    simpa only [count, incidence, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hsum
  exact Nat.le_of_mul_le_mul_left hmul positive

theorem restriction_equality {k L : Nat} (xs : List Nat)
    (count : xs.length = k + 2) (incidence : total xs = k * L)
    (lower : ∀ x ∈ xs, k * k ≤ x) (tight : L = k * (k + 2)) :
    ∀ x ∈ xs, x = k * k := by
  apply equality_forces_each xs (k * k) lower
  rw [incidence, count, tight]
  simp only [Nat.mul_assoc, Nat.mul_comm]

theorem next_square {k : Nat} : (k + 1) * (k + 1) = k * (k + 2) + 1 := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem strict_restriction_bound {k L : Nat} (positive : 0 < k) (xs : List Nat)
    (count : xs.length = k + 2) (incidence : total xs = k * L)
    (lower : ∀ x ∈ xs, k * k ≤ x)
    (not_all_tight : ¬ (∀ x ∈ xs, x = k * k)) : (k + 1) * (k + 1) ≤ L := by
  have h := restriction_average positive xs count incidence lower
  have ne : L ≠ k * (k + 2) := by
    intro tight
    exact not_all_tight (restriction_equality xs count incidence lower tight)
  have sq := next_square (k := k)
  omega

structure RestrictionCount where
  surviving : Nat
  incident : Nat

/-- Bookkeeping before the incidence sum is used: each restricted path loses
exactly the moves incident with its deleted vertex. -/
theorem restriction_record_balance (rs : List RestrictionCount) (L : Nat)
    (local_count : ∀ r ∈ rs, r.surviving + r.incident = L) :
    total (rs.map RestrictionCount.surviving) +
      total (rs.map RestrictionCount.incident) = rs.length * L := by
  induction rs with
  | nil => simp [total]
  | cons r rs ih =>
      have hr := local_count r (by simp)
      have ht : ∀ s ∈ rs, s.surviving + s.incident = L := by
        intro s hs
        exact local_count s (by simp [hs])
      have hsum := ih ht
      simp only [List.map_cons, total, List.length_cons, Nat.add_mul, Nat.one_mul]
      omega

theorem deletion_incidence_sum {k L : Nat} (rs : List RestrictionCount)
    (count : rs.length = k + 2)
    (local_count : ∀ r ∈ rs, r.surviving + r.incident = L)
    (double_count : total (rs.map RestrictionCount.incident) = 2 * L) :
    total (rs.map RestrictionCount.surviving) = k * L := by
  have h := restriction_record_balance rs L local_count
  rw [count, double_count, Nat.add_mul] at h
  omega

universe u v

/-- The palette intersection for either of the first two edges of the last
triangle: lower rows and the final row are absent, leaving just row i. -/
theorem penultimate_row_only {Color : Type v} (pair : Nat → Color → Prop)
    {i : Nat} {color : Color}
    (cover : ∃ r, r ≤ i + 1 ∧ pair r color)
    (lower_absent : ∀ r, r < i → ¬ pair r color)
    (last_absent : ¬ pair (i + 1) color) : pair i color := by
  rcases cover with ⟨r, hr, hp⟩
  by_cases earlier : r < i
  · exact False.elim (lower_absent r earlier hp)
  · have cases : r = i ∨ r = i + 1 := by omega
    rcases cases with same | same
    · simpa only [same] using hp
    · exact False.elim (last_absent (by simpa only [same] using hp))

/-- The final edge of the last triangle is constrained to its last row. -/
theorem final_row_only {Color : Type v} (pair : Nat → Color → Prop)
    {i : Nat} {color : Color}
    (cover : ∃ r, r ≤ i + 1 ∧ pair r color)
    (earlier_absent : ∀ r, r < i + 1 → ¬ pair r color) : pair (i + 1) color := by
  rcases cover with ⟨r, hr, hp⟩
  by_cases earlier : r < i + 1
  · exact False.elim (earlier_absent r earlier hp)
  · have same : r = i + 1 := by omega
    simpa only [same] using hp

theorem walk_all_head {S : Type u} {R : S → S → Prop} (A : S → Prop)
    {s t n} (p : Walk R s t n) (all : Walk.All A p) : A s := by
  cases p with
  | nil => exact all
  | cons => exact all.1

theorem walk_all_imp {S : Type u} {R : S → S → Prop} {A B : S → Prop}
    (imp : ∀ s, A s → B s) {s t n} (p : Walk R s t n)
    (all : Walk.All A p) : Walk.All B p := by
  induction p with
  | nil s => exact imp s all
  | cons head tail ih => exact ⟨imp _ all.1, ih all.2⟩

variable {Edge : Type u} {Color : Type v}
variable {triangles : Edge → Edge → Edge → Prop}

/-- Two edges supported on one palette and a third on a disjoint palette must
have the same colour in every no-rainbow state. -/
theorem disjoint_triangle_equal {C : State triangles Color} {e f g : Edge}
    {A B : Color → Prop} (triangle : triangles e f g)
    (disjoint : ∀ color, A color → B color → False)
    (at_e : A (C.val e)) (at_f : A (C.val f)) (at_g : B (C.val g)) :
    C.val e = C.val f := by
  rcases C.property triangle with same | same | same
  · exact same
  · exact False.elim (disjoint _ at_e (by simpa only [same] using at_g))
  · exact False.elim (disjoint _ at_f (by simpa only [same] using at_g))

theorem single_move_preserves_locked_pair {C D : State triangles Color} {e f : Edge}
    (distinct : e ≠ f) (head : Move C D)
    (before : C.val e = C.val f) (after : D.val e = D.val f) :
    C.val e = D.val e := by
  rcases head with ⟨x, changed, unchanged⟩
  by_cases hit : e = x
  · have misses_f : f ≠ x := by
      intro also
      exact distinct (hit.trans also.symm)
    exact before.trans ((unchanged f misses_f).trans after.symm)
  · exact unchanged e hit

theorem equal_pair_walk_constant {C D : State triangles Color} {e f : Edge} {n}
    (distinct : e ≠ f) (p : Walk Move C D n)
    (locked : Walk.All (fun S => S.val e = S.val f) p) : C.val e = D.val e := by
  induction p with
  | nil => rfl
  | cons head tail ih =>
      have next := walk_all_head _ tail locked.2
      have step := single_move_preserves_locked_pair distinct head locked.1 next
      exact step.trans (ih locked.2)

theorem disjoint_palette_walk_constant {C D : State triangles Color} {e f g : Edge} {n}
    {A B : Color → Prop} (distinct : e ≠ f) (triangle : triangles e f g)
    (disjoint : ∀ color, A color → B color → False)
    (p : Walk Move C D n)
    (palettes : Walk.All (fun S => A (S.val e) ∧ A (S.val f) ∧ B (S.val g)) p) :
    C.val e = D.val e := by
  apply equal_pair_walk_constant distinct p
  apply walk_all_imp (p := p) (all := palettes)
  intro S hs
  exact disjoint_triangle_equal triangle disjoint hs.1 hs.2.1 hs.2.2

/-- Complete induction bridge.  The unformalized graph-specific input `lock`
identifies each tight restriction as a shortest path and applies palette
confinement plus the explicit row intersections above. -/
theorem nested_induction_bridge {C D : State triangles Color} {e f g : Edge}
    {A B : Color → Prop} {k L : Nat}
    (positive : 0 < k) (xs : List Nat)
    (count : xs.length = k + 2) (incidence : total xs = k * L)
    (lower : ∀ x ∈ xs, k * k ≤ x)
    (distinct : e ≠ f) (triangle : triangles e f g)
    (disjoint : ∀ color, A color → B color → False)
    (p : Walk Move C D L) (different_endpoints : C.val e ≠ D.val e)
    (lock : (∀ x ∈ xs, x = k * k) →
      Walk.All (fun S => A (S.val e) ∧ A (S.val f) ∧ B (S.val g)) p) :
    (k + 1) * (k + 1) ≤ L := by
  apply strict_restriction_bound positive xs count incidence lower
  intro all_tight
  exact different_endpoints
    (disjoint_palette_walk_constant distinct triangle disjoint p (lock all_tight))

#print axioms total_lower_bound
#print axioms equality_forces_each
#print axioms restriction_average
#print axioms restriction_equality
#print axioms next_square
#print axioms strict_restriction_bound
#print axioms restriction_record_balance
#print axioms deletion_incidence_sum
#print axioms penultimate_row_only
#print axioms final_row_only
#print axioms walk_all_head
#print axioms walk_all_imp
#print axioms disjoint_triangle_equal
#print axioms single_move_preserves_locked_pair
#print axioms equal_pair_walk_constant
#print axioms disjoint_palette_walk_constant
#print axioms nested_induction_bridge

end GallaiNestedCore
