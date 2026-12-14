import Std
open Lean.Grind Std
namespace EveryCube3

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

def sqSum : List R → R
| [] => 0
| x::xs => x*x + sqSum xs

def linSum : List R → R
| [] => 0
| x::xs => x + linSum xs

def AllZero (xs : List R) : Prop := ∀ z ∈ xs, z=0
def AllLattice (xs : List R) : Prop := ∀ z ∈ xs, z=0 ∨ z=1 ∨ z= -1
def SingleUnit : List R → Prop
| [] => False
| x::xs => ((x=1 ∨ x= -1) ∧ AllZero xs) ∨ (x=0 ∧ SingleUnit xs)

theorem square_nonneg (x : R) : 0≤x*x := by
  by_cases hx : 0≤x
  · exact OrderedRing.mul_nonneg hx hx
  · have hn : x≤0 := by grind
    exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos hn hn

theorem sqSum_nonneg (xs : List R) : 0 ≤ sqSum xs := by
  induction xs with
  | nil => simp [sqSum]
  | cons x xs ih =>
    have hx : 0 ≤ x*x := square_nonneg x
    simp only [sqSum]
    grind

theorem sqSum_zero_all (xs : List R) (h : sqSum xs=0) : AllZero xs := by
  induction xs with
  | nil => simp [AllZero]
  | cons x xs ih =>
    have htail := sqSum_nonneg xs
    have hx2 : 0 ≤ x*x := square_nonneg x
    have hh : x*x+sqSum xs=0 := h
    have hx : x=0 := by grind
    have hxs : sqSum xs=0 := by grind
    have hz := ih hxs
    intro z hzmem
    simp only [List.mem_cons] at hzmem
    rcases hzmem with rfl | hzmem
    · exact hx
    · exact hz z hzmem

theorem lattice_sum_le_one (xs : List R) (hl : AllLattice xs) (hs : sqSum xs≤1) :
    (sqSum xs=0 ∧ AllZero xs) ∨ (sqSum xs=1 ∧ SingleUnit xs) := by
  induction xs with
  | nil =>
    left
    exact ⟨rfl, by simp [AllZero]⟩
  | cons x xs ih =>
    have hx := hl x (by simp)
    have htail : AllLattice xs := by
      intro z hz; exact hl z (by simp [hz])
    have hnn := sqSum_nonneg xs
    change x*x+sqSum xs≤1 at hs
    rcases hx with hz | hp | hm
    · have hxs : sqSum xs≤1 := by grind
      rcases ih htail hxs with ⟨hs0,hz0⟩ | ⟨hs1,hz1⟩
      · left
        constructor
        · simp [sqSum,hz,hs0]; grind
        · intro z hzmem
          simp only [List.mem_cons] at hzmem
          rcases hzmem with rfl | hzmem
          · exact hz
          · exact hz0 z hzmem
      · right
        constructor
        · simp [sqSum,hz,hs1]; grind
        · exact Or.inr ⟨hz,hz1⟩
    · have hx2 : x*x=1 := by grind
      have hxs : sqSum xs=0 := by grind
      right
      constructor
      · simp [sqSum,hp,hxs]; grind
      · exact Or.inl ⟨Or.inl hp,sqSum_zero_all xs hxs⟩
    · have hx2 : x*x=1 := by grind
      have hxs : sqSum xs=0 := by grind
      right
      constructor
      · simp [sqSum,hm,hxs]; grind
      · exact Or.inl ⟨Or.inr hm,sqSum_zero_all xs hxs⟩

theorem axis_if_all_but_one (y : R) (xs : List R) (hl : AllLattice xs)
    (hn : y*y+sqSum xs=1) : SingleUnit (y::xs) := by
  have hy : 0 ≤ y*y := square_nonneg y
  have hxs : sqSum xs≤1 := by grind
  rcases lattice_sum_le_one xs hl hxs with ⟨h0,hz⟩ | ⟨h1,hu⟩
  · have hy1 : y*y=1 := by grind
    have he : (y-1)*(y+1)=0 := by grind
    have hs : y=1 ∨ y= -1 := by grind
    exact Or.inl ⟨hs,hz⟩
  · have hy0 : y=0 := by grind
    exact Or.inr ⟨hy0,hu⟩

theorem linSum_nonneg (xs : List R) (h : ∀ z ∈ xs, 0≤z) : 0 ≤ linSum xs := by
  induction xs with
  | nil => simp [linSum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ z ∈ xs, 0≤z := by intro z hz; exact h z (by simp [hz])
    have hi := ih hxs
    simp only [linSum]
    grind

theorem square_linSum_ge (xs : List R) (h : ∀ z ∈ xs, 0≤z) :
    sqSum xs ≤ linSum xs*linSum xs := by
  induction xs with
  | nil => simp [sqSum,linSum]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ z ∈ xs, 0≤z := by intro z hz; exact h z (by simp [hz])
    have hs := linSum_nonneg xs hxs
    have hi := ih hxs
    have hp := OrderedRing.mul_nonneg hx hs
    simp only [sqSum,linSum]
    grind

theorem unit_l1_ge_one (xs : List R) (h : ∀ z ∈ xs, 0≤z) (hn : sqSum xs=1) :
    1 ≤ linSum xs := by
  have hs := linSum_nonneg xs h
  have hsq := square_linSum_ge xs h
  apply Classical.byContradiction
  intro hlt
  have hp : 0 < (1-linSum xs)*(1+linSum xs) := by
    apply OrderedRing.mul_pos <;> grind
  grind

theorem inward_corner_strict (c t : R) (hc : 0<c) (ht : 0<t) :
    (c-t)*(c-t) < (c+t)*(c+t) := by
  have hp := OrderedRing.mul_pos hc ht
  grind

theorem inward_corner_negative (c t : R) (hc : c<0) (ht : 0<t) :
    (c+t)*(c+t) < (c-t)*(c-t) := by
  have hcn : 0 < -c := by grind
  have hp := OrderedRing.mul_pos hcn ht
  grind

theorem axial_projection_quadratic (u rest : R) (hu : 0≤u) (hr : 0≤rest)
    (hn : u*u+rest=1) : 0≤1-u ∧ 1-u≤rest := by
  have hpos : 0≤u*u := square_nonneg u
  have hu1 : u≤1 := by
    apply Classical.byContradiction
    intro hlt
    have hp : 0<(u-1)*(u+1) := by apply OrderedRing.mul_pos <;> grind
    grind
  have hp := OrderedRing.mul_nonneg hu (show 0≤1-u by grind)
  grind

#print axioms sqSum_nonneg
#print axioms sqSum_zero_all
#print axioms lattice_sum_le_one
#print axioms axis_if_all_but_one
#print axioms linSum_nonneg
#print axioms square_linSum_ge
#print axioms unit_l1_ge_one
#print axioms inward_corner_strict
#print axioms inward_corner_negative
#print axioms axial_projection_quadratic
end EveryCube3
