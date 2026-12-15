import Lean

namespace PathCutAudit115

/-- Arithmetic representatives for F_3. All operations below reduce mod 3. -/
def f3 (n : Nat) : Nat := n % 3

def dot (xs ys : List Nat) : Nat :=
  (List.zipWith (fun x y => x * y) xs ys).foldl (fun a b => (a + b) % 3) 0

def rowSum (xs : List Nat) : Nat :=
  xs.foldl (fun a b => (a + b) % 3) 0

def neg3 (x : Nat) : Nat := (3 - x) % 3

def pRows : List (List Nat) :=
  [[1,1,1,2,2,2], [0,0,0,0,0,0], [0,0,1,1,2,2],
   [1,2,2,0,0,0], [0,0,0,0,1,2], [2,1,2,1,2,0]]

def zRows : List (List Nat) :=
  [[1,0,0], [1,1,1], [1,1,1], [1,0,0], [0,1,2], [1,1,0]]

def bRows : List Nat := [0,1,0,1,0,1]

def g : List Nat := [1,2,1,2,2,1,2,1,1]

def pRow (i : Fin 6) : List Nat := pRows.getD i.val []
def zRow (i : Fin 6) : List Nat := zRows.getD i.val []
def bRow (i : Fin 6) : Nat := bRows.getD i.val 0

def supportExpected (i j : Nat) : Bool :=
  if i % 2 == 1 then decide (j >= i) else decide (j < i)

theorem row_sum_is_minus_b :
    ∀ i : Fin 6, rowSum (pRow i) = neg3 (bRow i) := by
  decide

/-- The residual 3-space and six new W-coordinates have identity Gram sum. -/
theorem residual_gram_is_identity :
    ∀ i j : Fin 6,
      (dot (pRow i) (pRow j) + dot (zRow i) (zRow j)) % 3 =
        if i = j then 1 else 0 := by
  decide

/-- The six rows have exactly the path-cut support prescribed by their labels. -/
theorem path_cut_support :
    ∀ i j : Fin 6,
      decide (pRow i |>.getD j.val 0 ≠ 0) =
        supportExpected (i.val + 1) (j.val + 1) := by
  decide

theorem connector_isotropic : dot g g = 0 := by decide

theorem connector_s_coordinates_nonzero :
    ∀ i : Fin 6, g.getD i.val 0 ≠ 0 := by decide

theorem connector_s_sum_zero : rowSum (g.take 6) = 0 := by decide

theorem connector_new_left_pairings :
    ∀ i : Fin 6,
      (dot (pRow i) (g.take 6) + dot (zRow i) (g.drop 6)) % 3 =
        if i.val % 2 = 0 then 1 else 0 := by
  decide

/-- The six-coordinate all-ones vector is isotropic over F_3. -/
theorem six_ones_isotropic : (6 : Nat) % 3 = 0 := by decide

/-- The old-left/new-left cancellation is exactly P*1 = -b. -/
theorem old_new_left_cancellation :
    ∀ i : Fin 6, (bRow i + rowSum (pRow i)) % 3 = 0 := by
  decide

end PathCutAudit115
