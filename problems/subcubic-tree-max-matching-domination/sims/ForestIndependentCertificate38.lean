import Std

namespace ForestIndependentCertificate38

-- Fractions are unreduced integer numerator/positive denominator pairs.
-- The certificate needs only exact sign tests, never floating point.
abbrev Fr := Int × Int
def f (n : Int) (d : Int := 1) : Fr := (n,d)
def plus (u v : Fr) : Fr := (u.1*v.2+v.1*u.2,u.2*v.2)
def neg (u : Fr) : Fr := (-u.1,u.2)
def minus (u v : Fr) : Fr := plus u (neg v)
def times (u v : Fr) : Fr := (u.1*v.1,u.2*v.2)
def pow (u : Fr) (n : Nat) : Fr := (u.1^n,u.2^n)
def sum (xs : List Fr) : Fr := xs.foldl plus (f 0)
def pos (u : Fr) : Bool := decide (u.1 >= 0 && u.2 > 0)

abbrev Cfg := List Nat
def ds : List Nat := [2,3,4,1,1,3]
def cap (i : Nat) : Nat := ds[i]!
def z : Fr := f 7 20
def a : Fr := f 13 20
def hit (d : Nat) : Fr := minus (f 1) (pow a d)

def prob (i j : Nat) : Fr :=
  if j == 5 then
    if i < 3 then times (pow a (cap i+2)) z
    else if i == 3 then times (times (pow a 3) z) (hit 2)
    else if i == 4 then times (pow a 3) (pow z 2)
    else times (pow a 5) (pow z 2)
  else if j < 3 then pow a (cap i+cap j-1)
  else if j == 4 then
    if i < 3 then times (pow a (cap i)) z
    else if i == 3 then times (times a z) (hit 3)
    else times a (pow z 2)
  else if i < 3 then times (pow a (cap i)) (hit (max 1 (4-cap i)))
  else times a (pow (hit 3) 2)

def w (i j : Nat) : Fr := times (times (f 558 1000) (prob i j)) (f 1 (3*Int.ofNat (cap i+cap j)-1))
def eta : List Int := [216,78,427,189,267,151,92,189,23,42]
def mu : List Int := [-972,954,-40,235,944,612,245]
def et (i : Nat) : Fr := f eta[i]! 100000
def m (i : Nat) : Fr := f mu[i]! 100000

def wedge (c : Cfg) (i j : Nat) : Int :=
  if i == j then Int.ofNat (c[i]!*(c[i]!-1)/2)
  else Int.ofNat (c[i]!*c[j]!)
def pairs : List (Nat × Nat) := (List.range 6).flatMap (fun i => (List.range (6-i)).map (fun k => (i,i+k)))

def cfgResidual (c : Cfg) : Fr :=
  sum ((pairs.map (fun (i,j) => times (w i j) (f (wedge c i j)))) ++
    [neg (m 0), neg (times (et 2) (f (wedge c 1 4))),
     neg (times (et 3) (f (wedge c 2 4))),
     neg (times (et 4) (f (wedge c 0 3))),
     neg (times (et 5) (f (wedge c 1 5))),
     neg (times (et 6) (f (wedge c 2 5))),
     neg (times (et 8) (f (wedge c 5 5))),
     neg (times (et 9) (f (wedge c 3 5)))] ++
    ((List.range 6).map (fun i => neg (times (m (i+1)) (f (Int.ofNat c[i]!))))))

def allCfgs : List Cfg :=
  (List.range 5).flatMap fun a0 =>
  (List.range (5-a0)).flatMap fun a1 =>
  (List.range (5-a0-a1)).flatMap fun a2 =>
  (List.range (min 4 (5-a0-a1-a2))).flatMap fun a3 =>
  (List.range (min (4-a3) (5-a0-a1-a2-a3))).flatMap fun a4 =>
  (List.range (min (4-a3-a4) (5-a0-a1-a2-a3-a4))).map fun a5 =>
    [a0,a1,a2,a3,a4,a5]

def h (z0 : Fr) (i j : Nat) : Fr :=
  let a0 := minus (f 1) z0
  if j == 0 then pow a0 (i+1)
  else minus (plus (pow a0 i) (pow a0 j)) (pow a0 (i+j))
def sigma (i j : Nat) : Fr :=
  if j == 0 then f 0 else minus (minus (f 1) (pow (f 1 2) i)) (pow (f 1 2) j)
def types : List (Nat × Nat) := [(1,0),(2,0),(3,0),(1,1),(1,2),(1,3),(2,2),(2,3),(3,3)]

def typeResidual (i j : Nat) : Fr :=
  let x : Int := if j == 0 then 1 else 2
  let e : Int := Int.ofNat (i+j)
  let q2 := if j == 0 then f 3 7 else minus (f 1) (times (f 4 7) (sigma i j))
  sum ([f (7*x-e) 13, neg (f 42 1000), neg (times (f 111 1000) (h (f 4 25) i j)),
        neg (times (f 289 1000) q2), neg (times (f 558 1000) (h z i j)),
        neg (f x 2000), times (et 0) (f (e-x))] ++
    (if j == 0 then [times (m i) (f (Int.ofNat (i+1)))] else []) ++
    (if i == 1 && j == 1 then [times (f (-2)) (plus (et 1) (et 7)), times (m 5) (f 2)] else []) ++
    (if i == 1 && j == 3 then [m 4, times (m 6) (f 3)] else []))

def yResidual : Fr := sum [f 4 13, neg (times (f 111 1000) (f 4 25)), neg (times (f 289 1000) (f 2 7)), neg (times (f 558 1000) z), neg (et 0), m 0]
def conflictResiduals : List Fr :=
  [minus (plus (et 1) (et 2)) (w 1 4), minus (plus (et 1) (et 3)) (w 2 4),
   minus (et 4) (w 0 5), minus (et 5) (w 1 5), minus (et 6) (w 2 5),
   minus (et 7) (w 4 5), minus (plus (et 8) (et 9)) (w 5 5)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_count : allCfgs.length = 195 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_nonnegative : allCfgs.all (fun c => pos (cfgResidual c)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem types_nonnegative : types.all (fun (i,j) => pos (typeResidual i j)) = true := by decide

theorem y_nonnegative : pos yResidual = true := by decide
theorem conflict_nonnegative : conflictResiduals.all pos = true := by decide

#print axioms config_nonnegative
#print axioms types_nonnegative
#print axioms y_nonnegative
#print axioms conflict_nonnegative
end ForestIndependentCertificate38
