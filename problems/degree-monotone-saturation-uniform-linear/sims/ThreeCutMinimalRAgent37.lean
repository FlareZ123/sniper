/--
Finite Boolean core of the minimal-endpoint three-edge-cut obstruction.
The graph-theoretic reduction is proved in the accompanying manuscript.

FA(i,j): A has a spanning path between ports i,j.
FB(i,j): B has a spanning path between ports i,j.
DA(i): A - a_i has a spanning path between the other two A-ports.
DB(i): B - b_i has a spanning path between the other two B-ports.

A two-cut witness for a cross pair would extend through the omitted port's
third cut edge to a Hamilton path, so only the one-cut witness alternatives
remain in allCross.
-/

def pair (x01 x02 x12 : Bool) (i j : Nat) : Bool :=
  if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then x01
  else if (i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0) then x02
  else x12

def port (x0 x1 x2 : Bool) (i : Nat) : Bool :=
  if i = 0 then x0 else if i = 1 then x1 else x2

def third (i j : Nat) : Nat := 3 - i - j

def crossWitness
    (fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 : Bool)
    (p q : Nat) : Bool :=
  let r := third p q
  (pair fa01 fa02 fa12 r p && port db0 db1 db2 q) ||
  (port da0 da1 da2 p && pair fb01 fb02 fb12 r q)

def allCross
    (fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 : Bool) : Bool :=
  crossWitness fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 0 1 &&
  crossWitness fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 0 2 &&
  crossWitness fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 1 0 &&
  crossWitness fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 1 2 &&
  crossWitness fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 2 0 &&
  crossWitness fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 2 1

def noTwoCut
    (fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 : Bool) : Bool :=
  !(port da0 da1 da2 0 && pair fb01 fb02 fb12 0 1) &&
  !(port da0 da1 da2 0 && pair fb01 fb02 fb12 0 2) &&
  !(port da0 da1 da2 1 && pair fb01 fb02 fb12 1 0) &&
  !(port da0 da1 da2 1 && pair fb01 fb02 fb12 1 2) &&
  !(port da0 da1 da2 2 && pair fb01 fb02 fb12 2 0) &&
  !(port da0 da1 da2 2 && pair fb01 fb02 fb12 2 1) &&
  !(port db0 db1 db2 0 && pair fa01 fa02 fa12 0 1) &&
  !(port db0 db1 db2 0 && pair fa01 fa02 fa12 0 2) &&
  !(port db0 db1 db2 1 && pair fa01 fa02 fa12 1 0) &&
  !(port db0 db1 db2 1 && pair fa01 fa02 fa12 1 2) &&
  !(port db0 db1 db2 2 && pair fa01 fa02 fa12 2 0) &&
  !(port db0 db1 db2 2 && pair fa01 fa02 fa12 2 1)

theorem no_minimal_three_cut_boolean_profile :
    ∀ fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 : Bool,
      allCross fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 = true →
      noTwoCut fa01 fa02 fa12 fb01 fb02 fb12 da0 da1 da2 db0 db1 db2 = true →
      False := by
  decide

#print axioms no_minimal_three_cut_boolean_profile
