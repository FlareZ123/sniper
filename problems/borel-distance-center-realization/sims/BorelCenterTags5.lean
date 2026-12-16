import Std

namespace BorelCenterTags5

abbrev W := Nat → Rat
abbrev Pt := W × Rat

def basis (i : Nat) : W := fun j => if j = i then 1 else 0

def nonneg (w : W) : Prop := ∀ j, 0 ≤ w j

def mixed (w : W) : Prop := ∃ i j : Nat, i ≠ j ∧ 0 < w i ∧ 0 < w j

def avgW (u v : W) : W := fun i => (u i + v i)/2

def avg (x y : Pt) : Pt := (avgW x.1 y.1, (x.2+y.2)/2)

def hole (d : Nat → Rat) (x : Pt) : Prop :=
  nonneg x.1 ∧ (mixed x.1 ∨ ∃ i, x.1 = basis i ∧ (x.2 = d i ∨ x.2 = -d i))

theorem basis_nonneg (i : Nat) : nonneg (basis i) := by
  intro j
  simp [basis]
  split <;> decide

theorem basis_not_mixed (i : Nat) : ¬ mixed (basis i) := by
  rintro ⟨j,k,hjk,hj,hk⟩
  have hj' : j = i := by
    by_cases hn : j = i
    · exact hn
    · simp [basis,hn] at hj
  have hk' : k = i := by
    by_cases hn : k = i
    · exact hn
    · simp [basis,hn] at hk
  omega

theorem basis_inj {i j : Nat} (h : basis i = basis j) : i=j := by
  have hh := congrFun h i
  by_cases hne : i = j
  · exact hne
  · simp [basis,hne] at hh

theorem avg_nonneg {u v : W} (hu : nonneg u) (hv : nonneg v) : nonneg (avgW u v) := by
  intro i
  have h1 := hu i
  have h2 := hv i
  unfold avgW
  grind

theorem mixed_left {u v : W} (hu : mixed u) (hv : nonneg v) : mixed (avgW u v) := by
  obtain ⟨i,j,hij,hi,hj⟩ := hu
  have hvi := hv i
  have hvj := hv j
  exact ⟨i,j,hij,by unfold avgW; grind,by unfold avgW; grind⟩

theorem mixed_right {u v : W} (hu : nonneg u) (hv : mixed v) : mixed (avgW u v) := by
  obtain ⟨i,j,hij,hi,hj⟩ := hv
  have hui := hu i
  have huj := hu j
  exact ⟨i,j,hij,by unfold avgW; grind,by unfold avgW; grind⟩

theorem mixed_distinct_basis {i j : Nat} (h : i ≠ j) : mixed (avgW (basis i) (basis j)) := by
  refine ⟨i,j,h,?_,?_⟩ <;> simp [avgW,basis,h,Ne.symm h] <;> grind

theorem avg_same_basis (i : Nat) : avgW (basis i) (basis i) = basis i := by
  funext j
  unfold avgW
  grind

theorem endpoints_holes (d : Nat → Rat) (i : Nat) :
    hole d (basis i,d i) ∧ hole d (basis i,-d i) := by
  exact ⟨⟨basis_nonneg i,Or.inr ⟨i,rfl,Or.inl rfl⟩⟩,
         ⟨basis_nonneg i,Or.inr ⟨i,rfl,Or.inr rfl⟩⟩⟩

theorem anchor_not_hole (d : Nat → Rat) (i : Nat) (hd : 0 < d i) :
    ¬ hole d (basis i,0) := by
  rintro ⟨_,hm | ⟨j,hj,hz⟩⟩
  · exact basis_not_mixed i hm
  · have he : i=j := basis_inj hj
    subst j
    grind

/-- In the free tag-coordinate model, the ONLY midpoint failures of
    the mixed-tag hull are opposite endpoints at the same tag. -/
theorem only_same_tag_failure (d : Nat → Rat) (x y : Pt)
    (hx : hole d x) (hy : hole d y) (hn : ¬ hole d (avg x y)) :
    ∃ i, x.1 = basis i ∧ y.1 = basis i ∧
      ((x.2=d i ∧ y.2= -d i) ∨ (x.2= -d i ∧ y.2=d i)) := by
  have ha := avg_nonneg hx.1 hy.1
  rcases hx.2 with hm | ⟨i,hi,hxi⟩
  · exact False.elim (hn ⟨ha,Or.inl (mixed_left hm hy.1)⟩)
  rcases hy.2 with hm | ⟨j,hj,hyj⟩
  · exact False.elim (hn ⟨ha,Or.inl (mixed_right hx.1 hm)⟩)
  by_cases hij : i=j
  · subst j
    have hb : (avg x y).1 = basis i := by
      change avgW x.1 y.1 = basis i
      rw [hi,hj,avg_same_basis]
    refine ⟨i,hi,hj,?_⟩
    rcases hxi with hp | hm <;> rcases hyj with hp' | hm'
    · have hval : (avg x y).2 = d i := by unfold avg; grind
      exact False.elim (hn ⟨ha,Or.inr ⟨i,hb,Or.inl hval⟩⟩)
    · exact Or.inl ⟨hp,hm'⟩
    · exact Or.inr ⟨hm,hp'⟩
    · have hval : (avg x y).2 = -d i := by unfold avg; grind
      exact False.elim (hn ⟨ha,Or.inr ⟨i,hb,Or.inr hval⟩⟩)
  · have hm : mixed (avg x y).1 := by
      change mixed (avgW x.1 y.1)
      rw [hi,hj]
      exact mixed_distinct_basis hij
    exact False.elim (hn ⟨ha,Or.inl hm⟩)

/-- Absolute half-separation is exactly the missing distance. -/
theorem missing_offset (d : Nat → Rat) (x y : Pt)
    (hx : hole d x) (hy : hole d y) (hn : ¬ hole d (avg x y)) :
    ∃ i, x.1 = y.1 ∧ ((y.2-x.2)/2 = d i ∨ (y.2-x.2)/2 = -d i) := by
  obtain ⟨i,hi,hj,h⟩ := only_same_tag_failure d x y hx hy hn
  refine ⟨i,hi.trans hj.symm,?_⟩
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · right; grind
  · left; grind

/-- A nonzero quotient distance reaching a tag from zero cannot also
    connect a different tag to zero or any single tag. -/
theorem distinct_tag_not_neighbor (i j k : Nat) (hij : i ≠ j)
    (s : Rat) (hs : s=1 ∨ s= -1) :
    (fun n => basis i n + s * basis j n) ≠ basis k := by
  intro h
  have h1 := congrFun h i
  have h2 := congrFun h j
  have hi : basis k i = 1 := by
    simp [basis,hij] at h1
    unfold basis
    grind
  have hk : i=k := by
    by_cases hn : i=k
    · exact hn
    · simp [basis,hn] at hi
  subst k
  simp [basis,Ne.symm hij] at h2
  rcases hs with hp | hm <;> grind

theorem distinct_tag_not_zero (i j : Nat) (hij : i ≠ j) (s : Rat) :
    (fun n => basis i n + s * basis j n) ≠ (fun _ => 0) := by
  intro h
  have h1 := congrFun h i
  simp [basis,hij] at h1
  grind

end BorelCenterTags5

#print axioms BorelCenterTags5.basis_not_mixed
#print axioms BorelCenterTags5.mixed_left
#print axioms BorelCenterTags5.mixed_right
#print axioms BorelCenterTags5.mixed_distinct_basis
#print axioms BorelCenterTags5.anchor_not_hole
#print axioms BorelCenterTags5.endpoints_holes
#print axioms BorelCenterTags5.only_same_tag_failure
#print axioms BorelCenterTags5.missing_offset
#print axioms BorelCenterTags5.distinct_tag_not_neighbor
#print axioms BorelCenterTags5.distinct_tag_not_zero
