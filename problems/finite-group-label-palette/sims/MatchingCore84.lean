import Std

namespace MatchingCore84
abbrev C := Nat × Nat × Nat

def group (a b c : Nat) (p : Bool) : List C :=
  (List.range (a+1)).flatMap fun x =>
    (List.range (b+1)).flatMap fun y =>
      (List.range (c+1)).filterMap fun z =>
        if (x+y+z)%2 == p.toNat then some (x,y,z) else none

def add (A B : List C) : List C :=
  (A.flatMap fun a => B.map fun b =>
    ((a.1+b.1)%4,(a.2.1+b.2.1)%4,(a.2.2+b.2.2)%4)).eraseDups

def tri (p : Bool) := group 1 1 1 p
def u01 (p : Bool) := group 1 1 0 p
def u02 (p : Bool) := group 1 0 1 p
def u12 (p : Bool) := group 0 1 1 p
def g211 (p : Bool) := group 2 1 1 p
def g210 (p : Bool) := group 2 1 0 p
def g201 (p : Bool) := group 2 0 1 p

def fourTri (p q r s : Bool) := add (add (tri p) (tri q)) (add (tri r) (tri s))

theorem four_triples (p q r s : Bool) : 29 ≤ (fourTri p q r s).length := by
  revert p q r s
  decide

theorem triangles_and_triangle (p q r s t : Bool) :
    28 ≤ (add (add (tri p) (tri q)) (add (add (u01 r) (u02 s)) (u12 t))).length := by
  revert p q r s t
  decide

theorem four_triples_one_pair (p q r s t : Bool) :
    (add (fourTri p q r s) (u01 t)).length = 32 := by
  revert p q r s t
  decide

def diamond := add (add (g211 true) (u01 false)) (u02 false)
def double211 := add (g211 true) (g211 true)
def other211 (p : Bool) := add (g211 p) (u12 false)
def other210 (p q : Bool) := add (add (g210 p) (g201 q)) (u12 false)

theorem diamond_211 (p : Bool) : (add diamond (other211 p)).length = 32 := by
  revert p
  decide

theorem diamond_210 (p q : Bool) : (add diamond (other210 p q)).length = 32 := by
  revert p q
  decide

theorem double_211_210 (p q : Bool) : (add double211 (other210 p q)).length = 32 := by
  revert p q
  decide

theorem double_211_even : (add double211 (other211 false)).length = 32 := by decide
theorem double_211_odd : (add double211 (other211 true)).length = 31 := by decide

end MatchingCore84

#print axioms MatchingCore84.four_triples
#print axioms MatchingCore84.triangles_and_triangle
#print axioms MatchingCore84.four_triples_one_pair
#print axioms MatchingCore84.diamond_211
#print axioms MatchingCore84.diamond_210
#print axioms MatchingCore84.double_211_210
#print axioms MatchingCore84.double_211_even
#print axioms MatchingCore84.double_211_odd
