import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

def lines : List (List Nat) :=
  [[1,2,3], [1,4,5], [1,6,7], [2,4,6], [2,5,7], [3,4,7], [3,5,6]]

def hasPoint (s x : Nat) : Bool := ((s >>> (x-1)) &&& 1) == 1

def support (s : Nat) : List Nat := (List.range 7).map (·+1) |>.filter (hasPoint s)

def fullLine (s : Nat) (l : List Nat) : Bool := l.all (hasPoint s)

def twoLines (s : Nat) : Bool := lines.any fun l => lines.any fun m =>
  l != m && fullLine s l && fullLine s m &&
    (l.filter (fun x => m.contains x)).length == 1

-- All supports with at least five points contain two intersecting full lines.
theorem fano_five_points : ∀ s : Fin 128, (support s.val).length ≥ 5 → twoLines s.val = true := by decide

-- Every pair of distinct Fano lines spans the three-dimensional ground space.
def binarySpan (a : List Nat) : List Nat :=
  a.foldl (fun s v => (s ++ s.map (fun x => x ^^^ v)).eraseDups) [0]

theorem fano_distinct_lines_span :
  lines.all (fun l => lines.all (fun m => l == m || (binarySpan (l ++ m)).length == 8)) = true := by decide

theorem rank_counts (r4 r5 r6 a n : Nat)
    (h4 : r4 + 1 = 2^a)
    (total : r4+r5+r6 = 1023)
    (incidence : 7*r4+3*r5+r6 = 1905+16*n) :
    r5 + 3*2^a = 444+8*n ∧ r6+8*n = 580+2*2^a := by omega

theorem five_code_counts (r1 r2 r3 r4 : Nat)
    (total : r1+r2+r3+r4=31)
    (kernel : 7*r1+3*r2+r3=15)
    (one : r1 ≤ 1) (disjoint : r1=1 → r2=0) :
    (r1=1 ∧ r2=0 ∧ r3=8 ∧ r4=22) ∨
    (r1=0 ∧ r2≤5 ∧ r3+3*r2=15 ∧ r4=16+2*r2) := by omega

#print axioms fano_five_points
#print axioms fano_distinct_lines_span
#print axioms rank_counts
#print axioms five_code_counts
