import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ToricLocalDescent28

-- A factor pair is obstructed modulo m if the primitive affine chart has no root.
def badPair (t g m : Nat) : Bool :=
  (List.range m).all fun r => (List.range m).all fun s =>
    (((r*r+g)*s*s+t*r*r+1)%m != ((t*g-1)*r*s)%m)

-- All certificates are finite, exact and independent of the analytic local sieve.
def badRows : List (Nat × Nat × Nat) := [
  (1, 9, 3), (1, 10, 3), (1, 12, 3), (2, 6, 2), (3, 4, 3), (1, 13, 3), (2, 7, 13), (1, 15, 3),
  (1, 16, 3), (2, 8, 2), (4, 4, 2), (1, 17, 8), (1, 18, 3), (3, 6, 9), (1, 19, 3), (1, 20, 19),
  (2, 10, 2), (4, 5, 19), (1, 21, 3), (3, 7, 3), (1, 22, 3), (2, 11, 7), (1, 23, 7), (1, 24, 3),
  (2, 12, 2), (3, 8, 23), (4, 6, 2), (1, 25, 3), (5, 5, 5), (2, 13, 5), (1, 27, 3), (3, 9, 9),
  (1, 28, 3), (2, 14, 2), (4, 7, 3), (1, 29, 7), (1, 30, 3), (2, 15, 7), (3, 10, 3), (1, 31, 3),
  (1, 32, 31), (2, 16, 2), (4, 8, 2), (1, 33, 3), (3, 11, 32), (1, 34, 3), (5, 7, 13), (1, 36, 3),
  (2, 18, 2), (3, 12, 5), (4, 9, 3), (6, 6, 2), (1, 37, 3), (2, 19, 37), (1, 39, 3), (3, 13, 3),
  (1, 40, 3), (2, 20, 2), (4, 10, 2), (5, 8, 13), (1, 41, 8), (1, 42, 3), (3, 14, 41), (6, 7, 3),
  (1, 43, 3), (1, 44, 7), (2, 22, 2), (4, 11, 7), (1, 45, 3), (3, 15, 9), (5, 9, 8), (1, 46, 3),
  (2, 23, 5), (1, 47, 19), (1, 48, 3), (2, 24, 2), (3, 16, 3), (4, 12, 2), (6, 8, 2), (1, 49, 3),
  (7, 7, 3), (1, 50, 7), (2, 25, 7), (5, 10, 5), (1, 51, 3), (3, 17, 5), (1, 52, 3), (2, 26, 2),
  (4, 13, 3), (1, 53, 8), (1, 54, 3), (2, 27, 25), (3, 18, 9), (1, 55, 3), (1, 56, 11), (2, 28, 2),
  (4, 14, 2), (7, 8, 5), (1, 57, 3), (3, 19, 3), (1, 58, 3), (2, 29, 7), (1, 60, 3), (2, 30, 2),
  (3, 20, 59), (4, 15, 3), (5, 12, 59), (6, 10, 2), (1, 61, 3), (2, 31, 61), (1, 63, 3), (7, 9, 3),
  (1, 64, 3), (2, 32, 2), (4, 16, 2), (8, 8, 2), (1, 65, 7), (5, 13, 8), (1, 66, 3), (2, 33, 5),
  (3, 22, 3), (6, 11, 13), (1, 67, 3), (1, 68, 67), (2, 34, 2), (4, 17, 67), (1, 69, 3), (3, 23, 17),
  (1, 70, 3), (2, 35, 23), (7, 10, 3), (1, 71, 7), (1, 72, 3), (2, 36, 2), (3, 24, 9), (4, 18, 2),
  (6, 12, 2), (8, 9, 7), (1, 73, 3), (2, 37, 13), (1, 75, 3), (3, 25, 3), (5, 15, 5), (1, 76, 3),
  (2, 38, 2), (4, 19, 3), (1, 77, 8), (7, 11, 19), (1, 78, 3), (2, 39, 7), (3, 26, 11), (6, 13, 3),
  (1, 79, 3), (1, 80, 79), (2, 40, 2), (4, 20, 2), (5, 16, 79), (8, 10, 2), (1, 81, 3), (3, 27, 5),
  (9, 9, 8), (1, 82, 3), (1, 84, 3), (2, 42, 2), (3, 28, 3), (4, 21, 3), (6, 14, 2), (7, 12, 3),
  (1, 85, 3), (5, 17, 8), (1, 86, 7), (2, 43, 5), (1, 87, 3), (1, 88, 3), (2, 44, 2), (4, 22, 2),
  (8, 11, 29), (1, 89, 8), (1, 90, 3), (3, 30, 81), (6, 15, 9), (9, 10, 3), (1, 91, 3), (7, 13, 3),
  (1, 92, 7), (2, 46, 2), (4, 23, 7), (1, 93, 3), (3, 31, 3), (1, 94, 3), (2, 47, 25), (1, 95, 43),
  (1, 96, 3), (2, 48, 2), (3, 32, 5), (4, 24, 2), (6, 16, 2), (8, 12, 2), (1, 97, 3), (7, 14, 97),
  (1, 99, 3), (3, 33, 9), (9, 11, 7), (1, 100, 3), (2, 50, 2), (4, 25, 3), (5, 20, 5), (10, 10, 2)
]

def localRows : List (Nat × Nat) := [
  (3, 3), (2, 5), (1, 11), (1, 14), (3, 5), (2, 9), (1, 26), (5, 6),
  (2, 17), (1, 35), (1, 38), (2, 21), (6, 9), (5, 11), (1, 59), (1, 62),
  (3, 21), (5, 14), (1, 74), (2, 41), (1, 83), (3, 29), (2, 45), (5, 18),
  (5, 19), (1, 98), (2, 49)
 ]

theorem allBad : badRows.all (fun (t,g,m) => badPair t g m) = true := by decide

def covered (t g : Nat) : Bool :=
  (badRows.any fun (a,b,_) => a == t && b == g) || localRows.contains (t,g)

theorem coverage : (List.range 101).all (fun t => (List.range 101).all fun g =>
    !(0 < t && t <= g && 9 <= t*g && t*g <= 100) || covered t g) = true := by decide

-- Direct positive rational points via quartic witnesses.
def witnessRows : List (Int × Int × Int × Int × Int × Int) := [
  (9, 3, 3, 1, 1, 0), (10, 2, 5, 1, 1, 3), (11, 1, 11, 1, 1, 2), (14, 1, 14, 1, 1, 7),
  (15, 3, 5, 1, 1, 10), (18, 2, 9, 1, 1, 13), (26, 1, 26, 3, 1, 65), (30, 5, 6, 11, 2, 232),
  (34, 2, 17, 2, 1, 60), (35, 1, 35, 2, 1, 62), (38, 1, 38, 13, 1, 301), (42, 2, 21, 19, 3, 1963),
  (54, 6, 9, 26, 5, 5724), (55, 5, 11, 2, 1, 102), (59, 1, 59, 3, 1, 166), (62, 1, 62, 213, 25, 300059),
  (63, 3, 21, 17, 1, 186), (70, 5, 14, 9, 1, 481), (74, 1, 74, 27, 1, 1241), (82, 2, 41, 22, 1, 1068),
  (90, 2, 45, 309, 11, 119883), (95, 5, 19, 55, 3, 6862), (98, 1, 98, 43, 1, 1729)
 ]

def validWitness (row : Int × Int × Int × Int × Int × Int) : Bool :=
  let (k,t,g,u,v,w) := row
  k == t*g && 0 < t && 0 < g && 0 < u && 0 < v &&
  w*w == -4*t*u^4+(k*k-6*k-3)*u*u*v*v-4*g*v^4

theorem allWitnesses : witnessRows.all validWitness = true := by decide

theorem witnessCoverage : localRows.all (fun (t,g) =>
    t*g == 83 || t*g == 87 || witnessRows.any (fun (k,_,_,_,_,_) => k == (t*g : Int))) = true := by decide

-- For homogeneous cubics a primitive projective solution modulo a prime power
-- must occur in a chart with one coordinate equal to 1.
def noChart (m : Nat) (f : Nat → Nat → Nat → Nat) : Bool :=
  (List.range m).all fun x => (List.range m).all fun y =>
    f 1 x y % m != 0 && f x 1 y % m != 0 && f x y 1 % m != 0

def dualCubic (a b c d e f g : Nat) (x y z : Nat) : Nat :=
  a*x^3+b*y^3+c*z^3+d*x*x*y+e*x*y*y+f*x*x*z+g*y*y*z

def primalCubic (m k : Nat) (u v w : Nat) : Nat :=
  (m-4%m)*u^3+v^3+(m-(2*(k-3))%m)*u*v*w+(m-(2*(k-1))%m)*w^3

theorem a83 : noChart 37 (primalCubic 37 83) = true := by decide
theorem a87 : noChart 13 (primalCubic 13 87) = true := by decide
theorem a123 : noChart 19 (primalCubic 19 123) = true := by decide
theorem d83_z : noChart 32 (dualCubic 1 3 16 29 23 0 0) = true := by decide
theorem d83_p : noChart 27 (dualCubic 2 12 12 15 9 24 18) = true := by decide
theorem d83_zp : noChart 32 (dualCubic 1 11 16 21 23 0 0) = true := by decide
theorem d83_z2p : noChart 32 (dualCubic 25 29 16 3 31 0 0) = true := by decide
theorem d87_z : noChart 32 (dualCubic 1 3 16 29 23 24 8) = true := by decide
theorem d87_p : noChart 43 (dualCubic 2 40 14 3 25 37 25) = true := by decide
theorem d87_zp : noChart 32 (dualCubic 31 21 16 11 9 24 8) = true := by decide
theorem d87_z2p : noChart 32 (dualCubic 31 27 16 5 9 8 24) = true := by decide
theorem d123_z : noChart 32 (dualCubic 1 3 16 29 23 16 16) = true := by decide
theorem d123_p : noChart 61 (dualCubic 1 49 50 12 52 55 43) = true := by decide
theorem d123_zp : noChart 32 (dualCubic 1 7 16 25 23 16 16) = true := by decide
theorem d123_z2p : noChart 32 (dualCubic 27 3 16 29 13 16 16) = true := by decide

-- Good reduction point counts used to determine torsion.
def ecCount (p k : Nat) : Nat :=
  let q := ((k-3)/2)^2-3
  1 + ((List.range p).map (fun x => ((List.range p).filter (fun y =>
    y*y%p == (x^3+q*x*x+k*x)%p)).length)).sum

theorem torsionCounts : (ecCount 5 83,ecCount 7 83,ecCount 5 87,ecCount 7 87,ecCount 5 123,ecCount 7 123) = (6,6,6,12,6,12) := by decide

#print axioms allBad
#print axioms coverage
#print axioms allWitnesses
#print axioms witnessCoverage
#print axioms a83
#print axioms a87
#print axioms a123
#print axioms d83_z
#print axioms d83_p
#print axioms d83_zp
#print axioms d83_z2p
#print axioms d87_z
#print axioms d87_p
#print axioms d87_zp
#print axioms d87_z2p
#print axioms d123_z
#print axioms d123_p
#print axioms d123_zp
#print axioms d123_z2p
#print axioms torsionCounts

end ToricLocalDescent28
