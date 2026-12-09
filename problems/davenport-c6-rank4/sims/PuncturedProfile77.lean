import Std

/-! Arithmetic and finite binary core for the length-37 punctured profile bound.
The Fourier argument over F5 and the connection with an actual minimal sequence
are mathematical parts of the companion manuscript. -/
namespace Punctured77

-- The three row sums have lower bound -1 from the weight-eight words.
theorem row_bound (r s t : Int) (h : r+s+t=3)
    (hr : -1 ≤ r) (hs : -1 ≤ s) (ht : -1 ≤ t) : r ≤ 5 := by omega

-- All four possible sign triples occur as a high-bit linear functional varies.
theorem contrast_bound (a b c : Int)
    (h1 : -3 ≤ a+b+c) (h2 : -3 ≤ a-b-c)
    (h3 : -3 ≤ -a+b-c) (h4 : -3 ≤ -a-b+c) :
    -3 ≤ a ∧ a ≤ 3 ∧ -3 ≤ b ∧ b ≤ 3 ∧ -3 ≤ c ∧ c ≤ 3 := by omega

-- Inverse Walsh row coordinates; the interval is integral, not rational rounding.
theorem profile_coordinate_bound (x r a b c : Int)
    (hr : -1 ≤ r ∧ r ≤ 5) (ha : -3 ≤ a ∧ a ≤ 3)
    (hb : -3 ≤ b ∧ b ≤ 3) (hc : -3 ≤ c ∧ c ≤ 3)
    (h : 4*x = r+a+b+c) : -2 ≤ x ∧ x ≤ 3 := by omega

-- The deleted position makes the mark-containing rowwords odd.
theorem puncture_strict (w k : Int) (h : 2*k ≤ w-1) : 2*k < w := by omega
theorem no_mark_equality (w k : Int) (hw : w % 2 = 0) : 2*k ≠ w-1 := by omega

-- In a profile orbit with unchanged mark count the actual outlier can be
-- exchanged with a selected majority position; the summed coefficient is linear.
-- This arithmetic statement is the cancellation step, independent of the ring.
theorem derivative_cancel (a b c : Int) (h1 : a % 5 = c % 5)
    (h2 : b % 5 = c % 5) : (a-b) % 5 = 0 := by omega

-- The two relevant Fourier normalizations coincide in F5.
theorem coefficient_constant : (2^17 * 3 : Nat) % 5 = 1 := by decide

-- The inverse Walsh identities for each of the four row entries.
theorem walsh_inverse (x0 x1 x2 x3 : Int) :
    let r := x0+x1+x2+x3
    let a := x0-x1+x2-x3
    let b := x0+x1-x2-x3
    let c := x0-x1-x2+x3
    4*x0=r+a+b+c ∧ 4*x1=r-a+b-c ∧
    4*x2=r+a-b-c ∧ 4*x3=r-a-b+c := by dsimp; omega

-- Enumeration with the stricter punctured inequalities directly on the three
-- low-bit contrasts. These conditions are equivalent to checking all 15 words.
structure Row where
  x : List Int
  r : Int
  a : Int
  b : Int
  c : Int
  deriving Repr, DecidableEq

def vals : List Int := [-2,-1,0,1,2,3]

def rows : List Row := vals.flatMap fun x0 => vals.flatMap fun x1 =>
  vals.flatMap fun x2 => vals.filterMap fun x3 =>
  let r := x0+x1+x2+x3
  let a := x0-x1+x2-x3
  let b := x0+x1-x2-x3
  let c := x0-x1-x2+x3
  if (-1 ≤ r && r ≤ 5 && -3 ≤ a && a ≤ 3 && -3 ≤ b && b ≤ 3 && -3 ≤ c && c ≤ 3) then
    some ⟨[x0,x1,x2,x3],r,a,b,c⟩
  else none

def okay (a b c : Int) : Bool :=
  -3 ≤ a+b+c && -3 ≤ a-b-c && -2 ≤ -a+b-c && -2 ≤ -a-b+c

def profFor (r : Int) : List (List Int) :=
  (rows.filter (fun x => x.r == r)).flatMap fun a =>
  (rows.filter (fun x => 0 ≤ x.r)).flatMap fun b =>
  (rows.filter (fun x => x.r == 3-a.r-b.r && 0 ≤ x.r)).filterMap fun c =>
  if okay a.a b.a c.a && okay a.b b.b c.b && okay a.c b.c c.c then
    some (a.x ++ b.x ++ c.x)
  else none

def profiles : List (List Int) := ([-1,0,1,2,3] : List Int).flatMap profFor

def rowwords : List (List Nat) := (List.range 16).map fun w =>
  (List.range 12).filter fun i => ((List.range 4).filter (fun k => (w &&& (i+4)).testBit k)).length % 2 == 1

def minWord (d : List Int) (w : List Nat) : Bool :=
  2 * (w.map (fun i => d[i]!)).sum == (Int.ofNat w.length) - (if w.contains 0 then 1 else 0)

def flip (d : List Int) (w : List Nat) : List Int :=
  (List.range 12).map fun i => if w.contains i then 1-d[i]! else d[i]!

def orbit (d : List Int) : List (List Int) :=
  (rowwords.filter (minWord d)).map (flip d)

def isRep (d : List Int) : Bool := (orbit d).all (fun e => decide (d ≤ e))
def reps : List (List Int) := profiles.filter isRep

#eval ([-1,0,1,2,3] : List Int).map (fun r => (profFor r).length)
#eval profiles.length
#eval reps.length
#eval (List.range 6).map (fun k => (reps.filter (fun d => (orbit d).length == k+1)).length)
#eval (reps.filter fun d => d.all (fun v => v == 0 || v == 1)).length

#print axioms row_bound
#print axioms contrast_bound
#print axioms profile_coordinate_bound
#print axioms puncture_strict
#print axioms no_mark_equality
#print axioms derivative_cancel
#print axioms coefficient_constant
#print axioms walsh_inverse

end Punctured77
