import Std

namespace ModularCenter5

/-- The arithmetic content of the phase test: no half-integer tube of
    radius <= 1/16 contains zero. -/
theorem half_integer_nonzero (m : Int) (e : Rat)
    (hl : -(1/16 : Rat) <= e) (hu : e <= 1/16) :
    (m : Rat) + 1/2 + e ≠ 0 := by
  by_cases hm : 0 <= m
  · have hc : (0 : Rat) <= (m : Rat) := by exact_mod_cast hm
    grind
  · have hm' : m <= -1 := by omega
    have hc' : (m : Rat) <= ((-1 : Int) : Rat) := Rat.intCast_le_intCast.mpr hm'
    have hc : (m : Rat) <= (-1 : Rat) := by simpa using hc'
    grind

/-- Modular exclusion for the entire (already summed) linear expression. -/
theorem phase_excludes_zero (q S e : Rat) (m : Int)
    (h : q*S = (m : Rat)+1/2+e)
    (hl : -(1/16 : Rat) <= e) (hu : e <= 1/16) : S ≠ 0 := by
  intro hs
  have hn := half_integer_nonzero m e hl hu
  apply hn
  grind

/-- Exact rational nearest-integer choice; in the analytic proof the
    identical ordered-real floor inequalities are used. -/
theorem nearest_integer (u : Rat) :
    ∃ m : Int, -(1/2 : Rat) <= u - (m : Rat) ∧ u - (m : Rat) <= 1/2 := by
  let m := (u+1/2).floor
  have h1 := Rat.floor_le (u+1/2)
  have h2 := Rat.lt_floor_add_one (u+1/2)
  rw [Rat.intCast_add] at h2
  refine ⟨m, ?_, ?_⟩ <;> dsimp [m] <;> grind

/-- Given the two phase errors bounded by eps/2, the final error is
    bounded by eps. This is the scalar perturbation step. -/
theorem phase_perturbation (z e eps : Rat)
    (hzl : -eps/2 <= z) (hzu : z <= eps/2)
    (hel : -eps/2 <= e) (heu : e <= eps/2) :
    -eps <= z+e ∧ z+e <= eps := by grind

/-- Uniform interval nesting in the continuous construction. -/
theorem interval_nesting (p0 p1 r s y : Rat)
    (hpl : p0-r/2 <= p1) (hpu : p1 <= p0+r/2)
    (hs : s <= r/4) (hr : 0 <= r)
    (hyl : p1-s <= y) (hyu : y <= p1+s) :
    p0-r <= y ∧ y <= p0+r := by grind

/-- Finite error budgets, with no bound on the number of terms. -/
theorem sum_error_bounds (l : List Rat) (eps : Rat)
    (h : ∀ x ∈ l, -eps <= x ∧ x <= eps) :
    -(l.length : Rat)*eps <= l.sum ∧ l.sum <= (l.length : Rat)*eps := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ l, -eps <= x ∧ x <= eps := by
      intro x hx
      exact h x (by simp [hx])
    have hb := ih ht
    simp only [List.length_cons, List.sum_cons, Rat.natCast_add, Rat.natCast_ofNat]
    grind

/-- Positive tag coefficients sum to a positive number. -/
theorem sum_nonneg (l : List Rat) (h : ∀ x ∈ l, 0 <= x) : 0 <= l.sum := by
  induction l with
  | nil => decide
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ l, 0 <= x := by intro x hx; exact h x (by simp [hx])
    have hb := ih ht
    simp only [List.sum_cons]
    grind

theorem sum_pos (l : List Rat) (hne : l ≠ []) (h : ∀ x ∈ l, 0 < x) : 0 < l.sum := by
  cases l with
  | nil => contradiction
  | cons a l =>
    have ha := h a (by simp)
    have hb := sum_nonneg l (by intro x hx; exact Rat.le_of_lt (h x (by simp [hx])))
    simp only [List.sum_cons]
    grind

/-- A tag in a mixed convex combination has total weight < 1.
    The list decomposition explicitly accounts for every other tag. -/
theorem mixed_weight_lt_one (pre post : List Rat) (c : Rat)
    (hpos : ∀ x ∈ pre ++ c::post, 0 < x)
    (hmixed : pre ++ post ≠ [])
    (hsum : (pre ++ c::post).sum = 1) : c < 1 := by
  have hp : ∀ x ∈ pre ++ post, 0 < x := by
    intro x hx
    apply hpos x
    rw [List.mem_append] at hx ⊢
    rcases hx with hp | hp
    · exact Or.inl hp
    · exact Or.inr (by simp [hp])
  have hrest := sum_pos (pre++post) hmixed hp
  rw [List.sum_append] at hrest hsum
  simp only [List.sum_cons] at hsum
  grind

/-- Subtracting an anchor gives a nonzero coefficient at its own tag. -/
theorem anchor_coefficient_nonzero (pre post : List Rat) (c : Rat)
    (hpos : ∀ x ∈ pre ++ c::post, 0 < x)
    (hmixed : pre ++ post ≠ [])
    (hsum : (pre ++ c::post).sum = 1) : c-1 ≠ 0 := by
  have h := mixed_weight_lt_one pre post c hpos hmixed hsum
  grind

/-- Rational coefficient interval preservation for a filled invalid tag. -/
theorem filled_segment_midpoint (d u v : Rat)
    (hul : -d <= u) (huu : u <= d)
    (hvl : -d <= v) (hvu : v <= d) :
    -d <= (u+v)/2 ∧ (u+v)/2 <= d := by grind

/-- Generic coordinate model; the analytic argument provides the actual
    real evaluation, and the nonzero-coefficient lemma above excludes
    all mixed representations of an anchor. -/
abbrev W (α : Type) := α → Rat
abbrev Pt (α : Type) := W α × Rat

def basis {α : Type} [DecidableEq α] (i : α) : W α := fun j => if j=i then 1 else 0

def nonneg {α : Type} (w : W α) : Prop := ∀ i, 0 <= w i

def mixed {α : Type} (w : W α) : Prop := ∃ i j, i ≠ j ∧ 0 < w i ∧ 0 < w j

def avgW {α : Type} (u v : W α) : W α := fun i => (u i+v i)/2

def avg {α : Type} (u v : Pt α) : Pt α := (avgW u.1 v.1,(u.2+v.2)/2)

def singleAllowed {α : Type} (valid : α → Prop) (d : α → Rat) (i : α) (z : Rat) : Prop :=
    (valid i ∧ (z=d i ∨ z= -d i)) ∨ (¬ valid i ∧ -d i <= z ∧ z <= d i)

def hole {α : Type} [DecidableEq α] (valid : α → Prop) (d : α → Rat) (x : Pt α) : Prop :=
    nonneg x.1 ∧ (mixed x.1 ∨ ∃ i, x.1 = basis i ∧ singleAllowed valid d i x.2)

theorem basis_nonneg {α : Type} [DecidableEq α] (i : α) : nonneg (basis i) := by
  intro j
  simp [basis]
  split <;> decide

theorem basis_not_mixed {α : Type} [DecidableEq α] (i : α) : ¬ mixed (basis i) := by
  rintro ⟨j,k,hjk,hj,hk⟩
  have hj' : j=i := by
    by_cases h : j=i
    · exact h
    · simp [basis,h] at hj
  have hk' : k=i := by
    by_cases h : k=i
    · exact h
    · simp [basis,h] at hk
  exact hjk (hj'.trans hk'.symm)

theorem basis_inj {α : Type} [DecidableEq α] {i j : α} (h : basis i = basis j) : i=j := by
  have hh := congrFun h i
  by_cases hne : i=j
  · exact hne
  · simp [basis,hne] at hh

theorem avg_nonneg {α : Type} {u v : W α} (hu : nonneg u) (hv : nonneg v) : nonneg (avgW u v) := by
  intro i
  have h1 := hu i
  have h2 := hv i
  unfold avgW
  grind

theorem mixed_left {α : Type} {u v : W α} (hu : mixed u) (hv : nonneg v) : mixed (avgW u v) := by
  obtain ⟨i,j,hij,hi,hj⟩ := hu
  have hvi := hv i
  have hvj := hv j
  exact ⟨i,j,hij,by unfold avgW; grind,by unfold avgW; grind⟩

theorem mixed_right {α : Type} {u v : W α} (hu : nonneg u) (hv : mixed v) : mixed (avgW u v) := by
  obtain ⟨i,j,hij,hi,hj⟩ := hv
  have hui := hu i
  have huj := hu j
  exact ⟨i,j,hij,by unfold avgW; grind,by unfold avgW; grind⟩

theorem mixed_distinct_basis {α : Type} [DecidableEq α] {i j : α} (h : i ≠ j) : mixed (avgW (basis i) (basis j)) := by
  refine ⟨i,j,h,?_,?_⟩ <;> simp [avgW,basis,h,Ne.symm h] <;> grind

theorem avg_same_basis {α : Type} [DecidableEq α] (i : α) : avgW (basis i) (basis i) = basis i := by
  funext j
  unfold avgW
  grind

theorem valid_anchor_excluded {α : Type} [DecidableEq α] (valid : α → Prop)
    (d : α → Rat) (i : α) (hv : valid i) (hd : 0 < d i) : ¬ hole valid d (basis i,0) := by
  rintro ⟨_,hm | ⟨j,hj,hz⟩⟩
  · exact basis_not_mixed i hm
  · have he : i=j := basis_inj hj
    subst j
    rcases hz with ⟨_,hz⟩ | ⟨hn,_,_⟩
    · rcases hz with hz | hz <;> grind
    · exact hn hv

theorem valid_endpoints {α : Type} [DecidableEq α] (valid : α → Prop)
    (d : α → Rat) (i : α) (hv : valid i) :
    hole valid d (basis i,d i) ∧ hole valid d (basis i,-d i) := by
  exact ⟨⟨basis_nonneg i,Or.inr ⟨i,rfl,Or.inl ⟨hv,Or.inl rfl⟩⟩⟩,
         ⟨basis_nonneg i,Or.inr ⟨i,rfl,Or.inl ⟨hv,Or.inr rfl⟩⟩⟩⟩

/-- Filled invalid tags cannot produce a midpoint failure; mixed supports
    cannot either. The only possible failure is a valid opposite pair. -/
theorem only_valid_opposite_failure {α : Type} [DecidableEq α]
    (valid : α → Prop) (d : α → Rat) (x y : Pt α)
    (hx : hole valid d x) (hy : hole valid d y)
    (hn : ¬ hole valid d (avg x y)) :
    ∃ i, valid i ∧ x.1=basis i ∧ y.1=basis i ∧
       ((x.2=d i ∧ y.2= -d i) ∨ (x.2= -d i ∧ y.2=d i)) := by
  have ha := avg_nonneg hx.1 hy.1
  rcases hx.2 with hm | ⟨i,hi,hxi⟩
  · exact False.elim (hn ⟨ha,Or.inl (mixed_left hm hy.1)⟩)
  rcases hy.2 with hm | ⟨j,hj,hyj⟩
  · exact False.elim (hn ⟨ha,Or.inl (mixed_right hx.1 hm)⟩)
  by_cases hij : i=j
  · subst j
    have hb : (avg x y).1=basis i := by
      change avgW x.1 y.1 = basis i
      rw [hi,hj,avg_same_basis]
    rcases hxi with ⟨hvi,hxi⟩ | ⟨hvi,hxl,hxu⟩
    · rcases hyj with ⟨_,hyj⟩ | ⟨hvn,_,_⟩
      · refine ⟨i,hvi,hi,hj,?_⟩
        rcases hxi with hxp | hxm <;> rcases hyj with hyp | hym
        · have hz : (avg x y).2=d i := by unfold avg; grind
          exact False.elim (hn ⟨ha,Or.inr ⟨i,hb,Or.inl ⟨hvi,Or.inl hz⟩⟩⟩)
        · exact Or.inl ⟨hxp,hym⟩
        · exact Or.inr ⟨hxm,hyp⟩
        · have hz : (avg x y).2= -d i := by unfold avg; grind
          exact False.elim (hn ⟨ha,Or.inr ⟨i,hb,Or.inl ⟨hvi,Or.inr hz⟩⟩⟩)
      · exact False.elim (hvn hvi)
    · rcases hyj with ⟨hvp,_⟩ | ⟨_,hyl,hyu⟩
      · exact False.elim (hvi hvp)
      · have hz := filled_segment_midpoint (d i) x.2 y.2 hxl hxu hyl hyu
        exact False.elim (hn ⟨ha,Or.inr ⟨i,hb,Or.inr ⟨hvi,hz.1,hz.2⟩⟩⟩)
  · have hm : mixed (avg x y).1 := by
      change mixed (avgW x.1 y.1)
      rw [hi,hj]
      exact mixed_distinct_basis hij
    exact False.elim (hn ⟨ha,Or.inl hm⟩)

theorem valid_missing_offset {α : Type} [DecidableEq α]
    (valid : α → Prop) (d : α → Rat) (x y : Pt α)
    (hx : hole valid d x) (hy : hole valid d y)
    (hn : ¬ hole valid d (avg x y)) :
    ∃ i, valid i ∧ x.1=y.1 ∧ ((y.2-x.2)/2=d i ∨ (y.2-x.2)/2= -d i) := by
  obtain ⟨i,hv,hi,hj,h⟩ := only_valid_opposite_failure valid d x y hx hy hn
  refine ⟨i,hv,hi.trans hj.symm,?_⟩
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · right; grind
  · left; grind

end ModularCenter5

#print axioms ModularCenter5.half_integer_nonzero
#print axioms ModularCenter5.phase_excludes_zero
#print axioms ModularCenter5.nearest_integer
#print axioms ModularCenter5.phase_perturbation
#print axioms ModularCenter5.interval_nesting
#print axioms ModularCenter5.sum_error_bounds
#print axioms ModularCenter5.mixed_weight_lt_one
#print axioms ModularCenter5.anchor_coefficient_nonzero
#print axioms ModularCenter5.filled_segment_midpoint
#print axioms ModularCenter5.valid_anchor_excluded
#print axioms ModularCenter5.valid_endpoints
#print axioms ModularCenter5.only_valid_opposite_failure
#print axioms ModularCenter5.valid_missing_offset
