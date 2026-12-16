import Std

namespace WildeShear77

-- A two-dimensional F2 vector is the bit pattern 0,1,2,3.
abbrev Vec := Fin 4
abbrev Mat := Vec × Vec

def addV (a b : Vec) : Vec := Fin.ofNat 4 (Nat.xor a.val b.val)
def act (M : Mat) (v : Vec) : Vec :=
  if v = 0 then 0 else if v = 1 then M.1 else if v = 2 then M.2 else addV M.1 M.2

def comp (M N : Mat) : Mat := (act M N.1, act M N.2)
def identity : Mat := (1,2)
def zero : Mat := (0,0)

-- All matrices are represented by their two columns; these checks certify
-- actual matrix action, not an arbitrary finite monoid operation.
theorem action_add : ∀ (m1 m2 a b : Vec), act (m1,m2) (addV a b) = addV (act (m1,m2) a) (act (m1,m2) b) := by decide

theorem comp_action : ∀ (m1 m2 n1 n2 v : Vec), act (comp (m1,m2) (n1,n2)) v = act (m1,m2) (act (n1,n2) v) := by decide

theorem identity_action : ∀ v : Vec, act identity v = v := by decide

theorem zero_action : ∀ v : Vec, act zero v = 0 := by decide

-- The three-cycle acts irreducibly and the reflection is nontrivial.
theorem three_cycle_no_fixed : ∀ t1 t2 : Vec,
    let T : Mat := (t1,t2)
    comp T (comp T T) = identity → T ≠ identity →
    ∀ v : Vec, act T v = v → v = 0 := by decide

-- A shear F satisfying the involution and dihedral relations is either
-- zero or S, and can therefore be removed by multiplying the reflection
-- by the commuting involution which adds the identity shear.
set_option maxHeartbeats 10000000 in
set_option synthInstance.maxHeartbeats 10000000 in
set_option maxRecDepth 10000 in
theorem shear_dichotomy : ∀ t1 t2 s1 s2 f1 f2 : Vec,
    let T : Mat := (t1,t2)
    let S : Mat := (s1,s2)
    let F : Mat := (f1,f2)
    (comp T (comp T T) = identity ∧ T ≠ identity ∧
    comp S S = identity ∧ S ≠ identity ∧
    comp S T = comp (comp T T) S ∧
    comp F T = comp (comp T T) F ∧
    comp F S = comp S F) → F = zero ∨ F = S := by decide

#print axioms action_add
#print axioms comp_action
#print axioms identity_action
#print axioms zero_action
#print axioms three_cycle_no_fixed
#print axioms shear_dichotomy

end WildeShear77
