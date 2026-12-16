import Std

namespace WindmillRank4Q1295
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

-- Lexicographic three-subsets of {1,...,11}; each value is the guess
-- at center 0. Translation defines all other center hypotheses.
def table : Array Nat := #[5, 6, 7, 5, 6, 6, 10, 11, 6, 8, 9, 2, 6, 10, 10, 2, 6, 11, 8, 8, 2, 11, 8, 2, 9, 4, 3, 2, 2, 9, 4, 11, 4, 4, 10, 6, 3, 2, 3, 5, 5, 7, 4, 10, 4, 5, 11, 5, 1, 5, 10, 8, 7, 6, 7, 10, 5, 3, 9, 8, 9, 6, 1, 10, 8, 8, 9, 7, 1, 7, 8, 1, 11, 11, 8, 4, 1, 9, 7, 10, 8, 9, 1, 10, 10, 8, 2, 7, 10, 4, 4, 8, 2, 7, 10, 4, 7, 4, 7, 4, 4, 11, 8, 6, 9, 4, 4, 5, 9, 11, 10, 7, 1, 2, 2, 5, 2, 8, 8, 2, 6, 2, 1, 2, 7, 11, 7, 8, 8, 6, 10, 3, 10, 1, 2, 10, 1, 3, 1, 11, 6, 10, 1, 6, 7, 9, 5, 4, 5, 2, 3, 3, 3, 4, 5, 1, 2, 9, 6, 3, 1, 6, 10, 6, 6]

def choose2 (n : Nat) : Nat := n*(n-1)/2
def choose3 (n : Nat) : Nat := n*(n-1)*(n-2)/6
def index (a b c : Nat) : Nat :=
  choose3 11 - choose3 (12-a) + (choose2 (11-a) - choose2 (12-b)) + c-b-1

def guess0 (a b c : Nat) : Nat :=
  let u := min a (min b c)
  let w := max a (max b c)
  let v := a+b+c-u-w
  table[index u v w]?.getD 12

def guess (x a b c : Nat) : Nat :=
  (x+guess0 ((a+12-x)%12) ((b+12-x)%12) ((c+12-x)%12))%12

def hit (x a b c d : Nat) : Bool :=
  guess x b c d == a || guess x a c d == b || guess x a b d == c || guess x a b c == d

def valid : Bool :=
  (List.range 12).all fun a => (List.range 12).all fun b => (List.range 12).all fun c =>
    if 0 < a && a < b && b < c then
      let z := guess0 a b c
      z < 12 && z != 0 && z != a && z != b && z != c
    else true

def separates (y : Nat) : Bool :=
  (List.range 12).all fun a => (List.range 12).all fun b => (List.range 12).all fun c => (List.range 12).all fun d =>
    if 0 < a && a < b && b < c && c < d && a != y && b != y && c != y && d != y then
      hit 0 a b c d || hit y a b c d
    else true

theorem table_valid : valid = true := by decide
theorem separates1 : separates 1 = true := by decide
theorem separates3 : separates 3 = true := by decide

theorem literal_separation (y a b c d : Nat) (hy : y=1 ∨ y=3) (ha : 0 < a) (hab : a < b)
    (hbc : b < c) (hcd : c < d) (hd : d < 12) (hay : a ≠ y) (hby : b ≠ y) (hcy : c ≠ y) (hdy : d ≠ y) :
    (hit 0 a b c d || hit y a b c d) = true := by
  have hy' : separates y = true := by rcases hy with rfl|rfl; exact separates1; exact separates3
  have h1 := List.all_eq_true.mp hy' a (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 b (List.mem_range.mpr (by omega))
  have h3 := List.all_eq_true.mp h2 c (List.mem_range.mpr (by omega))
  have h4 := List.all_eq_true.mp h3 d (List.mem_range.mpr hd)
  simpa [ha,hab,hbc,hcd,hay,hby,hcy,hdy] using h4

def perms : List (List Nat) := [[0, 3, 8, 4, 1, 7, 9, 6, 10, 5, 11, 2], [4, 0, 11, 2, 1, 7, 3, 6, 5, 10, 8, 9], [6, 0, 7, 4, 5, 2, 11, 10, 8, 3, 9, 1], [4, 3, 5, 1, 11, 8, 10, 0, 6, 2, 9, 7]]

def pos (p : List Nat) (x : Nat) : Nat := p.idxOf x

def covers (p : List Nat) (x y : Nat) : Bool :=
  let d := (pos p y + 12 - pos p x)%12
  d == 1 || d == 3 || d == 9 || d == 11

theorem perms_valid : perms.all (fun p => p.length == 12 && (List.range 12).all (fun x => p.contains x)) = true := by decide

theorem all_pairs_covered : ∀ x y : Fin 12, x ≠ y → ∃ p ∈ perms, covers p x.val y.val = true := by decide

#print axioms table_valid
#print axioms separates1
#print axioms separates3
#print axioms literal_separation
#print axioms perms_valid
#print axioms all_pairs_covered
end WindmillRank4Q1295
