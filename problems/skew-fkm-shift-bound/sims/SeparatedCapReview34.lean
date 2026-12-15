abbrev Poly := List Int
abbrev BPoly := List Poly
abbrev BivRow := Prod Int (Prod (List Int) (List Int))

def addPoly : Poly -> Poly -> Poly
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: addPoly xs ys

def scalePoly (c : Int) (p : Poly) : Poly := p.map (fun x => c * x)

def mulPoly : Poly -> Poly -> Poly
  | [], _ => []
  | [x], p => scalePoly x p
  | x :: xs, p => addPoly (scalePoly x p) (0 :: mulPoly xs p)

def shiftProduct (ss : List Int) : Poly :=
  ss.foldl (fun p s => mulPoly p [s, 1]) [1]

def weightedProduct (c : Int) (ss : List Int) : Poly :=
  scalePoly c (shiftProduct ss)

def capTwoRows : List (Prod Int (List Int)) :=
  [ (937, [0,0,0,0,0,0,1,2]),
    (269, [0,0,0,0,0,1,2,2]),
    (8, [0,0,0,0,0,2,2,2]),
    (3501, [0,0,0,1,1,1,1,2]),
    (1, [0,0,0,1,1,1,2,2]),
    (238, [0,0,1,1,2,2,2,2]),
    (8, [0,0,2,2,2,2,2,2]),
    (4, [0,1,1,1,1,1,1,2]),
    (2, [0,1,1,1,1,1,2,2]),
    (121, [0,1,1,1,2,2,2,2]),
    (2, [1,1,1,2,2,2,2,2]),
    (4, [1,2,2,2,2,2,2,2]) ]

def capTwoPoly : Poly :=
  capTwoRows.foldl (fun acc row =>
    addPoly acc (weightedProduct row.1 row.2)) []

def expectedDiagonal : Poly :=
  [576, 4608, 19412, 50400, 86079, 97272, 70278, 29160, 5095]

theorem cap_two_exact_identity : capTwoPoly = expectedDiagonal := by
  decide

def capTwoValid : Bool :=
  capTwoRows.all (fun row =>
    row.1 > 0 && row.2.length == 8 && row.2.all (fun s => 0 <= s && s <= 2))

theorem cap_two_rows_valid : capTwoValid = true := by
  decide

def capTwoMultiplicity : Int :=
  capTwoRows.foldl (fun acc row => acc + row.1) 0

theorem cap_two_multiplicity : capTwoMultiplicity = 5095 := by
  decide

def evalPoly : Poly -> Int -> Int
  | [], _ => 0
  | a :: as, x => a + x * evalPoly as x

theorem diagonal_root_minus_two : evalPoly expectedDiagonal (-2) = 0 := by
  decide

def outerPoly (xs ys : Poly) : BPoly :=
  xs.map (fun x => scalePoly x ys)

def addBPoly : BPoly -> BPoly -> BPoly
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => addPoly x y :: addBPoly xs ys

def scaleBPoly (c : Int) (p : BPoly) : BPoly := p.map (scalePoly c)

def bivariateTerm (m : Int) (xs ys : List Int) : BPoly :=
  scaleBPoly m (outerPoly (shiftProduct xs) (shiftProduct ys))

def bivariateRows : List BivRow :=
  [ (366, ([1,0,0,0], [0,0,0,1])),
    (1, ([1,0,0,1], [0,0,0,1])),
    (1551, ([1,0,0,1], [0,0,0,2])),
    (1, ([1,0,0,1], [0,0,1,1])),
    (47, ([1,0,0,1], [0,0,1,2])),
    (24, ([1,0,0,1], [0,1,2,2])),
    (1, ([1,0,0,2], [0,0,1,1])),
    (1, ([1,0,0,2], [0,0,1,2])),
    (484, ([1,0,0,3], [0,0,0,0])),
    (59, ([1,0,0,4], [0,0,0,2])),
    (397, ([1,0,0,4], [0,0,1,2])),
    (9, ([1,0,0,4], [0,2,2,2])),
    (3, ([1,0,1,1], [0,0,0,0])),
    (1243, ([1,0,1,1], [0,0,1,2])),
    (2, ([1,0,1,4], [0,1,1,1])),
    (1, ([1,0,2,4], [0,0,0,1])),
    (1, ([1,0,3,3], [0,0,0,1])),
    (585, ([1,0,3,3], [0,0,1,1])),
    (1, ([1,0,3,3], [0,1,1,1])),
    (39, ([1,0,3,3], [0,2,2,2])),
    (32, ([1,0,4,4], [0,0,0,1])),
    (7, ([1,1,1,1], [0,0,0,0])),
    (4, ([1,1,1,1], [0,0,0,1])),
    (1, ([1,1,1,1], [0,0,0,2])),
    (17, ([1,1,1,1], [0,0,1,2])),
    (1, ([1,1,1,3], [0,0,2,2])),
    (77, ([1,1,1,3], [0,1,2,2])),
    (15, ([1,1,1,4], [0,1,1,1])),
    (24, ([1,1,2,3], [0,0,2,2])),
    (42, ([1,1,3,3], [0,0,0,0])),
    (7, ([1,1,3,4], [0,0,0,1])),
    (2, ([1,1,4,4], [0,0,0,2])),
    (2, ([1,2,2,2], [0,0,0,1])),
    (1, ([1,2,2,2], [0,0,1,2])),
    (1, ([1,2,2,4], [0,0,1,1])),
    (1, ([1,2,3,3], [0,0,0,1])),
    (1, ([1,2,3,3], [0,0,1,1])),
    (2, ([1,2,3,4], [0,0,0,1])),
    (1, ([1,2,3,4], [1,2,2,2])),
    (1, ([1,2,3,4], [2,2,2,2])),
    (1, ([1,3,3,3], [0,2,2,2])),
    (6, ([1,3,3,4], [0,0,0,0])),
    (13, ([1,3,4,4], [0,0,1,2])),
    (10, ([1,3,4,4], [0,1,1,2])),
    (10, ([1,4,4,4], [0,0,0,2])) ]

def bivariatePoly : BPoly :=
  bivariateRows.foldl (fun acc row =>
    addBPoly acc (bivariateTerm row.1 row.2.1 row.2.2)) []

def expectedBivariate : BPoly :=
  [ [576,3408,7680,7896,3120],
    [1200,10892,30118,34312,14198],
    [840,12146,43075,55882,24137],
    [240,5548,26306,40472,18154],
    [24,886,5669,11006,5095] ]

theorem separated_integer_certificate_exact :
    bivariatePoly = expectedBivariate := by
  decide

def bivariateValid : Bool :=
  bivariateRows.all (fun row =>
    row.1 > 0 && row.2.1.length == 4 && row.2.2.length == 4 &&
    row.2.1.all (fun s => 0 <= s && s <= 4) &&
    row.2.2.all (fun s => 0 <= s && s <= 2))

theorem separated_rows_valid : bivariateValid = true := by
  decide

def bivariateMultiplicity : Int :=
  bivariateRows.foldl (fun acc row => acc + row.1) 0

theorem separated_multiplicity : bivariateMultiplicity = 5095 := by
  decide
#print axioms cap_two_exact_identity
#print axioms cap_two_rows_valid
#print axioms cap_two_multiplicity
#print axioms diagonal_root_minus_two
#print axioms separated_integer_certificate_exact
#print axioms separated_rows_valid
#print axioms separated_multiplicity
