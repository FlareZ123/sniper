import Std

namespace SmallTorsion50

/-- The counting argument for a minimal rationally independent, mod-p
 dependent family of triangle boundaries on at most six vertices. -/
theorem minimal_triangle_counts (v e t : Nat)
    (hv : 2 ≤ v) (hv6 : v ≤ 6) (he : e ≤ v*(v-1)/2)
    (hdeg : 2*e ≤ 3*t) (hrank : t+v ≤ e+1) :
    v = 6 ∧ e = 15 ∧ t = 10 := by
  have hcase : v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 := by omega
  rcases hcase with h|h|h|h|h <;> subst v <;> simp at he <;> omega

/-- Every independent set of C5 misses one of the five complement-of-diagonal
triangles.  Stated as the impossibility of covering all these triangles. -/
theorem cycle_cover_impossible (a b c d e : Prop)
    (ab : ¬(a ∧ b)) (bc : ¬(b ∧ c)) (cd : ¬(c ∧ d))
    (de : ¬(d ∧ e)) (ea : ¬(e ∧ a))
    (bde : b ∨ d ∨ e) (bce : b ∨ c ∨ e)
    (ace : a ∨ c ∨ e) (acd : a ∨ c ∨ d) (abd : a ∨ b ∨ d) : False := by
  classical
  by_cases ha : a <;> by_cases hb : b <;> by_cases hc : c <;>
    by_cases hd : d <;> by_cases he : e <;> simp_all

/-- Distribute multiplication across a sum, with no restriction on list length. -/
theorem sum_map_mul (j : Nat) (xs : List Nat) :
    (xs.map (fun x => j*x)).sum = j*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem sum_bound_lt (s : Nat) (xs : List Nat) (hne : xs ≠ [])
    (h : ∀ x ∈ xs, x < s) : xs.sum < xs.length*s := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    have hx : x < s := h x (by simp)
    have ht : ∀ y ∈ xs, y < s := fun y hy => h y (by simp [hy])
    cases xs with
    | nil => simpa using hx
    | cons y ys =>
      have hsum := ih (by simp) ht
      simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul] at *
      omega

theorem sum_bound_ge (s : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, s ≤ x) : xs.length*s ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : s ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, s ≤ y := fun y hy => h y (by simp [hy])
    have hh := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- A nonempty factorization of length j has a generator at or above its mean. -/
theorem short_has_high (s j : Nat) (xs : List Nat)
    (hs : xs.sum = s) (hl : xs.length = j) (hj : 0 < j) :
    ∃ x ∈ xs, s ≤ j*x := by
  classical
  apply Classical.byContradiction
  intro hn
  have hne : xs.map (fun x => j*x) ≠ [] := by
    intro h
    have hh := congrArg List.length h
    simp [hl] at hh
    omega
  have hh : ∀ y ∈ xs.map (fun x => j*x), y < s := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    by_cases h : s ≤ j*x
    · exact False.elim (hn ⟨x,hx,h⟩)
    · omega
  have hlt := sum_bound_lt s (xs.map (fun x => j*x)) hne hh
  rw [sum_map_mul, hs, List.length_map, hl] at hlt
  omega

/-- A longer factorization has a generator strictly below the short mean. -/
theorem long_has_low (s j : Nat) (xs : List Nat)
    (hs : xs.sum = s) (hl : j < xs.length) (hpos : 0 < s) :
    ∃ x ∈ xs, j*x < s := by
  classical
  apply Classical.byContradiction
  intro hn
  have hh : ∀ y ∈ xs.map (fun x => j*x), s ≤ y := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    by_cases h : j*x < s
    · exact False.elim (hn ⟨x,hx,h⟩)
    · omega
  have hge := sum_bound_ge s (xs.map (fun x => j*x)) hh
  rw [sum_map_mul, hs, List.length_map] at hge
  have hlt : j*s < xs.length*s := Nat.mul_lt_mul_of_pos_right hl hpos
  omega

/-- Only inclusion of the actual factors in the stated face is needed. -/
def Short (s j : Nat) (gs : List Nat) : Prop :=
  ∃ xs : List Nat, xs.sum = s ∧ xs.length = j ∧ ∀ x ∈ xs, x ∈ gs

def Long (s j : Nat) (gs : List Nat) : Prop :=
  ∃ xs : List Nat, xs.sum = s ∧ j < xs.length ∧ ∀ x ∈ xs, x ∈ gs

theorem short_face_high (s j : Nat) (gs : List Nat) (hj : 0 < j)
    (h : Short s j gs) : ∃ x ∈ gs, s ≤ j*x := by
  obtain ⟨xs, hs, hl, hsub⟩ := h
  obtain ⟨x, hx, hh⟩ := short_has_high s j xs hs hl hj
  exact ⟨x, hsub x hx, hh⟩

theorem long_face_low (s j : Nat) (gs : List Nat) (hs : 0 < s)
    (h : Long s j gs) : ∃ x ∈ gs, j*x < s := by
  obtain ⟨xs, hsum, hl, hsub⟩ := h
  obtain ⟨x, hx, hh⟩ := long_has_low s j xs hsum hl hs
  exact ⟨x, hsub x hx, hh⟩

theorem pair_not_both_high (s j x y : Nat) (hs : 0 < s)
    (h : Long s j [x,y]) : ¬(s ≤ j*x ∧ s ≤ j*y) := by
  obtain ⟨z, hz, hl⟩ := long_face_low s j [x,y] hs h
  simp at hz
  intro ⟨hx,hy⟩
  rcases hz with h|h <;> subst z <;> omega

theorem triple_has_high (s j x y z : Nat) (hj : 0 < j)
    (h : Short s j [x,y,z]) : s ≤ j*x ∨ s ≤ j*y ∨ s ≤ j*z := by
  obtain ⟨w, hw, hh⟩ := short_face_high s j [x,y,z] hj h
  simp at hw
  rcases hw with h|h|h <;> subst w <;> simp [hh]

/-- Mean obstruction to a six-vertex projective-plane complex with
 the sixth vertex the extra cone vertex of the tangent-cone formula. -/
theorem projective_plane_obstruction (s j a b c d e : Nat)
    (hs : 0 < s) (hj : 0 < j)
    (ab : Long s j [a,b]) (bc : Long s j [b,c]) (cd : Long s j [c,d])
    (de : Long s j [d,e]) (ea : Long s j [e,a])
    (bde : Short s j [b,d,e]) (bce : Short s j [b,c,e])
    (ace : Short s j [a,c,e]) (acd : Short s j [a,c,d])
    (abd : Short s j [a,b,d]) : False := by
  apply cycle_cover_impossible (s ≤ j*a) (s ≤ j*b) (s ≤ j*c) (s ≤ j*d) (s ≤ j*e)
  · exact pair_not_both_high s j a b hs ab
  · exact pair_not_both_high s j b c hs bc
  · exact pair_not_both_high s j c d hs cd
  · exact pair_not_both_high s j d e hs de
  · exact pair_not_both_high s j e a hs ea
  · exact triple_has_high s j b d e hj bde
  · exact triple_has_high s j b c e hj bce
  · exact triple_has_high s j a c e hj ace
  · exact triple_has_high s j a c d hj acd
  · exact triple_has_high s j a b d hj abd


/-- If all summands are at least s and one is strictly greater, then the
sum is strictly greater than s times the number of summands. -/
theorem sum_bound_strict_ge (s : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, s ≤ x) (hgt : ∃ x ∈ xs, s < x) :
    xs.length*s < xs.sum := by
  induction xs with
  | nil => simp at hgt
  | cons x xs ih =>
    have hx : s ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, s ≤ y := fun y hy => h y (by simp [hy])
    have hge := sum_bound_ge s xs ht
    obtain ⟨y, hy, hys⟩ := hgt
    simp only [List.mem_cons] at hy
    rcases hy with heq|hmem
    · subst y
      simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
      omega
    · have hlt := ih ht ⟨y, hmem, hys⟩
      simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
      omega

/-- For a short factorization with distinct generators in its support, at
least one factor is strictly below the mean. -/
theorem short_has_low_distinct (s j : Nat) (xs : List Nat)
    (hs : xs.sum = s) (hl : xs.length = j) (hj : 0 < j)
    (hd : ∃ x ∈ xs, ∃ y ∈ xs, x ≠ y) :
    ∃ x ∈ xs, j*x < s := by
  classical
  apply Classical.byContradiction
  intro hn
  have hge : ∀ x ∈ xs, s ≤ j*x := by
    intro x hx
    by_cases h : s ≤ j*x
    · exact h
    · exact False.elim (hn ⟨x,hx,by omega⟩)
  obtain ⟨x, hx, y, hy, hxy⟩ := hd
  have hxge := hge x hx
  have hyge := hge y hy
  have hneq : j*x ≠ j*y := by
    rcases Nat.lt_or_gt_of_ne hxy with hh|hh
    · exact Nat.ne_of_lt (Nat.mul_lt_mul_of_pos_left hh hj)
    · exact Nat.ne_of_gt (Nat.mul_lt_mul_of_pos_left hh hj)
  have hgt : s < j*x ∨ s < j*y := by omega
  have hgt' : ∃ u ∈ xs.map (fun x => j*x), s < u := by
    rcases hgt with h|h
    · exact ⟨j*x, List.mem_map.mpr ⟨x,hx,rfl⟩, h⟩
    · exact ⟨j*y, List.mem_map.mpr ⟨y,hy,rfl⟩, h⟩
  have hge' : ∀ u ∈ xs.map (fun x => j*x), s ≤ u := by
    intro u hu
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hu
    exact hge z hz
  have hh := sum_bound_strict_ge s (xs.map (fun x => j*x)) hge' hgt'
  rw [sum_map_mul, hs, List.length_map, hl] at hh
  omega

/-- The projective-plane triangulation is not weakly 2-colourable. -/
theorem projective_plane_no_coloring (v a b c d e : Prop)
    (h₁ : (v ∨ a ∨ b) ∧ ¬(v ∧ a ∧ b))
    (h₂ : (v ∨ b ∨ c) ∧ ¬(v ∧ b ∧ c))
    (h₃ : (v ∨ c ∨ d) ∧ ¬(v ∧ c ∧ d))
    (h₄ : (v ∨ d ∨ e) ∧ ¬(v ∧ d ∧ e))
    (h₅ : (v ∨ e ∨ a) ∧ ¬(v ∧ e ∧ a))
    (h₆ : (b ∨ d ∨ e) ∧ ¬(b ∧ d ∧ e))
    (h₇ : (b ∨ c ∨ e) ∧ ¬(b ∧ c ∧ e))
    (h₈ : (a ∨ c ∨ e) ∧ ¬(a ∧ c ∧ e))
    (h₉ : (a ∨ c ∨ d) ∧ ¬(a ∧ c ∧ d))
    (h₁₀ : (a ∨ b ∨ d) ∧ ¬(a ∧ b ∧ d)) : False := by
  classical
  by_cases hv : v <;> by_cases ha : a <;> by_cases hb : b <;>
    by_cases hc : c <;> by_cases hd : d <;> by_cases he : e <;> simp_all

#print axioms short_has_low_distinct
#print axioms projective_plane_no_coloring

#print axioms minimal_triangle_counts
#print axioms cycle_cover_impossible
#print axioms projective_plane_obstruction

end SmallTorsion50
