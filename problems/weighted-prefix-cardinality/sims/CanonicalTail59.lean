import Std
namespace CanonicalTail59

abbrev Word := List Bool
abbrev B (w : Word) : Nat := w.count true

/-- Tags which all end in their h-th true letter form an antichain even
    when their lengths vary. -/
theorem terminal_tag_antichain (x y : Word)
    (hc : B x = B y) (hy : y.getLast? = some true)
    (hp : ∃ z, y = x ++ z) : x = y := by
  obtain ⟨z,rfl⟩ := hp
  have hz : B z = 0 := by
    change List.count true z = 0
    change List.count true x = List.count true (x++z) at hc
    rw [List.count_append] at hc
    omega
  rw [List.getLast?_append] at hy
  cases h : z.getLast? with
  | none =>
    have he := List.getLast?_eq_none_iff.mp h
    simp [he]
  | some a =>
    rw [h] at hy
    simp at hy
    have hl : z.getLast? = some true := by simpa [hy] using h
    obtain ⟨zs, he⟩ := List.getLast?_eq_some_iff.mp hl
    rw [he] at hz
    simp at hz

/-- A prefix whose b-rank exceeds the exact-matching rank cap cannot
    have a descendant among the exact leaves. -/
theorem high_rank_reserve (r w : Word) (d : Nat)
    (hr : d < B r) (hw : B w ≤ d) : ¬ ∃ z, w = r ++ z := by
  change d < List.count true r at hr
  rintro ⟨z,rfl⟩
  change List.count true (r++z) ≤ d at hw
  rw [List.count_append] at hw
  omega

/-- No multi-b tail tag can be an ancestor of a one-b marker tag. -/
theorem tail_not_marker_prefix (r x y : Word)
    (hx : 2 ≤ B x) (hy : B y = 1) : ¬ ∃ z, r++y=(r++x)++z := by
  change 2 ≤ List.count true x at hx
  rintro ⟨z,h⟩
  rw [List.append_assoc] at h
  have he := List.append_cancel_left h
  rw [he] at hy
  change List.count true (x++z)=1 at hy
  rw [List.count_append] at hy
  omega

theorem same_weight_split (j D k : Nat) (hj : j ≤ D) (hD : D ≤ k) :
    2^(D-j) * 2^(k-D) = (2:Nat)^(k-j) := by
  rw [← Nat.pow_add]
  congr 1
  omega

#print axioms terminal_tag_antichain
#print axioms high_rank_reserve
#print axioms tail_not_marker_prefix
#print axioms same_weight_split
end CanonicalTail59
