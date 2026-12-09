import Std

namespace WindmillRank4Q1195
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

-- Lexicographic three-subsets of {1,...,10}; each value is the guess
-- at center 0. Translation defines all other center hypotheses.
def table : Array Nat := #[9, 6, 4, 5, 3, 7, 5, 7, 10, 9, 10, 4, 6, 6, 4, 9, 7, 2, 2, 3, 5, 7, 4, 7, 7, 7, 2, 9, 4, 4, 6, 6, 8, 4, 6, 2, 9, 4, 9, 4, 6, 5, 8, 6, 3, 10, 10, 1, 1, 8, 4, 9, 7, 1, 4, 4, 5, 9, 6, 8, 3, 4, 7, 4, 9, 5, 9, 6, 8, 2, 10, 4, 1, 10, 7, 9, 9, 4, 9, 4, 2, 1, 4, 5, 2, 9, 6, 6, 2, 8, 3, 7, 7, 8, 2, 1, 6, 6, 9, 3, 2, 10, 3, 9, 2, 6, 9, 10, 2, 2, 5, 2, 2, 5, 9, 4, 4, 9, 3, 2]

def choose2 (n : Nat) : Nat := n*(n-1)/2
def choose3 (n : Nat) : Nat := n*(n-1)*(n-2)/6
def index (a b c : Nat) : Nat :=
  choose3 10 - choose3 (11-a) + (choose2 (10-a) - choose2 (11-b)) + c-b-1

def guess0 (a b c : Nat) : Nat :=
  let u := min a (min b c)
  let w := max a (max b c)
  let v := a+b+c-u-w
  table[index u v w]?.getD 11

def guess (x a b c : Nat) : Nat :=
  (x+guess0 ((a+11-x)%11) ((b+11-x)%11) ((c+11-x)%11))%11

def hit (x a b c d : Nat) : Bool :=
  guess x b c d == a || guess x a c d == b || guess x a b d == c || guess x a b c == d

def valid : Bool :=
  (List.range 11).all fun a => (List.range 11).all fun b => (List.range 11).all fun c =>
    if 0 < a && a < b && b < c then
      let z := guess0 a b c
      z < 11 && z != 0 && z != a && z != b && z != c
    else true

def separates (y : Nat) : Bool :=
  (List.range 11).all fun a => (List.range 11).all fun b => (List.range 11).all fun c => (List.range 11).all fun d =>
    if 0 < a && a < b && b < c && c < d && a != y && b != y && c != y && d != y then
      hit 0 a b c d || hit y a b c d
    else true

theorem table_valid : valid = true := by decide
theorem separates1 : separates 1 = true := by decide
theorem separates3 : separates 3 = true := by decide

theorem literal_separation (y a b c d : Nat) (hy : y=1 ∨ y=3) (ha : 0 < a) (hab : a < b)
    (hbc : b < c) (hcd : c < d) (hd : d < 11) (hay : a ≠ y) (hby : b ≠ y) (hcy : c ≠ y) (hdy : d ≠ y) :
    (hit 0 a b c d || hit y a b c d) = true := by
  have hy' : separates y = true := by rcases hy with rfl|rfl; exact separates1; exact separates3
  have h1 := List.all_eq_true.mp hy' a (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 b (List.mem_range.mpr (by omega))
  have h3 := List.all_eq_true.mp h2 c (List.mem_range.mpr (by omega))
  have h4 := List.all_eq_true.mp h3 d (List.mem_range.mpr hd)
  simpa [ha,hab,hbc,hcd,hay,hby,hcy,hdy] using h4

def scales : List Nat := [1,2,4]
def inv (d : Nat) : Nat := if d=1 then 1 else if d=2 then 6 else 3

def covers (d : Nat) (x y : Nat) : Bool :=
  let diff := ((y+11-x)*inv d)%11
  diff == 1 || diff == 3 || diff == 8 || diff == 10

theorem scales_valid : scales.all (fun d => d*inv d%11 == 1) = true := by decide
theorem all_pairs_covered : ∀ x y : Fin 11, x ≠ y → ∃ d ∈ scales, covers d x.val y.val = true := by decide

#print axioms table_valid
#print axioms separates1
#print axioms separates3
#print axioms literal_separation
#print axioms scales_valid
#print axioms all_pairs_covered
end WindmillRank4Q1195
