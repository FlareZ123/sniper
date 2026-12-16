import Lean
open Lean.Grind Std
namespace Chowla21

-- A finite family of distinct target labels already exhausts any matching
-- list whose length is at most that of the target family.
theorem perm_of_nodup_subset_le {α : Type u} [BEq α] [LawfulBEq α]
    (wanted actual : List α) (nd : wanted.Nodup)
    (sub : wanted ⊆ actual) (len : actual.length ≤ wanted.length) :
    actual.Perm wanted := by
  induction wanted generalizing actual with
  | nil =>
    have h : actual.length = 0 := by simpa using len
    have h' : actual = [] := List.length_eq_zero_iff.mp h
    subst actual
    exact List.Perm.refl _
  | cons a t ih =>
    have hn := List.nodup_cons.mp nd
    have ha : a ∈ actual := sub (List.mem_cons_self)
    have hsub : t ⊆ actual.erase a := by
      intro b hb
      have hba : b ≠ a := by
        intro eq
        subst b
        exact hn.1 hb
      exact (List.mem_erase_of_ne hba).mpr (sub (List.mem_cons_of_mem _ hb))
    have hl : (actual.erase a).length ≤ t.length := by
      rw [List.length_erase_of_mem ha]
      simp only [List.length_cons] at len
      omega
    exact (List.perm_cons_erase ha).trans ((ih (actual.erase a) hn.2 hsub hl).cons a)

-- The nodup hypothesis on labels gives nodup of the actual target modes.
theorem nodup_of_label_nodup {α : Type u} {β : Type v}
    (label : α → β) (l : List α) (hn : (l.map label).Nodup) : l.Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.nodup_cons] at hn ⊢
    exact ⟨fun h => hn.1 (List.mem_map_of_mem h), ih hn.2⟩

-- This is the degree-bounded arithmetic isolation lemma used in the
-- joint differential-transcendence extension. The character projections
-- are represented by exact equality of each target label's fiber sum.
-- No order/positivity, minimum real part, or prime-specific assumption is
-- needed beyond nonzero distinct target values and distinct labels.
def fiber {α : Type u} {β : Type v} [BEq β] (label : α → β)
    (b : β) (l : List α) : List α := l.filter (fun x => label x == b)

def fiberSum {α : Type u} {β : Type v} {R : Type w} [BEq β]
    [Add R] [Zero R] (label : α → β) (value : α → R)
    (b : β) (l : List α) : R := ((fiber label b l).map value).sum

theorem bounded_projection_isolation {α : Type u} {β : Type v} {R : Type w}
    [BEq α] [LawfulBEq α] [BEq β] [LawfulBEq β] [AddCommMonoid R]
    (label : α → β) (value : α → R)
    (inj : ∀ a b, value a = value b → a = b)
    (wanted actual : List α)
    (nd : (wanted.map label).Nodup)
    (len : actual.length ≤ wanted.length)
    (nonzero : ∀ a ∈ wanted, value a ≠ 0)
    (project : ∀ a ∈ wanted, fiberSum label value (label a) actual = value a) :
    actual.Perm wanted := by
  have covers : wanted.map label ⊆ actual.map label := by
    intro b hb
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hb
    have hnonempty : fiber label (label a) actual ≠ [] := by
      intro h
      have hp := project a ha
      unfold fiberSum at hp
      rw [h] at hp
      simp at hp
      exact nonzero a ha hp.symm
    cases hx : fiber label (label a) actual with
    | nil => exact False.elim (hnonempty hx)
    | cons x xs =>
      have hxmem : x ∈ fiber label (label a) actual := by
        rw [hx]
        exact List.mem_cons_self
      have hxf := List.mem_filter.mp hxmem
      have heq : label x = label a := by simpa using hxf.2
      exact List.mem_map.mpr ⟨x, hxf.1, heq⟩
  have hperm : (actual.map label).Perm (wanted.map label) :=
    perm_of_nodup_subset_le _ _ nd covers (by simpa using len)
  have sub : wanted ⊆ actual := by
    intro a ha
    have hcount : (actual.map label).count (label a) = 1 :=
      (hperm.count_eq _).trans ((List.nodup_iff_count_of_mem.mp nd) _ (List.mem_map_of_mem ha))
    have hlength : (fiber label (label a) actual).length = 1 := by
      rw [List.count_eq_length_filter, List.filter_map, List.length_map] at hcount
      exact hcount
    obtain ⟨x, hx⟩ := List.length_eq_one_iff.mp hlength
    have hp := project a ha
    unfold fiberSum at hp
    rw [hx] at hp
    have hvalue : value x = value a := by simpa [List.sum_cons, AddCommMonoid.add_zero] using hp
    have hxa := inj x a hvalue
    have hxmem : x ∈ fiber label (label a) actual := by rw [hx]; simp
    have hm := (List.mem_filter.mp hxmem).1
    rwa [hxa] at hm
  exact perm_of_nodup_subset_le wanted actual (nodup_of_label_nodup _ _ nd) sub len

#print axioms perm_of_nodup_subset_le
#print axioms nodup_of_label_nodup
#print axioms bounded_projection_isolation

-- Polynomial weights k < d and derivative orders s give distinct
-- consecutive exponents d*s+k in the prime-radical Vandermonde matrix.
theorem jet_exponent_injective (d s t k l : Nat) (hd : 0 < d)
    (hk : k < d) (hl : l < d) (h : d*s+k = d*t+l) :
    s = t ∧ k = l := by
  have hm := congrArg (fun a : Nat => a % d) h
  simp [Nat.add_mod, Nat.mul_mod_right, Nat.mod_eq_of_lt hk, Nat.mod_eq_of_lt hl] at hm
  have he : k = l := hm
  subst l
  have hs : d*s = d*t := by omega
  exact ⟨Nat.eq_of_mul_eq_mul_left hd hs, rfl⟩

-- A kernel-checked interpolation argument over an arbitrary field, used
-- instead of a numerical determinant computation. Lists are ascending
-- coefficient lists and may include trailing zeros.
section Interpolation
variable {R : Type u} [Field R]

def polyEval : List R → R → R
  | [], _ => 0
  | c :: cs, x => c + x * polyEval cs x

def rootQuot : List R → R → List R
  | [], _ => []
  | [_], _ => []
  | _ :: b :: bs, a => polyEval (b :: bs) a :: rootQuot (b :: bs) a

theorem rootQuot_length (cs : List R) (a : R) :
    (rootQuot cs a).length = cs.length - 1 := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    cases cs with
    | nil => rfl
    | cons b bs =>
      simp only [rootQuot, List.length_cons] at ⊢
      rw [ih]
      simp

theorem eval_difference_factor (cs : List R) (a x : R) :
    polyEval cs x - polyEval cs a = (x-a)*polyEval (rootQuot cs a) x := by
  induction cs with
  | nil => simp only [polyEval, rootQuot]; grind
  | cons c cs ih =>
    cases cs with
    | nil => simp only [polyEval, rootQuot]; grind
    | cons b bs =>
      simp only [polyEval, rootQuot] at ih ⊢
      grind

theorem polyEval_zero (cs : List R) (x : R)
    (h : ∀ c ∈ cs, c = 0) : polyEval cs x = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have hc := h c List.mem_cons_self
    have ht : ∀ b ∈ cs, b = 0 := fun b hb => h b (List.mem_cons_of_mem _ hb)
    simp only [polyEval, hc, ih ht]
    grind

theorem quotient_zero_implies_coeffs (cs : List R) (a : R)
    (hroot : polyEval cs a = 0)
    (hquot : ∀ c ∈ rootQuot cs a, c = 0) : ∀ c ∈ cs, c = 0 := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    cases cs with
    | nil =>
      simp only [polyEval] at hroot
      have hc : c = 0 := by grind
      simp [hc]
    | cons b bs =>
      have htailroot : polyEval (b :: bs) a = 0 := by
        apply hquot
        simp only [rootQuot]
        exact List.mem_cons_self
      have htailquot : ∀ x ∈ rootQuot (b::bs) a, x = 0 := by
        intro x hx
        apply hquot
        simp only [rootQuot]
        exact List.mem_cons_of_mem _ hx
      have ht := ih htailroot htailquot
      have hc : c = 0 := by
        change c + a * polyEval (b::bs) a = 0 at hroot
        grind
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hc
      · exact ht x hx

theorem polynomial_interpolation (cs roots : List R) (hn : roots.Nodup)
    (hsize : cs.length ≤ roots.length)
    (hz : ∀ x ∈ roots, polyEval cs x = 0) : ∀ c ∈ cs, c = 0 := by
  induction roots generalizing cs with
  | nil =>
    have h : cs = [] := List.length_eq_zero_iff.mp (by simpa using hsize)
    subst cs
    simp
  | cons a rs ih =>
    have hnd := List.nodup_cons.mp hn
    have hroot := hz a List.mem_cons_self
    have hqsize : (rootQuot cs a).length ≤ rs.length := by
      rw [rootQuot_length]
      simp only [List.length_cons] at hsize
      omega
    have hqroot : ∀ x ∈ rs, polyEval (rootQuot cs a) x = 0 := by
      intro x hx
      have hxeq : x ≠ a := by
        intro heq
        subst x
        exact hnd.1 hx
      have hxr := hz x (List.mem_cons_of_mem _ hx)
      have h := eval_difference_factor cs a x
      grind
    exact quotient_zero_implies_coeffs cs a hroot
      (ih (rootQuot cs a) hnd.2 hqsize hqroot)
end Interpolation

#print axioms jet_exponent_injective
#print axioms rootQuot_length
#print axioms eval_difference_factor
#print axioms polyEval_zero
#print axioms quotient_zero_implies_coeffs
#print axioms polynomial_interpolation
end Chowla21
