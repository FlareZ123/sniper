import Std

namespace SingletonF16Minimum64

/-! GF(16) = GF(2)[a]/(a^4+a+1), coordinate packing x+16*y+256*t.
    No irreducible factor of degree 1 or 2 divides the polynomial.
    This certificate checks literal field arithmetic, slice occupancy, hole-line
    avoidance, and the spanning directions of the actual 248-line witness. -/
def els := List.range 16
def add16 (a b : Nat) : Nat := a ^^^ b
def xtime (a : Nat) : Nat := (2*a)%16 ^^^ (if a >= 8 then 3 else 0)
def mul16 (a b : Nat) : Nat :=
  (if b%2 == 1 then a else 0) ^^^
  (if b/2%2 == 1 then xtime a else 0) ^^^
  (if b/4%2 == 1 then xtime (xtime a) else 0) ^^^
  (if b/8%2 == 1 then xtime (xtime (xtime a)) else 0)
def smul (t v : Nat) : Nat := mul16 t (v%16) + 16*mul16 t (v/16%16)
def line (a d : Nat) : List Nat := els.map fun t => a ^^^ smul t d

def linear (basis : List Nat) (k : Nat) : Nat :=
  (basis.zipIdx).foldl (fun x (v,j) => if k/2^j%2 == 1 then x ^^^ v else x) 0
def U (k : Nat) : Nat := linear [1,2,4,8,16,192] k
def B (k : Nat) : Nat := linear [23,242,155,87,25,198] k
def orbit (t : Nat) : List Nat := (List.range 64).map fun k => U k ^^^ smul t (B k)
def directions := els.map (fun y => 1+16*y) ++ [16]
def hd (t : Nat) : Nat := [1,16,49,209,97,145,33,161,241,177,113,129,81,225,33,17][t]?.getD 0
-- These are canonical representatives of the horizontal blocks in each slice.
def hreps (t : Nat) : List Nat := ([
 [32,48,64,80,96,112,128,144,160,176,224,240],
 [1,2,3,4,5,7,8,10,11,12,13,14],
 [1,2,4,5,6,7,8,9,10,11,13,14],
 [1,2,3,5,6,7,9,10,11,13,14,15],
 [2,3,4,5,6,7,8,9,12,13,14,15],
 [1,2,5,6,8,9,10,11,12,13,14,15],
 [1,2,4,7,8,11,13,14],
 [2,3,6,7,8,9,10,11,12,13,14,15],
 [1,2,3,4,6,7,8,10,11,13,14,15],
 [1,2,5,6,8,9,10,11,12,13,14,15],
 [2,3,4,5,6,7,8,9,12,13,14,15],
 [1,2,4,7,8,9,10,11,12,13,14,15],
 [1,2,3,4,5,7,9,10,11,12,13,15],
 [1,3,4,5,6,7,9,11,12,13,14,15],
 [1,2,4,7,8,11,13,14],
 [1,2,3,4,6,7,8,10,11,13,14,15]] : List (List Nat))[t]?.getD []
def hlines (t : Nat) : List (List Nat) := (hreps t).map fun a => line a (hd t)
def covered (t : Nat) : List Nat := orbit t ++ (hlines t).flatten
def mask (xs : List Nat) : Nat := xs.foldl (fun m p => m ||| (1 <<< p)) 0
def holes (t : Nat) : List Nat :=
  let m := mask (covered t)
  (List.range 256).filter fun a => (m &&& (1 <<< a)) == 0
def allPoints (t : Nat) : List Nat := covered t ++ holes t

def fieldLaws : Bool := els.all fun a => els.all fun b => els.all fun c =>
  els.contains (add16 a b) && els.contains (mul16 a b) &&
  add16 a b == add16 b a && mul16 a b == mul16 b a &&
  add16 (add16 a b) c == add16 a (add16 b c) &&
  mul16 (mul16 a b) c == mul16 a (mul16 b c) &&
  mul16 a (add16 b c) == add16 (mul16 a b) (mul16 a c) &&
  add16 a 0 == a && add16 a a == 0 && mul16 a 1 == a && mul16 a 0 == 0 &&
  (a == 0 || els.any fun b => mul16 a b == 1)
def validDirections : Bool := els.all fun t => directions.contains (hd t) && !(hreps t).isEmpty
def layerPartition (t : Nat) : Bool :=
  let ps := allPoints t
  ps.length == 256 && ps.all (· < 256) && mask ps == 2^256-1
  && (hlines t).all (fun l => l.length == 16 && decide l.Nodup)
def overlap (t : Nat) : Nat := ((line 0 (hd t)).filter fun a => (orbit t).contains a).length
def noHorizontalHoleLine (t : Nat) : Bool :=
  let H := holes t
  let h := mask H
  H.all fun a => directions.all fun d =>
    let l := mask (line a d)
    (l &&& h) != l

def directionComplete : Bool := (List.range 256).all fun v =>
  v == 0 || directions.any fun d => els.any fun t => t != 0 && smul t d == v

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1024

theorem concrete_field : fieldLaws = true := by decide +kernel
#print axioms concrete_field

theorem concrete_slice_orbits :
  (els.all fun t => decide (orbit t).Nodup && (orbit t).length == 64 && (orbit t).all (· < 256)) = true := by decide +kernel
#print axioms concrete_slice_orbits

theorem concrete_profile :
  els.map overlap = [16,16,16,16,16,16,8,16,16,16,16,16,16,16,8,16] ∧
  els.map (fun t => (holes t).length) = [0,0,0,0,0,0,64,0,0,0,0,0,0,0,64,0] ∧
  (els.map (fun t => (hreps t).length)).sum + 64 = 248 := by decide +kernel
#print axioms concrete_profile

theorem concrete_partition : (els.all layerPartition) = true := by decide +kernel
#print axioms concrete_partition

theorem concrete_directions : directionComplete = true ∧ validDirections = true := by decide +kernel
#print axioms concrete_directions

theorem concrete_no_hole_line : (els.all noHorizontalHoleLine) = true := by decide +kernel
#print axioms concrete_no_hole_line

-- The t=0 horizontal block has direction (1,0,0); the t=1 horizontal
-- block has (0,1,0); the transversal indexed by k=0 has (0,0,1).
theorem concrete_span_witness : hd 0 = 1 ∧ hd 1 = 16 ∧
    !(hreps 0).isEmpty ∧ !(hreps 1).isEmpty ∧ U 0 = 0 ∧ B 0 = 0 := by decide +kernel
#print axioms concrete_span_witness

end SingletonF16Minimum64
