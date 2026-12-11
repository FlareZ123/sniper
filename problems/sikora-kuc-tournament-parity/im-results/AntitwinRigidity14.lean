import Std

namespace Sniper.Agent14.AntitwinRigidity

-- Integer signs of the external payoff of a positive support.  Opposite
-- rows give opposite signs, so removing the two vertices leaves imbalance.
def sumSigns (l : List Int) : Int := l.sum

theorem opposite_sign_cancel (l : List Int) (a b : Int) (h : b = -a) :
    sumSigns (a :: b :: l) = sumSigns l := by
  simp [sumSigns, h, List.sum_cons]
  omega

-- If the retained kernel is p, adding an antitwin pair at the same
-- weight cancels its contribution in every retained row.
theorem kernel_retained_row (row a q : Int) (hrow : row = 0) :
    row + a*q + (-a)*q = 0 := by
  simp [hrow, Int.neg_mul]
  omega

-- With u -> v and opposite rows, the remaining two kernel equations.
theorem kernel_pair_rows (d q : Int) (hq : q = -d) :
    d + q = 0 ∧ -d - q = 0 := by omega

theorem uniform_pair_nonregular (s : Nat) (hs : 3 ≤ s) :
    (s : Int) ≠ 1 := by omega

-- Exact local change in the defect count of a cyclic word after deleting
-- an adjacent unlike pair.  The four Boolean positions are (p,u,v,q).
def defect (a b : Bool) : Nat := if a = b then 1 else 0

theorem opposite_pair_defect (p u v q : Bool) (h : u ≠ v) :
    defect p u + defect u v + defect v q =
      defect p q + (if p = u ∧ v = q then 2 else 0) := by
  cases p <;> cases u <;> cases v <;> cases q <;> simp_all [defect]

-- If every transition is flanked by defects, every run has length ≥2.
-- The numerical consequence for a cyclic word with exactly three defects.
theorem three_defects_short (n runs : Nat) (h : n = runs + 3)
    (h2 : 2*runs ≤ n) : n ≤ 6 := by omega

-- If a linear Boolean word has three or four runs, deleting an equal
-- adjacent pair must eliminate a whole run to reduce to at most two.
-- The cases in the proof yield these two upper bounds on its length.
theorem three_short_runs (a b c : Nat) (ha : a ≤ 2) (hb : b ≤ 2)
    (hc : c ≤ 2) : a+b+c ≤ 6 := by omega

theorem four_short_runs (a b c d : Nat) (ha : a ≤ 1) (hb : b ≤ 2)
    (hc : c ≤ 2) (hd : d ≤ 1) : a+b+c+d ≤ 6 := by omega

theorem many_runs_survive (r r' : Nat) (h : 5 ≤ r) (h' : r ≤ r'+2) :
    3 ≤ r' := by omega

-- Saturation and minority-side accounting for deleting one or two vertices.
-- Here the imbalance has been oriented nonnegative.  Its parity is odd,
-- and the admissible maximum D is positive and odd.
theorem single_deletion_saturation (d D : Int) (e : Int)
    (_hd : 1 ≤ d) (hD : d ≤ D)
    (hgap : d = D ∨ d ≤ D-2) (he : e = 1 ∨ e = -1) :
    (D-1 < d-e ↔ d = D ∧ e = -1) := by omega

theorem pair_deletion_saturation (d D e f : Int)
    (_hd : 1 ≤ d) (hD : d ≤ D)
    (hgap : d = D ∨ d ≤ D-2)
    (he : e = 1 ∨ e = -1) (hf : f = 1 ∨ f = -1) :
    (D < d-e-f ↔ d = D ∧ e = -1 ∧ f = -1) := by omega

-- The negative-side violation cannot occur when d≥1 and the bound D≥1.
theorem negative_side_safe_single (d D e : Int)
    (hd : 1 ≤ d) (hD : d ≤ D) (he : e = 1 ∨ e = -1) :
    -(D-1) ≤ d-e := by omega

theorem negative_side_safe_pair (d D e f : Int)
    (hd : 1 ≤ d) (hD : d ≤ D) (he : e = 1 ∨ e = -1)
    (hf : f = 1 ∨ f = -1) : -D ≤ d-e-f := by omega

-- For saturation d=m-j-1 on n-j exterior vertices, the size of the
-- minority class is independent of j.
theorem minority_size (n m j p q : Nat)
    (h : p+q+j = n) (h' : q+m = p+j+1) :
    2*q+m = n+1 := by omega

-- Exceptional small extension: C6 plus an opposite-row pair 6 -> 7.
-- The first six vertices use the alternating switched transitive order.
def oldArc (i j : Nat) : Bool :=
  if i < j then i % 2 == j % 2 else i % 2 != j % 2

def arc8 (mask i j : Nat) : Bool :=
  if i == j then false else
  if i < 6 ∧ j < 6 then oldArc i j else
  if i == 6 then if j == 7 then true else mask.testBit j else
  if i == 7 then if j == 6 then false else !(mask.testBit j) else
  if j == 6 then !(mask.testBit i) else mask.testBit i

def choose5of8 : List (List Nat) :=
  ((List.range 256).filter (fun w =>
    ((List.range 8).filter (fun i => w.testBit i)).length == 5)).map
      (fun w => (List.range 8).filter (fun i => w.testBit i))

def regular5 (mask : Nat) (s : List Nat) : Bool :=
  s.all (fun i => (s.filter (arc8 mask i)).length == 2)

def bWord (mask : Nat) : List Bool :=
  (List.range 6).map (fun i => mask.testBit i == (i % 2 == 0))

def changes : List Bool → Nat
  | a :: b :: xs => (if a = b then 0 else 1) + changes (b :: xs)
  | _ => 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem exceptional_extension8 :
    (List.range 64).all (fun mask =>
      (changes (bWord mask) ≤ 1) ||
      ((choose5of8.filter (regular5 mask)).length < 12)) = true := by decide

#print axioms opposite_sign_cancel
#print axioms kernel_retained_row
#print axioms kernel_pair_rows
#print axioms uniform_pair_nonregular
#print axioms opposite_pair_defect
#print axioms three_defects_short
#print axioms three_short_runs
#print axioms four_short_runs
#print axioms many_runs_survive
#print axioms single_deletion_saturation
#print axioms pair_deletion_saturation
#print axioms negative_side_safe_single
#print axioms negative_side_safe_pair
#print axioms minority_size
#print axioms exceptional_extension8

end Sniper.Agent14.AntitwinRigidity
