import Std

/-! Forbidden-fiber double count and quaternary local arithmetic.
The general finite-field dimension/counting argument is in the manuscript.
These checks use the E=F4[r]/(r^3+r+1) coordinate model. -/
namespace CubicFiberCount53

def multiplicity (q rank : Nat) : Nat :=
  if rank = 1 then q+1 else if rank = 2 then 1 else 0

def isBad (r : Nat) : Bool := r == 1 || r == 2

theorem double_count (q : Nat) (ranks : List Nat) :
    (ranks.map (multiplicity q)).sum =
      (ranks.filter isBad).length + q * (ranks.filter (fun r => r == 1)).length := by
  induction ranks with
  | nil => simp
  | cons r rs ih =>
    by_cases h1 : r = 1
    · subst r
      simp [multiplicity, isBad, ih, Nat.mul_succ]
      omega
    · by_cases h2 : r = 2
      · subst r
        simp [multiplicity, isBad, ih]
        omega
      · simp [multiplicity, isBad, h1, h2, ih]

def fmul (a b : Nat) : Nat :=
  let a2 := (a <<< 1) ^^^ (if a &&& 2 = 2 then 7 else 0)
  (if b &&& 1 = 1 then a else 0) ^^^ (if b &&& 2 = 2 then a2 else 0)

def digit (a j : Nat) : Nat := (a >>> (2*j)) &&& 3

def dot (l x : Nat) : Nat :=
  fmul (digit l 0) (digit x 0) ^^^ fmul (digit l 1) (digit x 1) ^^^ fmul (digit l 2) (digit x 2)

def rt (x : Nat) : Nat :=
  let t := digit x 2
  t ^^^ ((digit x 0 ^^^ t) <<< 2) ^^^ (digit x 1 <<< 4)

def rt2 (x : Nat) : Nat := rt (rt x)

def norm (a : Nat) : Bool := if digit a 0 != 0 then digit a 0 == 1
  else if digit a 1 != 0 then digit a 1 == 1 else digit a 2 == 1

def lines : List Nat := (List.range 64).filter norm

def plane (l : Nat) : List Nat := (List.range 64).filter (fun x => dot l x == 0)

def pairCount (l t : Nat) : Nat := ((plane l).filter (fun x => dot l (t ^^^ rt x) == 0)).length

theorem plane_count : lines.length = 21 ∧ lines.all (fun l => (plane l).length == 16) = true := by decide

-- For each projective functional, W+rW=E and all fibers of the map
-- W x W -> E, (x,y) |-> x+r y, contain exactly four pairs.
-- Split into three target blocks to keep ordinary-kernel reduction bounded.
def checkBlock (start len : Nat) : Bool :=
  lines.all (fun l => (List.range len).all (fun t => pairCount l (start+t) == 4))

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pairs_0 : checkBlock 0 16 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pairs_1 : checkBlock 16 16 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pairs_2 : checkBlock 32 16 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pairs_3 : checkBlock 48 16 = true := by decide

-- Every nonzero F4 scalar times s is encoded by fmul on its three digits.
def scale (s a : Nat) : Nat :=
  fmul (digit s 0) a ^^^ (fmul (digit s 1) a <<< 2) ^^^ (fmul (digit s 2) a <<< 4)

def rank1pair (s : Nat) : Bool :=
  (List.range 4).any (fun a => (List.range 4).any (fun b => scale s a ^^^ rt (scale s b) == 1))

def rank1triple (s : Nat) : Bool :=
  (List.range 4).any (fun a => (List.range 4).any (fun b => (List.range 4).any (fun c => scale s a ^^^ rt (scale s b) ^^^ rt2 (scale s c) == 1)))

theorem rank1_pair_count : (lines.filter rank1pair).length = 5 := by decide
set_option maxHeartbeats 0 in
theorem rank1_triple_count : (lines.filter rank1triple).length = 21 := by decide

-- 21 hyperplanes times q^5, with a rank-one point counted q extra times.
theorem quaternary_counts :
    21*4^5 - 4*5*4^2 = (21184 : Nat) ∧
    21*4^5 - 4*21*4 = (21168 : Nat) ∧
    21*21184+320*21168 = (7218624 : Nat) := by decide

#print axioms double_count
#print axioms plane_count
#print axioms pairs_0
#print axioms pairs_1
#print axioms pairs_2
#print axioms pairs_3
#print axioms rank1_pair_count
#print axioms rank1_triple_count
#print axioms quaternary_counts
end CubicFiberCount53
