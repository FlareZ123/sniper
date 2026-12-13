import Std

namespace PlanarApprox75

-- A threshold times the number of entries above it is bounded by the sum.
theorem filter_sum_bound (xs : List Nat) (p : Nat → Bool) (R : Nat)
    (hp : ∀ x, p x = true → R ≤ x) :
    R * (xs.filter p).length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases h : p x with
    | false =>
      simp [h, List.sum_cons]
      omega
    | true =>
      have hx := hp x h
      simp [h, List.sum_cons, Nat.mul_succ]
      omega

-- Partial load capacity 2R: at most 2q suffixes can be prohibited.
theorem partial_forbidden (loads : List Nat) (q R delta : Nat)
    (hR : 0 < R) (hd : delta ≤ R) (hs : loads.sum ≤ R*(2*q)) :
    (loads.filter (fun x => decide (2*R < x+delta))).length ≤ 2*q := by
  have hb := filter_sum_bound loads (fun x => decide (2*R < x+delta)) R (by
    intro x hx
    simp at hx
    omega)
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans hb hs) hR

-- Final load capacity one: an increment of one forbids <=2q choices.
theorem final_forbidden (loads : List Nat) (q : Nat) (hs : loads.sum ≤ 2*q) :
    (loads.filter (fun x => decide (0 < x))).length ≤ 2*q := by
  have hb := filter_sum_bound loads (fun x => decide (0 < x)) 1 (by
    intro x hx
    simp at hx
    omega)
  simp at hb
  exact Nat.le_trans hb hs

theorem flatten_length_bound {A : Type} (fs : List (List A)) (k : Nat)
    (h : ∀ f ∈ fs, f.length ≤ k) : fs.flatten.length ≤ k*fs.length := by
  induction fs with
  | nil => simp
  | cons f fs ih =>
    have hf := h f (by simp)
    have ht : ∀ f ∈ fs, f.length ≤ k := by
      intro g hg
      exact h g (by simp [hg])
    have hi := ih ht
    simp only [List.flatten_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

-- Union bound / pigeonhole: a common permissible suffix exists.
theorem palette_choice {A : Type} (palette : List A) (fs : List (List A)) (k : Nat)
    (hn : palette.Nodup) (h : ∀ f ∈ fs, f.length ≤ k)
    (hl : k*fs.length < palette.length) :
    ∃ x ∈ palette, ∀ f ∈ fs, x ∉ f := by
  classical
  apply Classical.byContradiction
  intro hbad
  have hsub : palette ⊆ fs.flatten := by
    intro x hx
    have hnall : ¬ ∀ f ∈ fs, x ∉ f := fun hall => hbad ⟨x,hx,hall⟩
    obtain ⟨f,hf⟩ := Classical.not_forall.mp hnall
    obtain ⟨hmem, hnot⟩ := not_imp.mp hf
    exact List.mem_flatten.mpr ⟨f,hmem,Classical.not_not.mp hnot⟩
  have h1 := hn.length_le_of_subset hsub
  have h2 := flatten_length_bound fs k h
  omega

-- Unique base coordinate forces every matching representative to have the
-- same refined color when the full signature sets agree.
theorem canonical_match {A B C : Type} (N M : List A) (f : A → B × C)
    (x y : A) (_hx : x ∈ N) (hy : y ∈ M)
    (hunique : ∀ z ∈ N, (f z).1 = (f x).1 → z = x)
    (hbase : (f y).1 = (f x).1)
    (himg : ∀ a, a ∈ M.map f ↔ a ∈ N.map f) : f y = f x := by
  have hyf : f y ∈ M.map f := List.mem_map.mpr ⟨y,hy,rfl⟩
  obtain ⟨z,hz,hzf⟩ := List.mem_map.mp ((himg (f y)).mp hyf)
  have hb : (f z).1 = (f x).1 := by rw [hzf, hbase]
  rw [hunique z hz hb] at hzf
  exact hzf.symm

theorem low_degree_count (n l degsum : Nat) (hl : l ≤ n)
    (h1 : 7*(n-l) ≤ degsum) (h2 : degsum ≤ 6*n) : n ≤ 7*l := by omega

#print axioms filter_sum_bound
#print axioms partial_forbidden
#print axioms final_forbidden
#print axioms flatten_length_bound
#print axioms palette_choice
#print axioms canonical_match
#print axioms low_degree_count
end PlanarApprox75
