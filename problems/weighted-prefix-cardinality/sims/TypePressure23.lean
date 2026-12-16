import Std
namespace TypePressure23

-- false=a, true=b: the unary bias-band tag separates all extensions.
theorem band_collision (j k : Nat) (xs ys : List Bool)
    (h : (List.replicate j false ++ [true] ++ xs).IsPrefix
      (List.replicate k false ++ [true] ++ ys)) : j=k := by
  induction j generalizing k with
  | zero =>
    cases k with
    | zero => rfl
    | succ k => simp [List.replicate_succ] at h
  | succ j ih =>
    cases k with
    | zero => simp [List.replicate_succ] at h
    | succ k =>
      have hh : (List.replicate j false ++ [true] ++ xs).IsPrefix
          (List.replicate k false ++ [true] ++ ys) := by
        simpa [List.replicate_succ] using h
      exact congrArg Nat.succ (ih k hh)

theorem header_comparability (u v xs ys : List Bool)
    (h : (u++xs).IsPrefix (v++ys)) : u.IsPrefix v ∨ v.IsPrefix u := by
  have hu : u.IsPrefix (v++ys) := List.IsPrefix.trans ⟨xs,rfl⟩ h
  have hv : v.IsPrefix (v++ys) := ⟨ys,rfl⟩
  exact List.prefix_or_prefix_of_prefix hu hv

theorem split_weight (a e : Nat) (h : e ≤ a) :
    2^e * 2^(a-e) = 2^a := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem midpoint_containment (l r x y : Nat)
    (hxy : x ≤ y) (hx : 2*x ≤ l+r) (hy : l+r ≤ 2*y)
    (hw : 2*(y-x) ≤ r-l) (hlr : l ≤ r) : l ≤ x ∧ y ≤ r := by omega

#print axioms band_collision
#print axioms header_comparability
#print axioms split_weight
#print axioms midpoint_containment
end TypePressure23
