import Std

/- Finite arithmetic companion to DirectionGap9Align.cpp.  Natural residues
   are used throughout; all declarations are kernel-checked using decide.
   The general geometric alignment proof and exhaustive orbit/jet scans are
   given in the manuscript and C++ certificate, not claimed formalized here. -/
namespace DirectionGap9Align
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def mod17 (a : Nat) : Nat := a % 17
def add17 (a b : Nat) : Nat := (a+b)%17
def sub17 (a b : Nat) : Nat := (a+17-b%17)%17
def mul17 (a b : Nat) : Nat := (a*b)%17
def pow17 (a n : Nat) : Nat := (List.range n).foldl (fun s _ => mul17 s a) 1
def inv17 (a : Nat) : Nat := pow17 a 15

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def moment (s : List Nat) (e : Nat) : Nat :=
  s.foldl (fun z x => add17 z (pow17 x e)) 0

def fiveSubsets : List (List Nat) :=
  (List.range 17).flatMap fun a =>
  (List.range 17).flatMap fun b =>
  (List.range 17).flatMap fun c =>
  (List.range 17).flatMap fun d =>
  (List.range 17).filterMap fun e =>
    if a < b && b < c && c < d && d < e then some [a,b,c,d,e] else none

-- A smaller equivalent scan uses the centered condition to determine e.
def centeredFives : List (List Nat) :=
  (List.range 17).flatMap fun a =>
  (List.range 17).flatMap fun b =>
  (List.range 17).flatMap fun c =>
  (List.range 17).filterMap fun d =>
    let e := (17 - (a+b+c+d)%17)%17
    if a < b && b < c && c < d && d < e then some [a,b,c,d,e] else none

theorem centeredFives_no_four_zero_moments :
    centeredFives.all (fun s => !(moment s 2 == 0 && moment s 3 == 0 && moment s 4 == 0)) = true := by decide

theorem field_inverses :
    (List.range 16).all (fun n => mul17 (n+1) (inv17 (n+1)) == 1) = true := by decide

theorem polarization_denominators :
    (List.range 9).all (fun e => (List.range (e+1)).all (fun k => choose e k % 17 != 0)) = true := by decide

theorem affine_orbit_mass : 16223747904 + 306 * 6188 = 289 * 288 * 287 * 286 * 285 / 120 := by decide

theorem mask_counts : 923780 = 19 * (48620 : Nat) ∧ 69361 = 50914 + 18447 := by decide

#print axioms centeredFives_no_four_zero_moments
#print axioms field_inverses
#print axioms polarization_denominators
#print axioms affine_orbit_mass
#print axioms mask_counts
end DirectionGap9Align
