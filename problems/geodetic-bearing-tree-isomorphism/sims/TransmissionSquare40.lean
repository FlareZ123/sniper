import Std

/-- The distance-layer counts of a rooted bearing tree, indexed from layer 0. -/
abbrev LayerProfile := List Nat

/-- The degree-labelled radial projection of a rooted bearing-tree card. -/
structure RootedBearingProfile where
  rootDegree : Nat
  layers : LayerProfile
  deriving DecidableEq, Repr

/-- Sum of the distances from the root to all vertices, recovered from layer counts. -/
def transmissionAux : Nat -> LayerProfile -> Nat
  | _, [] => 0
  | k, c :: cs => k * c + transmissionAux (k + 1) cs

def transmission (p : LayerProfile) : Nat := transmissionAux 0 p

def cardTransmissionSquare (card : RootedBearingProfile) : Nat :=
  transmission card.layers * transmission card.layers

def deckTransmissionSquare (deck : List RootedBearingProfile) : Nat :=
  (deck.map cardTransmissionSquare).sum

/-- A permutation of rooted cards preserves the sum of any card statistic. -/
theorem sum_map_perm {alpha : Type} (f : alpha -> Nat) {xs ys : List alpha}
    (h : xs.Perm ys) : (xs.map f).sum = (ys.map f).sum := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [ih]
  | swap a b l => simp [Nat.add_left_comm]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

/-- The sum of squared root transmissions is determined by the multiset of cards. -/
theorem deckTransmissionSquare_perm {xs ys : List RootedBearingProfile}
    (h : xs.Perm ys) : deckTransmissionSquare xs = deckTransmissionSquare ys := by
  exact sum_map_perm cardTransmissionSquare h

/-- Exact transmission lists for the nine collisions of the coarser
    (degree histogram, horizontal-edge polynomial, Wiener index) key. -/
def n12A : List Nat := [22,22,22,23,23,26,26,26,26,28,33,33]
def n12B : List Nat := [21,23,23,23,24,24,26,26,27,27,33,33]

def n13C2A1 : List Nat := [28,29,30,30,31,35,37,38,44,47,47,49,55]
def n13C2B1 : List Nat := [26,28,31,32,35,35,37,38,43,45,45,47,58]
def n13C2A2 : List Nat := [27,29,30,33,33,36,36,38,40,42,45,53,56]
def n13C2B2 : List Nat := [27,28,31,32,35,35,39,39,40,41,50,50,51]
def n13C2A3 : List Nat := [29,30,32,33,40,40,40,40,44,48,48,50,50]
def n13C2B3 : List Nat := [29,30,32,33,39,40,41,41,43,49,49,49,49]
def n13C2A4 : List Nat := [31,32,34,35,40,42,42,42,48,49,50,50,59]
def n13C2B4 : List Nat := [31,32,34,35,39,42,43,43,47,48,51,51,58]
def n13C2A5 : List Nat := [26,28,30,30,33,34,35,36,39,41,43,43,50]
def n13C2B5 : List Nat := [26,27,30,31,33,34,35,36,36,43,43,47,47]
def n13C2A6 : List Nat := [26,28,29,30,32,33,33,34,40,41,43,43,44]
def n13C2B6 : List Nat := [26,28,29,31,31,33,33,34,39,42,43,43,44]

def n13K4A1 : List Nat := [26,26,26,27,27,28,28,28,29,29,38,39,39]
def n13K4B1 : List Nat := [25,26,26,27,27,28,28,29,29,29,38,38,40]
def n13K4A2 : List Nat := [25,25,25,26,27,30,30,31,31,33,34,38,45]
def n13K4B2 : List Nat := [24,25,27,27,27,29,30,31,31,32,34,38,45]

def sumSquares (xs : List Nat) : Nat := (xs.map fun x => x * x).sum

theorem n12A_square : sumSquares n12A = 8176 := by decide
theorem n12B_square : sumSquares n12B = 8168 := by decide
theorem n12_separated : sumSquares n12A != sumSquares n12B := by decide

theorem n13C2A1_square : sumSquares n13C2A1 = 20204 := by decide
theorem n13C2B1_square : sumSquares n13C2B1 = 20180 := by decide
theorem n13C2_pair1_separated : sumSquares n13C2A1 != sumSquares n13C2B1 := by decide

theorem n13C2A2_square : sumSquares n13C2A2 = 20018 := by decide
theorem n13C2B2_square : sumSquares n13C2B2 = 19872 := by decide
theorem n13C2_pair2_separated : sumSquares n13C2A2 != sumSquares n13C2B2 := by decide

theorem n13C2A3_square : sumSquares n13C2A3 = 21798 := by decide
theorem n13C2B3_square : sumSquares n13C2B3 = 21790 := by decide
theorem n13C2_pair3_separated : sumSquares n13C2A3 != sumSquares n13C2B3 := by decide

theorem n13C2A4_square : sumSquares n13C2A4 = 24444 := by decide
theorem n13C2B4_square : sumSquares n13C2B4 = 24428 := by decide
theorem n13C2_pair4_separated : sumSquares n13C2A4 != sumSquares n13C2B4 := by decide

theorem n13C2A5_square : sumSquares n13C2A5 = 17426 := by decide
theorem n13C2B5_square : sumSquares n13C2B5 = 17444 := by decide
theorem n13C2_pair5_separated : sumSquares n13C2A5 != sumSquares n13C2B5 := by decide

theorem n13C2A6_square : sumSquares n13C2A6 = 16474 := by decide
theorem n13C2B6_square : sumSquares n13C2B6 = 16476 := by decide
theorem n13C2_pair6_separated : sumSquares n13C2A6 != sumSquares n13C2B6 := by decide

theorem n13K4A1_square : sumSquares n13K4A1 = 12006 := by decide
theorem n13K4B1_square : sumSquares n13K4B1 = 12014 := by decide
theorem n13K4_pair1_separated : sumSquares n13K4A1 != sumSquares n13K4B1 := by decide

theorem n13K4A2_square : sumSquares n13K4A2 = 12716 := by decide
theorem n13K4B2_square : sumSquares n13K4B2 = 12700 := by decide
theorem n13K4_pair2_separated : sumSquares n13K4A2 != sumSquares n13K4B2 := by decide

#print axioms deckTransmissionSquare_perm
#print axioms n12_separated
#print axioms n13C2_pair1_separated
#print axioms n13K4_pair1_separated
