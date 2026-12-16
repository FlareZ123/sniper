import Std

/-- The six rank-two flats of a simple rank-three matroid on nine points.
The last flat has four points; the other five have three. -/
def lineMasks : List Nat := [28, 41, 50, 74, 81, 387]

def popcount9 (n : Nat) : Nat :=
  n % 2 + n / 2 % 2 + n / 4 % 2 + n / 8 % 2 + n / 16 % 2 +
  n / 32 % 2 + n / 64 % 2 + n / 128 % 2 + n / 256 % 2

def rank9 (s : Nat) : Nat :=
  if s = 0 then 0
  else if popcount9 s = 1 then 1
  else if popcount9 s = 2 || lineMasks.any (fun L => Nat.land s L == s) then 2
  else 3

def maskSubset (a b : Nat) : Prop := Nat.land a b = a

def maskUnion (a b : Nat) : Nat := Nat.lor a b
def maskInter (a b : Nat) : Nat := Nat.land a b

/-- Exhaustive finite checks establish the matroid rank axioms for rank9. -/
theorem rank9_mono :
    forall a b : Fin 512, maskSubset a.val b.val -> rank9 a.val <= rank9 b.val := by
  native_decide

theorem rank9_submod :
    forall a b : Fin 512,
      rank9 (maskUnion a.val b.val) + rank9 (maskInter a.val b.val) <= rank9 a.val + rank9 b.val := by
  native_decide

theorem rank9_le_card : forall a : Fin 512, rank9 a.val <= popcount9 a.val := by
  native_decide

theorem rank9_singleton : forall i : Fin 9, rank9 (2 ^ i.val) = 1 := by
  native_decide

theorem rank9_pair : forall i j : Fin 9, i ≠ j -> rank9 (Nat.lor (2 ^ i.val) (2 ^ j.val)) = 2 := by
  native_decide

theorem rank9_ground : rank9 511 = 3 := by
  native_decide

theorem lines_are_linear :
    forall i j : Fin 6, i ≠ j ->
      popcount9 (Nat.land (lineMasks.get! i.val) (lineMasks.get! j.val)) <= 1 := by
  native_decide

theorem lines_have_size_three_or_four :
    lineMasks.all (fun L => decide (popcount9 L = 3 \/ popcount9 L = 4)) = true := by
  native_decide

/-- Ordered partition of the nine points into three triples. -/
structure State where
  r0 : Nat
  r1 : Nat
  r2 : Nat
  deriving DecidableEq, Repr

def initial : State := ⟨7, 56, 448⟩
def targetRow : Nat := 88
def target : State := ⟨88, 7, 416⟩

def isBasis (s : Nat) : Bool := decide (rank9 s = 3)
def isPartition (s : State) : Bool :=
  decide (popcount9 s.r0 = 3 /\ popcount9 s.r1 = 3 /\ popcount9 s.r2 = 3 /\
    Nat.land s.r0 s.r1 = 0 /\ Nat.land s.r0 s.r2 = 0 /\ Nat.land s.r1 s.r2 = 0 /\
    Nat.lor s.r0 (Nat.lor s.r1 s.r2) = 511)
def validState (s : State) : Bool := isPartition s && isBasis s.r0 && isBasis s.r1 && isBasis s.r2

def getRow (s : State) (i : Nat) : Nat :=
  if i = 0 then s.r0 else if i = 1 then s.r1 else s.r2

def setRow (s : State) (i v : Nat) : State :=
  if i = 0 then { s with r0 := v }
  else if i = 1 then { s with r1 := v }
  else { s with r2 := v }

def bitsIn (m : Nat) : List Nat :=
  (List.range 9).filter (fun i => Nat.testBit m i)

def swapRows (s : State) (i j x y : Nat) : State :=
  let ri := getRow s i
  let rj := getRow s j
  let ri' := ri - 2 ^ x + 2 ^ y
  let rj' := rj - 2 ^ y + 2 ^ x
  setRow (setRow s i ri') j rj'

def legalMoves (s : State) : List State :=
  (List.range 3).flatMap (fun i =>
    (List.range 3).flatMap (fun j =>
      if i < j then
        (bitsIn (getRow s i)).flatMap (fun x =>
          (bitsIn (getRow s j)).map (fun y => swapRows s i j x y))
      else [])) |>.filter validState

def reachableUpTo : Nat -> State -> List State
  | 0, s => [s]
  | n + 1, s => s :: (legalMoves s).flatMap (reachableUpTo n)

/-- No sequence of at most three symmetric exchanges, with every intermediate
partition remaining a basis partition, can install the disjoint target row. -/
theorem no_three_exchange_row_fix :
    (reachableUpTo 3 initial).all (fun s => decide (s.r0 ≠ targetRow)) = true := by
  native_decide

/-- The following four exchanges do install the target row and complete target
partition. This shows the local lower bound three is sharply false here. -/
def s1 : State := ⟨7, 88, 416⟩
def s2 : State := ⟨13, 82, 416⟩
def s3 : State := ⟨25, 70, 416⟩
def s4 : State := target

theorem initial_is_basis_partition : validState initial = true := by native_decide
theorem target_is_basis_partition : validState target = true := by native_decide
theorem target_row_disjoint_from_source_row : Nat.land initial.r0 targetRow = 0 := by native_decide

theorem four_step_path_is_legal :
    validState s1 = true /\ validState s2 = true /\ validState s3 = true /\ validState s4 = true /\
    s1 ∈ legalMoves initial /\ s2 ∈ legalMoves s1 /\ s3 ∈ legalMoves s2 /\ s4 ∈ legalMoves s3 := by
  native_decide
