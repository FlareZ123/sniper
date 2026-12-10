import Std

/-! Independent finite-field core for the rank-three relation normalization
in the one-double family-B argument. The surrounding vector-space bridge is
proved in the accompanying review; no assumption about an actual sequence is
encoded by an axiom here. -/
namespace OneDoubleNormalization79
abbrev F := Fin 5
abbrev Rel := F × F × F

-- The two good mean entries in a G3 orbit have sum 2.  The two
-- remaining entries, after low-bit reversal, determine the bad mean.
theorem bad_mean_from_G3 : ∀ m r : F,
    2*(m+r)+2=2 → 2*(m-r)+2=2 → m=0 ∧ r=0 := by decide

-- These are exactly the two contractions of v1=x*u0+y*u1+z*v0
-- used for its relation normalization.  The first is T(u0,v1,u1)=0;
-- the second is a good mixed coefficient T(a,v1,s1)=0, with
-- T(a,u0,s1)=0, T(a,u1,s1)=1.
theorem zero_last_coordinate : ∀ x y z c : F,
    x*1+y*1+z*0=0 → x*0+y*1+z*c=0 → z=0 →
    x=0 ∧ y=0 := by decide

def inverse (a : F) : F :=
  if a=1 then 1 else if a=2 then 3 else if a=3 then 2 else if a=4 then 4 else 0

def signs (v : Rel) : List Rel :=
  [(v.1,v.2.1,v.2.2), (-v.1,-v.2.1,v.2.2),
   (v.1,v.2.1,-v.2.2), (-v.1,-v.2.1,-v.2.2)]

def exchange (v : Rel) : Rel :=
  let iz := inverse v.2.2
  (-v.2.1*iz,-v.1*iz,iz)

def orbit (v : Rel) : List Rel :=
  if v.2.2=0 then signs v else signs v ++ signs (exchange v)

def representatives : List Rel :=
  [(0,0,0),(0,0,1),(0,0,2),(1,4,1),(1,4,2),(2,3,1)]

-- All admissible relations are covered, without assuming validrow.
theorem relation_cover : ∀ x y z : F,
    x+y=0 → (z=0 → x=0 ∧ y=0) →
    (orbit (x,y,z)).any (fun v => representatives.contains v) = true := by decide

-- Reversing the groups exchanges u0,u1 and makes v1 the independent
-- third vector.  This identity proves that old v0 is recovered with
-- the stated relation coefficients in the new frame.
theorem exchange_coordinate : ∀ x y z u v w : F,
    z≠0 → (-y*inverse z)*v+(-x*inverse z)*u+
      inverse z*(x*u+y*v+z*w)=w := by decide

-- Each of the six representatives obeys the required relation; this
-- also shows that the finite cover did not rely on an empty class.
theorem representatives_admissible :
    representatives.all (fun v => decide (v.1+v.2.1=0 ∧
      (v.2.2=0 → v.1=0 ∧ v.2.1=0))) = true := by decide

#print axioms bad_mean_from_G3
#print axioms zero_last_coordinate
#print axioms relation_cover
#print axioms exchange_coordinate
#print axioms representatives_admissible
end OneDoubleNormalization79
