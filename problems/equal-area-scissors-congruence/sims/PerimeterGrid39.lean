import Std

/-! Independent rational coordinate certificate for the exact triangular-grid
refinement used in the equal-perimeter common dissection proof.
This is not a formalization of arbitrary real Euclidean polygons or WBG. -/
namespace PerimeterGrid39

/-- The rational standard simplex, scaled by a positive integer n. -/
def simplex (n : Int) (x y : Rat) : Prop :=
  0 ≤ x ∧ 0 ≤ y ∧ x+y ≤ (n : Rat)

/-- A lower grid triangle (up=false) or a half-turned triangle (up=true). -/
def valid (n i j : Int) (up : Bool) : Prop :=
  0 ≤ i ∧ 0 ≤ j ∧ i+j+(if up then 2 else 1) ≤ n

def contains (i j : Int) (up : Bool) (x y : Rat) : Prop :=
  (i : Rat) ≤ x ∧ x ≤ (i : Rat)+1 ∧
  (j : Rat) ≤ y ∧ y ≤ (j : Rat)+1 ∧
  (if up then (i : Rat)+(j : Rat)+1 ≤ x+y
         else x+y ≤ (i : Rat)+(j : Rat)+1)

def interior (i j : Int) (up : Bool) (x y : Rat) : Prop :=
  (i : Rat) < x ∧ x < (i : Rat)+1 ∧
  (j : Rat) < y ∧ y < (j : Rat)+1 ∧
  (if up then (i : Rat)+(j : Rat)+1 < x+y
         else x+y < (i : Rat)+(j : Rat)+1)

/-- Every valid cell is in the simplex, including its boundary. -/
theorem cell_subset (n i j : Int) (up : Bool) (x y : Rat)
    (hv : valid n i j up) (hc : contains i j up x y) : simplex n x y := by
  have hi : (0 : Rat) ≤ (i : Rat) := Rat.intCast_le_intCast.mpr hv.1
  have hj : (0 : Rat) ≤ (j : Rat) := Rat.intCast_le_intCast.mpr hv.2.1
  cases up
  · have h : ((i+j+1 : Int) : Rat) ≤ (n : Rat) := Rat.intCast_le_intCast.mpr hv.2.2
    simp only [Rat.intCast_add, Rat.intCast_one] at h
    simp [contains, simplex] at *
    grind
  · have h : ((i+j+2 : Int) : Rat) ≤ (n : Rat) := Rat.intCast_le_intCast.mpr hv.2.2
    simp only [Rat.intCast_add, Rat.intCast_ofNat] at h
    simp [contains, simplex] at *
    grind

/-- The cells cover all rational simplex points, including vertices and
    grid-line boundary points; no generic-position assumption is used. -/
theorem grid_cover (n : Int) (hn : 0 < n) (x y : Rat)
    (hs : simplex n x y) :
    ∃ i j : Int, ∃ up : Bool, valid n i j up ∧ contains i j up x y := by
  let i := x.floor
  let j := y.floor
  have hix : (i : Rat) ≤ x := Rat.floor_le x
  have hjy : (j : Rat) ≤ y := Rat.floor_le y
  have hix' : x < ((i+1 : Int) : Rat) := Rat.lt_floor_add_one x
  have hjy' : y < ((j+1 : Int) : Rat) := Rat.lt_floor_add_one y
  have hi : 0 ≤ i := by
    have h := hs.1
    by_cases hpos : 0 ≤ i
    · exact hpos
    · have hh : i+1 ≤ 0 := by omega
      have hhr : (((i+1 : Int) : Rat)) ≤ 0 := Rat.intCast_le_intCast.mpr hh
      grind
  have hj : 0 ≤ j := by
    have h := hs.2.1
    by_cases hpos : 0 ≤ j
    · exact hpos
    · have hh : j+1 ≤ 0 := by omega
      have hhr : (((j+1 : Int) : Rat)) ≤ 0 := Rat.intCast_le_intCast.mpr hh
      grind
  have hij : i+j ≤ n := by
    apply Rat.intCast_le_intCast.mp
    simp only [Rat.intCast_add]
    have h := hs.2.2
    grind
  have hix1 : x < (i : Rat)+1 := by simpa only [Rat.intCast_add, Rat.intCast_one] using hix'
  have hjy1 : y < (j : Rat)+1 := by simpa only [Rat.intCast_add, Rat.intCast_one] using hjy'
  by_cases heq : i+j=n
  · have hs' := hs.2.2
    have hr : (i : Rat)+(j : Rat) = (n : Rat) := by
      have hr := congrArg (fun z : Int => (z : Rat)) heq
      simpa only [Rat.intCast_add] using hr
    have hx : x = (i : Rat) := by grind
    have hy : y = (j : Rat) := by grind
    by_cases hip : 0 < i
    · refine ⟨i-1,j,false,?_,?_⟩
      · simp [valid]; omega
      · simp only [contains, Bool.false_eq_true, ite_false, Rat.intCast_sub, Rat.intCast_one]; grind
    · have hjp : 0 < j := by omega
      refine ⟨i,j-1,false,?_,?_⟩
      · simp [valid]; omega
      · simp only [contains, Bool.false_eq_true, ite_false, Rat.intCast_sub, Rat.intCast_one]; grind
  · have hlt : i+j+1 ≤ n := by omega
    by_cases hlow : x+y ≤ (i : Rat)+(j : Rat)+1
    · refine ⟨i,j,false,?_,?_⟩
      · simp [valid,hi,hj,hlt]
      · simp only [contains, Bool.false_eq_true, ite_false]; grind
    · have hupper : i+j+2 ≤ n := by
        by_cases hup : i+j+2 ≤ n
        · exact hup
        · have he : i+j+1=n := by omega
          have hcast := congrArg (fun z : Int => (z : Rat)) he
          have hr : (i : Rat)+(j : Rat)+1 = (n : Rat) := by
            simpa only [Rat.intCast_add, Rat.intCast_one] using hcast
          have h := hs.2.2
          grind
      refine ⟨i,j,true,?_,?_⟩
      · simp [valid,hi,hj,hupper]
      · simp only [contains, ite_true]; grind

/-- Strict interiors are pairwise disjoint. The indices are uniquely recovered
    from the unit coordinate strips, then orientation from the diagonal. -/
theorem interior_unique (i j k l : Int) (u v : Bool) (x y : Rat)
    (ha : interior i j u x y) (hb : interior k l v x y) :
    i=k ∧ j=l ∧ u=v := by
  have hi : i=k := by
    have hix := ha.1
    have hkx := hb.1
    have hix' := ha.2.1
    have hkx' := hb.2.1
    by_cases hne : i=k
    · exact hne
    · rcases Int.lt_or_gt_of_ne hne with hlt | hgt
      · have hh : i+1 ≤ k := by omega
        have hr : ((i+1 : Int) : Rat) ≤ (k : Rat) := Rat.intCast_le_intCast.mpr hh
        simp only [Rat.intCast_add, Rat.intCast_one] at hr
        grind
      · have hh : k+1 ≤ i := by omega
        have hr : ((k+1 : Int) : Rat) ≤ (i : Rat) := Rat.intCast_le_intCast.mpr hh
        simp only [Rat.intCast_add, Rat.intCast_one] at hr
        grind
  have hj : j=l := by
    have hjy := ha.2.2.1
    have hly := hb.2.2.1
    have hjy' := ha.2.2.2.1
    have hly' := hb.2.2.2.1
    by_cases hne : j=l
    · exact hne
    · rcases Int.lt_or_gt_of_ne hne with hlt | hgt
      · have hh : j+1 ≤ l := by omega
        have hr : ((j+1 : Int) : Rat) ≤ (l : Rat) := Rat.intCast_le_intCast.mpr hh
        simp only [Rat.intCast_add, Rat.intCast_one] at hr
        grind
      · have hh : l+1 ≤ j := by omega
        have hr : ((l+1 : Int) : Rat) ≤ (j : Rat) := Rat.intCast_le_intCast.mpr hh
        simp only [Rat.intCast_add, Rat.intCast_one] at hr
        grind
  subst k
  subst l
  refine ⟨rfl,rfl,?_⟩
  cases u <;> cases v <;> simp [interior] at * <;> grind

#print axioms cell_subset
#print axioms grid_cover
#print axioms interior_unique
end PerimeterGrid39
