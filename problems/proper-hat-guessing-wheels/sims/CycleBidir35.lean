import Std

namespace CycleBidir35
set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Rel := List Nat
abbrev Perm := List Nat

def colors := List.range 5

def entry (r : Rel) (c u : Nat) : Bool := (r.getD c 0).testBit u

def encoded (r : Rel) : Nat := colors.foldl (fun m c => m + (r.getD c 0) * 2^(5*c)) 0

def permCode (r : Rel) (p : Perm) (tr : Bool) : Nat :=
  colors.foldl (fun m c => colors.foldl (fun m u =>
    if entry r c u then
      let a := p.getD c 0
      let b := p.getD u 0
      m + 2^(if tr then 5*b+a else 5*a+b)
    else m) m) 0

def sameTriple (p : Perm) : Bool := (List.range 3).all fun i => p.getD i 5 < 3

def triBits : Nat := 7 + 7*32 + 7*1024

def base : List Rel := [22,5,3].flatMap fun d => [13,6,3].map fun e => [2,20,9,d,e]

def init : Rel := [4,1,2,6,5]

def insertEverywhere (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | x :: xs => (a :: x :: xs) :: (insertEverywhere a xs).map (fun l => x :: l)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | a :: xs => (permutations xs).flatMap (insertEverywhere a)

def perms : List Perm := permutations [0,1,2,3,4]

theorem perm_count : perms.length = 120 := by decide

def candidates : List (Nat × Nat × Bool) := perms.flatMap fun p =>
  base.map fun s => (permCode s p false, permCode s p true, sameTriple p)

def compatibleCount (r : Rel) : Nat :=
  let a := encoded r
  candidates.countP fun sp => Nat.land a sp.2.1 == 0

def sync (r : Rel) : Bool :=
  let a := encoded r
  candidates.all fun sp => Nat.land a sp.2.1 != 0 ||
    (sp.2.2 && (Nat.land a triBits == Nat.land sp.1 triBits))

theorem row0 : compatibleCount (base.getD 0 []) = 1 ∧ sync (base.getD 0 []) = true := by decide
theorem row1 : compatibleCount (base.getD 1 []) = 0 ∧ sync (base.getD 1 []) = true := by decide
theorem row2 : compatibleCount (base.getD 2 []) = 1 ∧ sync (base.getD 2 []) = true := by decide
theorem row3 : compatibleCount (base.getD 3 []) = 0 ∧ sync (base.getD 3 []) = true := by decide
theorem row4 : compatibleCount (base.getD 4 []) = 1 ∧ sync (base.getD 4 []) = true := by decide
theorem row5 : compatibleCount (base.getD 5 []) = 1 ∧ sync (base.getD 5 []) = true := by decide
theorem row6 : compatibleCount (base.getD 6 []) = 1 ∧ sync (base.getD 6 []) = true := by decide
theorem row7 : compatibleCount (base.getD 7 []) = 1 ∧ sync (base.getD 7 []) = true := by decide
theorem row8 : compatibleCount (base.getD 8 []) = 0 ∧ sync (base.getD 8 []) = true := by decide
theorem initial_row : compatibleCount init = 9 ∧ sync init = true := by decide

#print axioms perm_count
#print axioms row0
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms row5
#print axioms row6
#print axioms row7
#print axioms row8
#print axioms initial_row
end CycleBidir35
