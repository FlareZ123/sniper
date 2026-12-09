import Std

/- A mixed triangle has two point bits h and one 1-h. Fix its
   homogeneous pair to h by a homogeneous triangle with opposite source.
   The remaining interval then implements OR (s=0) or NAND (s=1). -/
theorem mixedTriangleOrNand (h x y s : Int)
    (hh : 0 ≤ h ∧ h ≤ 1) (hx : 0 ≤ x ∧ x ≤ 1)
    (hy : 0 ≤ y ∧ y ≤ 1) (hs : 0 ≤ s ∧ s ≤ 1) :
    (0 ≤ x+y+h-(1+h)+s ∧ x+y+h-(1+h)+s ≤ 1) ↔
    ((s=0 ∧ 1≤x+y) ∨ (s=1 ∧ x+y≤1)) := by omega

theorem forceHomogeneousZero (x y z : Int)
    (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1)
    (hz : 0 ≤ z ∧ z ≤ 1) (h : 0 ≤ x+y+z+1 ∧ x+y+z+1≤1) :
    x=0 ∧ y=0 ∧ z=0 := by omega

theorem forceHomogeneousOne (x y z : Int)
    (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1)
    (hz : 0 ≤ z ∧ z ≤ 1) (h : 0 ≤ x+y+z-3 ∧ x+y+z-3≤1) :
    x=1 ∧ y=1 ∧ z=1 := by omega

theorem forceCrossZero (x a b : Int)
    (hx : 0 ≤ x ∧ x ≤ 1) (ha : 0 ≤ a ∧ a ≤ 1)
    (hb : 0 ≤ b ∧ b ≤ 1)
    (h1 : x+a ≤ 1) (h2 : x+b ≤ 1) (h3 : 1 ≤ a+b) : x=0 := by omega

theorem forbid10 (x y : Int) (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1) :
    (∃ h : Int, 0≤h ∧ h≤1 ∧ x+h≤1 ∧ 1≤h+y) ↔ x≤y := by
  constructor
  · rintro ⟨h,_,_,_,_⟩; omega
  · intro h; exact ⟨1-x, by omega, by omega, by omega, by omega⟩

theorem forbid01 (x y : Int) (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1) :
    (∃ h : Int, 0≤h ∧ h≤1 ∧ 1≤x+h ∧ h+y≤1) ↔ y≤x := by
  constructor
  · rintro ⟨h,_,_,_,_⟩; omega
  · intro h; exact ⟨1-x, by omega, by omega, by omega, by omega⟩

theorem forbid00 (x y : Int) (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1) :
    (∃ h k : Int, 0≤h ∧ h≤1 ∧ 0≤k ∧ k≤1 ∧ 1≤x+h ∧ h+k≤1 ∧ 1≤k+y) ↔ 1≤x+y := by
  constructor
  · rintro ⟨h,k,_,_,_,_,_,_,_⟩; omega
  · intro h; exact ⟨1-x,1-y,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩

theorem forbid11 (x y : Int) (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1) :
    (∃ h k : Int, 0≤h ∧ h≤1 ∧ 0≤k ∧ k≤1 ∧ x+h≤1 ∧ 1≤h+k ∧ k+y≤1) ↔ x+y≤1 := by
  constructor
  · rintro ⟨h,k,_,_,_,_,_,_,_⟩; omega
  · intro h; exact ⟨1-x,1-y,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩

theorem clauseProjection (x y z : Int) (hx : 0 ≤ x ∧ x ≤ 1)
    (hy : 0 ≤ y ∧ y ≤ 1) (hz : 0 ≤ z ∧ z ≤ 1) :
    (∃ p : Int, 0≤p ∧ p≤1 ∧ 1≤x+y+p ∧ x+y+p≤2 ∧
      1≤(1-z)+p ∧ (1-z)+p≤1) ↔ (1≤x+y+z ∧ x+y+z≤2) := by
  constructor
  · rintro ⟨p,_,_,_,_,_,_⟩; omega
  · intro h; exact ⟨z,by omega,by omega,by omega,by omega,by omega,by omega⟩

#print axioms mixedTriangleOrNand
#print axioms forceHomogeneousZero
#print axioms forceHomogeneousOne
#print axioms forceCrossZero
#print axioms forbid10
#print axioms forbid01
#print axioms forbid00
#print axioms forbid11
#print axioms clauseProjection
