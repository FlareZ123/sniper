import Std

def negmod (n a : Nat) : Nat := (n - a % n) % n

def diffmod (n a b : Nat) : Nat := (a + negmod n b) % n

def diffs (n a b c : Nat) : List Nat :=
  [diffmod n a b, diffmod n a c, diffmod n b a,
   diffmod n b c, diffmod n c a, diffmod n c b]

def translations (n a b c : Nat) : List Nat :=
  let t := [diffmod n (a+b) c, diffmod n (a+c) b, diffmod n (b+c) a]
  t ++ t.map (negmod n)

def isolated (n a b c k : Nat) : Bool :=
  ((diffs n a b c).count k == 1) && !(translations n a b c).contains k

theorem obstruction7 : isolated 7 1 2 6 1 = true := by decide
theorem obstruction10 : isolated 10 1 3 7 2 = true := by decide
theorem obstruction24 : isolated 24 1 5 13 4 = true := by decide
theorem halfTurn16 : diffs 16 1 5 9 = [12,8,4,12,8,4] := by decide

#print axioms obstruction7
#print axioms obstruction10
#print axioms obstruction24
#print axioms halfTurn16
