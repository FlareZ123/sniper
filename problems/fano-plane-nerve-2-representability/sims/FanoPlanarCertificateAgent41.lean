import Std

-- Finite integer certificate; the geometric transfer is in the manuscript.
def pts : Array (Int × Int) := #[(-2, -2), (-2, 2), (-1, 1), (-1, -1), (3, -2), (0, -1), (1, 0)]
def lines : Array (List Nat) := #[[1, 2, 3], [1, 4, 5], [1, 6, 7], [2, 4, 6], [2, 5, 7], [3, 4, 7], [3, 5, 6]]
def halfplanes : Array (Int × Int × Int) := #[
  (-3, 1, -4),
  (-1, -1, 0),
  (1, 0, 2),
  (0, 1, 2),
  (-1, -4, -5),
  (1, -1, 0),
  (-1, 2, 2),
  (-1, 1, 1),
  (2, -3, -2),
  (3, 1, 4),
  (0, 1, 1),
  (-3, -2, -2),
  (4, 5, -2),
  (-1, -1, 1),
  (-2, -3, 2),
  (1, 0, 1),
  (-1, 2, 1),
  (-1, -2, 1),
  (2, 1, 1),
  (1, 3, 3),
  (-3, -4, 1)
]
def certs : List (List Nat × List (Nat × Int)) := [
  ([1, 2, 4], [(1, 2), (6, 3), (10, 1)]),
  ([1, 2, 5], [(2, 9), (6, 1), (13, 2)]),
  ([1, 2, 6], [(1, 1), (6, 1), (16, 2)]),
  ([1, 2, 7], [(2, 1), (5, 2), (20, 3)]),
  ([1, 3, 4], [(1, 2), (9, 3), (11, 7)]),
  ([1, 3, 5], [(2, 22), (9, 1), (13, 5)]),
  ([1, 3, 6], [(2, 1), (9, 3), (17, 5)]),
  ([1, 3, 7], [(1, 8), (9, 5), (19, 7)]),
  ([1, 4, 6], [(1, 2), (12, 1), (16, 9)]),
  ([1, 4, 7], [(1, 1), (12, 5), (19, 9)]),
  ([1, 5, 6], [(2, 3), (13, 1), (18, 1)]),
  ([1, 5, 7], [(2, 1), (13, 1), (21, 1)]),
  ([2, 3, 4], [(5, 2), (9, 1), (11, 11)]),
  ([2, 3, 5], [(5, 9), (8, 11), (13, 5)]),
  ([2, 3, 6], [(5, 1), (9, 6), (17, 11)]),
  ([2, 3, 7], [(5, 4), (8, 1), (20, 5)]),
  ([2, 4, 5], [(6, 7), (12, 9), (13, 5)]),
  ([2, 4, 7], [(5, 1), (11, 1), (20, 1)]),
  ([2, 5, 6], [(5, 13), (13, 6), (17, 11)]),
  ([2, 6, 7], [(5, 5), (17, 1), (20, 6)]),
  ([3, 4, 5], [(9, 7), (12, 22), (13, 13)]),
  ([3, 4, 6], [(9, 8), (12, 1), (17, 13)]),
  ([3, 5, 7], [(8, 1), (13, 7), (21, 9)]),
  ([3, 6, 7], [(9, 10), (17, 17), (21, 1)]),
  ([4, 5, 6], [(12, 5), (13, 2), (16, 7)]),
  ([4, 5, 7], [(11, 1), (13, 3), (21, 4)]),
  ([4, 6, 7], [(12, 5), (17, 1), (19, 8)]),
  ([5, 6, 7], [(13, 10), (17, 1), (21, 13)])
]

def evalHP (h : Int × Int × Int) (p : Int × Int) : Int :=
  h.1 * p.1 + h.2.1 * p.2 + h.2.2

def hpAt (j : Nat) : Int × Int × Int := halfplanes[j-1]!
def pointAt (j : Nat) : Int × Int := pts[j-1]!
def lineAt (j : Nat) : List Nat := lines[j-1]!
def ns : List Nat := [1,2,3,4,5,6,7]
def positiveCheck : Bool := ns.all fun j =>
  (ns.filter fun i => (lineAt i).contains j) == lineAt j &&
  (lineAt j).all fun i =>
    ([3*i-2,3*i-1,3*i]).all fun k => evalHP (hpAt k) (pointAt j) >= 0

def triangleCheck : Bool := ns.all fun i =>
  ([3*i-2,3*i-1,3*i]).all fun k =>
    ((lineAt i).filter fun j => evalHP (hpAt k) (pointAt j) == 0).length == 2 &&
    ((lineAt i).filter fun j => evalHP (hpAt k) (pointAt j) > 0).length == 1

def forbidden : List (List Nat) := ns.flatMap fun i => ns.flatMap fun j =>
  ns.filterMap fun k => if i < j && j < k && !(lines.toList.contains [i,j,k])
    then some [i,j,k] else none

def validCert (c : List Nat × List (Nat × Int)) : Bool :=
  c.2.all (fun (j,w) => j >= 1 && j <= 21 && w > 0 && c.1.contains ((j-1)/3+1)) &&
  (c.2.map fun (j,w) => w * (hpAt j).1).sum == 0 &&
  (c.2.map fun (j,w) => w * (hpAt j).2.1).sum == 0 &&
  (c.2.map fun (j,w) => w * (hpAt j).2.2).sum < 0

theorem exact_integer_certificate :
  positiveCheck = true ∧ triangleCheck = true ∧
  certs.map Prod.fst = forbidden ∧ certs.all validCert = true := by decide

#print axioms exact_integer_certificate
