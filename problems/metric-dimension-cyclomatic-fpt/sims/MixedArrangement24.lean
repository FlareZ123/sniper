import Std

namespace MixedArrangement24

-- All coordinates are ordinary integer indices. An edge at index x has
-- endpoints x and x+1; the distance to the edge is their minimum.
def iabs (x : Int) : Int := if x < 0 then -x else x

theorem edgeDirect (x s : Int) :
    min (iabs (x-s)) (iabs (x+1-s)) = if x < s then s-x-1 else x-s := by
  by_cases h : x < s
  · by_cases h1 : x+1-s < 0
    · simp only [iabs, ite_eq_left h, ite_eq_left (by omega : x-s < 0), ite_eq_left h1]
      rw [Int.min_eq_right (by omega)]
      omega
    · simp only [iabs, ite_eq_left h, ite_eq_left (by omega : x-s < 0), ite_eq_right h1]
      rw [Int.min_eq_right (by omega)]
      omega
  · simp only [iabs, ite_eq_right h, ite_eq_right (by omega : ¬ x-s < 0),
      ite_eq_right (by omega : ¬ x+1-s < 0)]
    rw [Int.min_eq_left (by omega)]

-- A breakpoint between opposite slopes has an integer-affine floor after
-- the parity of the landmark coordinate has been fixed.
theorem evenShiftFloor (w r : Int) : (2*w+r)/2 = w+r/2 := by omega

theorem floorCross (a b x : Int) :
    x+a ≤ -x+b ↔ x ≤ (b-a)/2 := by omega

theorem floorCrossStrict (a b x : Int) :
    -x+b < x+a ↔ (b-a)/2 < x := by omega

def box (l h x : Int) : Prop := l ≤ x ∧ x ≤ h

theorem sumBox (l h m n C : Int) (hl : l ≤ h) (hm : m ≤ n) :
    (∃ x y : Int, box l h x ∧ box m n y ∧ x+y=C) ↔
    l+m ≤ C ∧ C ≤ h+n := by
  constructor
  · rintro ⟨x,y,hx,hy,hC⟩
    unfold box at hx hy
    omega
  · intro hC
    by_cases hchoice : l ≤ C-n
    · refine ⟨C-n,n,?_,?_,by omega⟩ <;> unfold box <;> omega
    · refine ⟨l,C-l,?_,?_,by omega⟩ <;> unfold box <;> omega

theorem diffBox (l h m n D : Int) (hl : l ≤ h) (hm : m ≤ n) :
    (∃ x y : Int, box l h x ∧ box m n y ∧ x-y=D) ↔
    l-n ≤ D ∧ D ≤ h-m := by
  constructor
  · rintro ⟨x,y,hx,hy,hD⟩
    unfold box at hx hy
    omega
  · intro hD
    by_cases hchoice : l ≤ D+m
    · refine ⟨D+m,m,?_,?_,by omega⟩ <;> unfold box <;> omega
    · refine ⟨l,l-D,?_,?_,by omega⟩ <;> unfold box <;> omega

theorem bothBox (l h m n C D : Int) :
    (∃ x y : Int, box l h x ∧ box m n y ∧ x+y=C ∧ x-y=D) ↔
    (C+D)%2=0 ∧ 2*l ≤ C+D ∧ C+D ≤ 2*h ∧
                 2*m ≤ C-D ∧ C-D ≤ 2*n := by
  constructor
  · rintro ⟨x,y,hx,hy,hC,hD⟩
    unfold box at hx hy
    omega
  · rintro ⟨hp,h1,h2,h3,h4⟩
    have hp2 : (C-D)%2=0 := by omega
    refine ⟨(C+D)/2,(C-D)/2,?_,?_,?_,?_⟩ <;> (try unfold box) <;> omega

theorem normalizeRow (a b x y R : Int)
    (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1) :
    a*x+b*y=R ↔
    if a=b then x+y=a*R else x-y=a*R := by
  rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> simp <;> omega

theorem repeatedSumInconsistent (x y C D : Int) (h : C ≠ D) :
    ¬ (x+y=C ∧ x+y=D) := by omega

theorem repeatedDiffInconsistent (x y C D : Int) (h : C ≠ D) :
    ¬ (x-y=C ∧ x-y=D) := by omega

theorem intervalInjective (a b x y : Int) (ha : a=1 ∨ a= -1) :
    a*x+b=a*y+b ↔ x=y := by
  rcases ha with rfl|rfl <;> omega

-- The exact equality at the reference mark in the decorated-core variant
-- reduces to a single integer interval test after removing the free depths.
theorem depthDifference (A B T : Int) (hA : 0 ≤ A) (hB : 0 ≤ B) :
    (∃ i j : Int, box 0 A i ∧ box 0 B j ∧ i-j=T) ↔
    -B ≤ T ∧ T ≤ A := by
  simpa using diffBox 0 A 0 B T hA hB

#print axioms edgeDirect
#print axioms evenShiftFloor
#print axioms floorCross
#print axioms floorCrossStrict
#print axioms sumBox
#print axioms diffBox
#print axioms bothBox
#print axioms normalizeRow
#print axioms repeatedSumInconsistent
#print axioms repeatedDiffInconsistent
#print axioms intervalInjective
#print axioms depthDifference
end MixedArrangement24
