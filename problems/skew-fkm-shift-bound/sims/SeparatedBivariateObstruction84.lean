/- Exact finite certificate for the fence profile [1,1,0,1,1].
   Polynomials are lists of integer coefficients in ascending degree order. -/

abbrev Poly := List Int

def addPoly : Poly → Poly → Poly
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: addPoly xs ys

def scalePoly (c : Int) (p : Poly) : Poly := p.map (fun x => c * x)

def mulPoly : Poly → Poly → Poly
  | [], _ => []
  | [x], p => scalePoly x p
  | x :: xs, p => addPoly (scalePoly x p) (0 :: mulPoly xs p)

def shiftProduct (ss : List Int) : Poly :=
  ss.foldl (fun p s => mulPoly p [s, 1]) [1]

def weightedProduct (c : Int) (ss : List Int) : Poly :=
  scalePoly c (shiftProduct ss)

def g4Terms : List (Int × List Int) :=
  [ (120, [1,2,3,4]), (-864, [1,1,2,3]), (-1512, [1,2,1,2]),
    (4536, [1,1,1,2]), (-1512, [1,2,1,2]), (5040, [1,1,1,2]),
    (2520, [1,2,1,2]), (-7560, [1,1,1,2]), (-864, [1,2,3,1]),
    (4536, [1,1,2,1]), (5040, [1,2,1,1]), (-15120, [1,1,1,1]),
    (4536, [1,2,1,1]), (-15120, [1,1,1,1]), (-7560, [1,2,1,1]),
    (22680, [1,1,1,1]) ]

def g4Poly : Poly :=
  g4Terms.foldl (fun acc term => addPoly acc (weightedProduct term.1 term.2)) []

theorem exact_separated_coefficient :
    g4Poly = [72, 312, 24, -1320, -1104] := by
  decide

def univariateCertificate : List (Int × List Int) :=
  [ (11, [0,0,0,0,0,0,0,1]),
    (1, [0,0,0,0,0,0,0,3]),
    (5, [0,0,0,0,0,0,0,4]),
    (183, [0,0,0,0,0,0,1,4]),
    (3, [0,0,0,0,0,0,2,2]),
    (2, [0,0,0,0,0,0,3,3]),
    (2, [0,0,0,0,0,0,4,4]),
    (3390, [0,0,0,0,0,1,1,2]),
    (1, [0,0,0,0,0,1,2,3]),
    (982, [0,0,0,0,0,1,3,4]),
    (1, [0,0,0,0,0,2,2,2]),
    (281, [0,0,0,0,0,4,4,4]),
    (7, [0,0,0,0,1,1,1,3]),
    (36, [0,0,0,0,1,1,2,2]),
    (1, [0,0,0,0,2,3,4,4]),
    (138, [0,0,0,0,4,4,4,4]),
    (1, [0,0,0,1,1,1,3,4]),
    (1, [0,0,0,1,1,2,2,2]),
    (1, [0,0,0,1,1,3,3,3]),
    (1, [0,0,0,1,3,3,3,3]),
    (1, [0,0,0,3,3,3,4,4]),
    (26, [0,0,0,3,4,4,4,4]),
    (1, [0,0,1,1,1,2,2,3]),
    (1, [0,0,2,2,3,3,3,3]),
    (10, [0,0,2,3,3,3,4,4]),
    (1, [0,1,1,1,1,1,2,3]),
    (1, [0,1,1,1,2,2,2,3]),
    (1, [0,1,1,2,2,2,2,4]),
    (1, [0,2,2,2,2,3,3,3]),
    (1, [0,2,3,3,3,3,3,3]),
    (1, [1,1,2,2,2,2,2,2]),
    (2, [1,1,2,2,2,2,4,4]) ]

def certificatePoly : Poly :=
  univariateCertificate.foldl (fun acc term =>
    addPoly acc (weightedProduct term.1 term.2)) []

theorem exact_univariate_integer_certificate :
    certificatePoly = [576, 4608, 19412, 50400, 86079, 97272, 70278, 29160, 5095] := by
  decide

def coeff (p : Poly) (i : Nat) : Int := (p[i]?).getD 0

theorem exact_separated_leading_coefficient : coeff g4Poly 4 = -1104 := by
  rw [exact_separated_coefficient]
  rfl

theorem separated_coefficient_not_nonnegative : ¬ 0 ≤ coeff g4Poly 4 := by
  rw [exact_separated_leading_coefficient]
  decide

def certificateValid : Bool :=
  univariateCertificate.all (fun term =>
    term.1 > 0 && term.2.length == 8 && term.2.all (fun s => 0 ≤ s && s ≤ 4))

theorem certificate_valid : certificateValid = true := by
  decide

def certificateMultiplicity : Int :=
  univariateCertificate.foldl (fun acc term => acc + term.1) 0

theorem certificate_multiplicity : certificateMultiplicity = 5095 := by
  decide
