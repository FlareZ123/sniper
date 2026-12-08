import Lean

abbrev Point := Nat × Nat × Nat

def det (a b c : Point) : Nat :=
  (a.1 * b.2.1 * c.2.2 + a.2.1 * b.2.2 * c.1 + a.2.2 * b.1 * c.2.1 +
    500 - (a.2.2 * b.2.1 * c.1 + a.2.1 * b.1 * c.2.2 + a.1 * b.2.2 * c.2.1)) % 5

def extensionPoints : List Point := [(1,2,3),(1,2,4),(1,3,2),(1,3,4),(1,4,2),(1,4,3)]

theorem extensionCap : extensionPoints.all (fun a => extensionPoints.all (fun b =>
  extensionPoints.all (fun c => a == b || b == c || a == c || det a b c != 0))) = true := by decide

theorem capComplementCounts (n d : Nat) (hn : 17 <= n) (hd : d <= 2) :
  n-d >= 15 := by omega

theorem groupBudget (k : Nat) (hk : k <= 13) : k + 4 <= 17 := by omega

-- All base-packing inequalities for deletions of one position (3 bases)
-- and at most five positions (2 bases).  U is the upper occupancy vector
-- in dimensions 0,1,2,3,4, with the full space treated separately.
def occ (d : Nat) : Nat := match d with
  | 0 => 0
  | 1 => 2
  | 2 => 4
  | 3 => 10
  | _ => 17

theorem basePackingNumerics : (List.range 5).all (fun d =>
  (if d == 4 then true else 16-occ d >= 3*(4-d) && 12-occ d >= 2*(4-d))) = true := by decide

#print axioms extensionCap
#print axioms capComplementCounts
#print axioms groupBudget
#print axioms basePackingNumerics
